#!/usr/bin/env python3
"""One typeface and one type scale for every generated figure.

TYPEFACE.  The paper's figures set in Helvetica Neue, the family of its two
hand-drawn figures, so that every figure in the paper shares one typeface.
Helvetica Neue is a macOS system font.  On a machine without it apply() falls
back to a metric-compatible sans (Helvetica, Arial, Liberation Sans, then
DejaVu Sans) and says so on stderr: the numbers a figure draws do not depend on
the typeface, only its label metrics do.  Set DCTAG_FIG_FONT_STRICT=1 to make a
missing family a hard error instead, which is how the paper's own figures were
built: a silent substitution can put an italic $W$ of another family into a
built figure.

macOS ships the family as a .ttc collection and matplotlib 3.10 registers only
its first face, so :italic and :bold would resolve back to the regular face and
every math variable ($W$, $S$, $R$, $\\rho$) would print upright.  _register()
splits the four faces we set type in out of the collection, into a user cache
that is never committed (the file is Apple's, and redistributing it is not
ours to do), and hands them to matplotlib for this process only.

TYPE SCALE, three roles:
    axis labels and supylabel   9 pt
    tick labels                 8 pt
    legends, inline annotations 7.5 pt   <- the floor; at 8 pt Figure 5's
                                            legend leaves the frame
Call sites may still pass fontsize= for a single label, and several do; what
this module fixes is the default and the family.
"""
import os

import matplotlib.font_manager as _fm

FONT = "Helvetica Neue"
_TTC = "/System/Library/Fonts/HelveticaNeue.ttc"
_FACES = ("Regular", "Bold", "Italic", "Bold Italic")
_CACHE = os.path.expanduser("~/.cache/dctag-figfonts")

RC = {
    "font.family": "sans-serif",
    # Helvetica and Arial are metric-compatible stand-ins; apply() extends the
    # list (and announces it) only when the family itself is absent.
    "font.sans-serif": [FONT, "Helvetica", "Arial"],
    "font.size": 9,
    "axes.labelsize": 9,
    "xtick.labelsize": 8,
    "ytick.labelsize": 8,
    "legend.fontsize": 7.5,
    # Mathtext follows the text family, so the one italic $W$ of a y label is the
    # same typeface as every other glyph in the figure.
    "mathtext.fontset": "custom",
    "mathtext.rm": FONT,
    "mathtext.it": f"{FONT}:italic",
    "mathtext.bf": f"{FONT}:bold",
    "mathtext.cal": FONT,
    "axes.edgecolor": "#1a1a18",
    "axes.linewidth": 0.6,
    "hatch.linewidth": 0.4,
    "figure.dpi": 200,
}


def _register(ttc=_TTC, faces=_FACES, cache=_CACHE):
    """Split the .ttc so matplotlib sees the italic and bold faces, not just the first."""
    if not os.path.exists(ttc):
        return
    from fontTools.ttLib import TTCollection

    os.makedirs(cache, exist_ok=True)
    stamp = os.path.getmtime(ttc)
    coll = None
    for i, sub in enumerate(faces):
        out = os.path.join(cache, f"HelveticaNeue-{sub.replace(' ', '')}.ttf")
        if not os.path.exists(out) or os.path.getmtime(out) < stamp:
            coll = coll or TTCollection(ttc, lazy=False)
            face = next(f for f in coll.fonts if f["name"].getDebugName(2) == sub)
            face.save(out)
        _fm.fontManager.addfont(out)


_FALLBACKS = ("Helvetica", "Arial", "Liberation Sans", "DejaVu Sans")

# savefig(metadata=NO_DATE): the generated PDFs carry no creation date.
NO_DATE = {"CreationDate": None}


def apply(plt, name=FONT):
    """Register the faces and install the type scale; substitute a family, loudly, if absent."""
    import sys

    _register()
    plt.rcParams.update(RC)
    have = {(f.style, f.weight) for f in _fm.fontManager.ttflist if f.name == name}
    if all(want in have for want in (("normal", 400), ("italic", 400))):
        return
    if os.environ.get("DCTAG_FIG_FONT_STRICT") == "1":
        raise SystemExit(
            f"figstyle: {name} is not available on this machine and DCTAG_FIG_FONT_STRICT=1, "
            f"so this figure would set in a substitute typeface.")
    names = {f.name for f in _fm.fontManager.ttflist}
    sub = next((n for n in _FALLBACKS if n in names), "DejaVu Sans")
    plt.rcParams.update({
        "font.sans-serif": [sub],
        "mathtext.rm": sub,
        "mathtext.it": f"{sub}:italic",
        "mathtext.bf": f"{sub}:bold",
        "mathtext.cal": sub,
    })
    print(f"figstyle: {name} not found; setting in {sub} (label metrics differ from the "
          f"paper's figures, the plotted values do not)", file=sys.stderr)


def floor_gap(ax, pt=1.9, axis="x"):
    """Open a gap of `pt` points below an axis that is anchored on a physical floor.

    A bar of length zero is drawn as its outline alone, and where the floor IS the
    spine the outline lands on the spine and disappears.  Three of Figure 3's bars
    (DCTAG and the reference on Kafka, the reference on the RocksDB mix) and one of
    Figure 4's (DCTAG live under `discard`) measure at the floor, so without the gap
    the reader would see blank space where the paper's strongest results are, and
    blank space is what Figure 4 uses for a cell that was not run.  The axis is not
    zero-based: W < 1 is impossible, so the floor is the right
    baseline, and on a zero-based axis every bar carries a common offset of 1 that
    compresses the quantity the paper reports (Kafka's 99.9 % removal would print as
    a bar two thirds the length of vanilla's).

    The gap is declared in POINTS, not in data units, so that a wide single-column
    panel and a narrow one-third panel show the same sliver of white.  Solving
    m / (span + m) * width = pt for m gives the data-unit margin below.
    """
    fig = ax.figure
    get, set_, ticks_of, set_ticks = (
        (ax.get_xlim, ax.set_xlim, ax.get_xticks, ax.set_xticks) if axis == "x"
        else (ax.get_ylim, ax.set_ylim, ax.get_yticks, ax.set_yticks))
    lo, hi = get()
    size_pt = (ax.get_position().width * fig.get_figwidth() if axis == "x"
               else ax.get_position().height * fig.get_figheight()) * 72.0
    ticks = [t for t in ticks_of() if lo - 1e-9 <= t <= hi + 1e-9]
    m = pt * (hi - lo) / (size_pt - pt)
    set_(lo - m, hi)
    set_ticks(ticks)
