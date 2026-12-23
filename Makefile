BLOOD ?= $(HOME)/.blood/bin/blood

.PHONY: all check lint test release-test clean

all: check lint test release-test

check:
	$(BLOOD) check

lint:
	$(BLOOD) lint

test:
	$(BLOOD) test quant

release-test:
	$(BLOOD) test quant --release

clean:
	rm -rf .blood
