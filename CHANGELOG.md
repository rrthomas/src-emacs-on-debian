# ChangeLog

## [?.?](https://github.com/ktetzlaff/src-emacs-on-debian/compare/0.4...fixes-and-improvements-for-debian-bullseye-and-later) (2026-05-??)

Refactor integration of installed Emacs with `emacsen-common` infrastructure:
* `/etc/emacs-snapshot`: Previously, this was a directory containing
  `site-start.d` as a symbolic link to `/etc/emacs/site-start.d`. Now,
  `restore-emacs` just creates a symbolic link from `/etc/emacs-snapshot`
  to `/etc/emacs`.
* `/usr/share/emacs-snapshot`: Previously, this was a symbolic link to
  `/usr/local/share/emacs/<version>`. Now, it is a local directory containing
  a `site-start` directory and a symbolic link to
  `/usr/local/share/emacs/<version>`.

### Features

- Rename `debian-init.el` to `site-start.el` and copy it to `/usr/local/share/emacs/<version>/site-lisp/` in order for Emacs to load it automatically during its startup sequence.
- Update `site-start.el` to make sure `/usr/share/<emacs-flavor>/site-lisp/debian-init` gets loaded during Emacs startup.
- Eliminate need to modify `emacsen-common` files.

### Documentation

- Update README.md:
  - document automatic loading of `site-start.el`,
  - update paragraph about `emacsen-common` bug,
  - add section *Backwards Compatibility*.

### Other

- `restore-emacs`:
  - add variables `DEB_PACKAGE` and `EMACS_FLAVOR`, use them consistently,
  - update log/debug statements, add some additional logging,
  - update shebang to #!/usr/bin/env bash, use bash *strict mode*,
  - verify Debian forky compatibility,
  - fix shellcheck issues.

## [0.4](https://github.com/ktetzlaff/src-emacs-on-debian/compare/0.3...0.4) (2026-05-15)

Bugfix release.

### Bug Fixes

- Fix version detection for Emacs versions >= 30.0.
- Always install `emacs-snapshot_1.0_all.deb` from the directory which contains the `restore-emacs` script.

### Documentation

- Update README.md:
  - document maintainer change,
  - remove link to repository,
  - update paragraph about patching `emacsen-common`.

### Other

- Add CHANGELOG.md (this file).

## 0.3 (020-09-06, unofficial)

Last commit before the repository changed ownership from github user *rrthomas* to *ktetzlaff*.
