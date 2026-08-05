CFLAGS  ?= -O2 -Wall -Wno-deprecated-declarations
LDFLAGS := -framework IOKit -framework CoreFoundation

bin/uvcctl: src/uvcctl.c
	@mkdir -p bin
	$(CC) $(CFLAGS) -o $@ $< $(LDFLAGS)

clean:
	rm -rf bin

.PHONY: clean
