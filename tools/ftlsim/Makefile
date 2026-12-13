# SPDX-License-Identifier: GPL-2.0-only
# ftlsim -- userspace harness around the REAL dctag FTL.
#
# The FTL sources are never copied into this directory -- they are compiled in place
# from $(SRC), so the harness cannot drift from the shipped code.  Only shim/
# is local, and nothing in shim/ may encode placement or GC policy.
#
#   make                                    # SKHYNIX_P31_128G, 256 lines
#   make NVMEV_BLKS_PER_PLN=512             # other line-count geometry
SRC       ?= ../../kernel/nvmevirt-dctag
SSD_PROFILE ?= SKHYNIX_P31_128G
NVMEV_BLKS_PER_PLN ?= 256
# The profile AND the line count must be part of the build directory: object
# files carry -DBASE_SSD / -DNVMEV_BLKS_PER_PLN but make has no dependency on
# the *value*, so switching either alone would silently reuse stale objects.
BUILD     ?= build-$(SSD_PROFILE)-l$(NVMEV_BLKS_PER_PLN)

# -fno-strict-aliasing / -fwrapv mirror the kernel's UB contract: the FTL is
# written against those semantics and bit-identical runs are not evidence that
# a differently-optimising compiler agrees.  -MMD -MP tracks EVERY header,
# including $(SRC)/*.h -- a stale object can make a fixed shim look broken.
CFLAGS  = -D_GNU_SOURCE -std=gnu11 -O2 -g -Wall -Wno-format -Wno-unused-function \
          -fno-strict-aliasing -fwrapv -MMD -MP \
          -DBASE_SSD=$(SSD_PROFILE) -DCONFIG_NVMEVIRT_SSD \
          -DNVMEV_BLKS_PER_PLN=$(NVMEV_BLKS_PER_PLN) \
          -include shim/kcompat.h -I shim -I $(SRC) -I $(SRC)/pqueue

FTL_SRCS = $(SRC)/conv_ftl.c $(SRC)/ssd.c $(SRC)/pqueue/pqueue.c \
           $(SRC)/channel_model.c $(SRC)/capadv.c
OBJS = $(addprefix $(BUILD)/,$(notdir $(FTL_SRCS:.c=.o))) $(BUILD)/main.o

all: $(BUILD)/ftlsim

$(BUILD)/ftlsim: $(OBJS)
	$(CC) $^ -o $@

$(BUILD)/%.o: $(SRC)/%.c Makefile | $(BUILD)
	$(CC) $(CFLAGS) -c $< -o $@
$(BUILD)/pqueue.o: $(SRC)/pqueue/pqueue.c Makefile | $(BUILD)
	$(CC) $(CFLAGS) -c $< -o $@
$(BUILD)/main.o: main.c Makefile | $(BUILD)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD):
	mkdir -p $(BUILD)

-include $(OBJS:.o=.d)

# The build directory is a function of SSD_PROFILE and NVMEV_BLKS_PER_PLN, so
# it is the Makefile that knows which binary a given geometry lives in.  Any
# consumer that instead picks one by globbing build-*/ is choosing by directory
# name order, which changes the moment a second geometry is built.
print-build:
	@echo $(BUILD)

drift:
	@./check-drift.sh

clean:
	rm -rf build-*

.PHONY: all clean drift print-build
