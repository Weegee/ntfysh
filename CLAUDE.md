# ntfysh

Arch package of the upstream binary of ntfy (https://github.com/binwiederhier/ntfy), built and published through the
package repository p94 (`Weegee/p94-repo`). No own software: only packaging. The package name `ntfysh` is the one of
chaotic-aur: keep it (not `ntfysh-bin`). Replaces the package of chaotic-aur.

- p94-hig applies: documentation part for README, README.de.md and CHANGELOG; messages of the Makefile follow
  the text part.
- Language: code, file names and commit messages English; README.md English, README.de.md German.
- Version: `VERSION` is the upstream version. A change of the packaging alone raises `pkgrel` in
  `packaging/arch/PKGBUILD`; the tag is then `v2.39.0-2`. The CI accepts a tag equal to `pkgver` or to `pkgver-pkgrel`.
- Update to a new upstream version: set `VERSION` and `pkgver`, reset `pkgrel=1`, pin the SHA256 of
  `ntfy_X_linux_amd64.tar.gz` and `checksums.txt` (both from the release; upstream signs neither), `make check`,
  commit, `make dist`, pin the SHA256 of the tarball, commit.
- Release: see the README of p94-repo (`docs/entwicklung/README.md`). There is no `p94-publish.yml` workflow here:
  after `gh release create`, start `publish.yml` in p94-repo by hand with `gh workflow run`.
