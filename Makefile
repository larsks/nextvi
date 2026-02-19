PREFIX = /usr/local
BINDIR = $(PREFIX)/bin
INSTALL = install
CFLAGS = \
	 -pedantic \
	 -Wall \
	 -Wextra \
	 -Wno-implicit-fallthrough \
	 -Wno-missing-field-initializers \
	 -Wno-unused-parameter \
	 -Wno-unused-result \
	 -Wfatal-errors \
	 -std=c99 \
	 -O2

EXE = vi
OS = $(shell uname -s)

ifneq ($(findstring _NT,$(OS)),)
	CFLAGS += -D_POSIX_C_SOURCE=200809L
else ifneq ($(findstring Darwin,$(OS)),)
	CFLAGS += -D_POSIX_C_SOURCE=200809L -D_DARWIN_C_SOURCE
else ifneq ($(findstring Linux,$(OS)),)
	CFLAGS += -D_POSIX_C_SOURCE=200809L
else
	CFLAGS += -D_DEFAULT_SOURCE
endif

ifeq ($(DEBUG), 1)
	CFLAGS += -O0 -g -fsanitize=address -fsanitize=undefined
else
	LDFLAGS = -s
endif

all: $(EXE)

install: $(EXE)
	$(INSTALL) -m 755 -d $(DESTDIR)$(BINDIR)
	$(INSTALL) -m 755  $(EXE) $(DESTDIR)$(BINDIR)/$(EXE)

$(EXE): vi.o
	$(CC) -o $@ $^ $(LDFLAGS) $(LIBS)

clean:
	rm -f $(EXE) vi.o
