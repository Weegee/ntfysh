# ntfysh: Arch package of the upstream binary of ntfy.
# Release: see the README of p94-repo (docs/entwicklung/README.md).
#
#   make dist                   reproducible tarball dist/ntfysh-VERSION.tar (first source of the PKGBUILD)
#   make check                  version and pins agree
#   make install UPSTREAM=DIR   install the unpacked upstream tarball in DIR (used by the PKGBUILD)

NAME := ntfysh
VERSION := $(shell cat VERSION)
PKGBUILD := packaging/arch/PKGBUILD
DIST_PATHS := Makefile VERSION LICENSE files

PREFIX ?= /usr
DESTDIR ?=
UPSTREAM ?=

.PHONY: all check install clean dist

all:
	@echo "make: nothing to build; run make dist, make check or make install UPSTREAM=DIR"

check:
	@pkgver=$$(sed -n "s/^pkgver=//p" $(PKGBUILD)); \
	if [ "$$pkgver" != "$(VERSION)" ]; then \
	    echo "make: error: VERSION is $(VERSION), the PKGBUILD says $$pkgver" >&2; exit 1; fi
	@n=$$(grep -c "^sha256sums=" $(PKGBUILD)); \
	if [ "$$n" != 1 ]; then echo "make: error: the PKGBUILD needs exactly one sha256sums line" >&2; exit 1; fi
	@if grep -q "SKIP" $(PKGBUILD); then echo "make: error: the PKGBUILD must pin every source (SKIP found)" >&2; exit 1; fi
	@echo "check: ok ($(NAME) $(VERSION))"

install:
	@if [ -z "$(UPSTREAM)" ]; then echo "make: error: UPSTREAM is empty" >&2; \
	    echo "  Pass the folder with the unpacked upstream tarball: make install UPSTREAM=DIR" >&2; exit 2; fi
	install -Dm755 "$(UPSTREAM)/ntfy" "$(DESTDIR)$(PREFIX)/bin/ntfy"
	install -Dm644 "$(UPSTREAM)/server/ntfy.service" "$(DESTDIR)$(PREFIX)/lib/systemd/system/ntfy.service"
	install -Dm644 "$(UPSTREAM)/client/ntfy-client.service" "$(DESTDIR)$(PREFIX)/lib/systemd/system/ntfy-client.service"
	install -Dm644 "$(UPSTREAM)/client/user/ntfy-client.service" "$(DESTDIR)$(PREFIX)/lib/systemd/user/ntfy-client.service"
	install -Dm644 files/ntfy.sysusers "$(DESTDIR)$(PREFIX)/lib/sysusers.d/ntfy.conf"
	install -Dm644 "$(UPSTREAM)/server/server.yml" "$(DESTDIR)/etc/ntfy/server.yml"
	install -Dm644 "$(UPSTREAM)/client/client.yml" "$(DESTDIR)/etc/ntfy/client.yml"
	install -Dm644 "$(UPSTREAM)/README.md" "$(DESTDIR)$(PREFIX)/share/doc/ntfysh/README.md"
	install -Dm644 "$(UPSTREAM)/LICENSE" "$(DESTDIR)$(PREFIX)/share/licenses/ntfysh/LICENSE"

clean:
	$(RM) -r build dist

dist:
	@if [ -z "$(ALLOW_DIRTY)" ] && [ -n "$$(git status --porcelain --untracked-files=no)" ]; then \
	    echo "make: error: the working tree has uncommitted changes; the tarball holds the last commit only." >&2; \
	    echo "  Commit them or run make dist ALLOW_DIRTY=1." >&2; \
	    exit 1; \
	fi
	@mkdir -p dist
	@git -c tar.umask=0022 archive --format=tar --prefix=$(NAME)-$(VERSION)/ --mtime="1970-01-01 00:00:00 +0000" \
	    -o dist/$(NAME)-$(VERSION).tar 'HEAD^{tree}' -- $(DIST_PATHS) && \
	(cd dist && sha256sum $(NAME)-$(VERSION).tar > $(NAME)-$(VERSION).tar.sha256) && \
	echo "$$(cut -d' ' -f1 dist/$(NAME)-$(VERSION).tar.sha256)  dist/$(NAME)-$(VERSION).tar"
