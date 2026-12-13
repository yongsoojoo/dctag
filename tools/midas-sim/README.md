# MiDAS simulator patch

The MiDAS comparison of Section 4.6 runs in the MiDAS authors' own simulator,
https://github.com/sungkyun123/MiDAS-Simulation at commit `a226265`
(2023-12-26), with the changes in this directory applied.

- `midas-sim-dctag-baseline.patch` (4 files, +20 -10): a `BASELINE`
  environment switch (1 = single-log cost-benefit with no separation; 2 = the
  SepGC floor, host writes in group 0 and GC copies in group 1), a `DUMP_AT`
  environment variable that sets the point at which the counters are dumped,
  and `mida_on` propagated to the hot-filter flags.

It changes nothing in dctag itself. The simulator is MIT-licensed; the patch's
context lines remain under its terms.

```
git clone https://github.com/sungkyun123/MiDAS-Simulation midas-sim && cd midas-sim
git checkout a226265
git apply <this repository>/tools/midas-sim/midas-sim-dctag-baseline.patch
```
