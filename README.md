# Integrating Emacs built from source into Debian

N.B.: If you use this package, you should purge it before upgrading your
distribution, because otherwise it is likely to break the upgrade process: the
`emacs` binary may well depend on library versions that are removed by the
upgrade, and hence the emacsen-common hooks will fail!

This git repository contains some useful resources for integrating
Emacs built from source into Debian or derivatives like Ubuntu.

There are two parts to this kit:

1. Copy local `site-start.el` to the versioned `site-lisp` directory of the
   newly installed Emacs. It will thus get loaded automatically during Emacs
   startup and run Debian specific initialization steps. E.g. it configures
   elisp libraries installed as Debian packages.

2. `restore-emacs` should be run every time you update your Emacs
   installed from source (e.g. with `git pull`), from the top-level
   source directory. It runs `make install` in the current directory,
   fixes some symlinks, and installs `emacs-snapshot_1.0_all.deb`, a
   package which provides Emacs to satisfy the dependencies of other
   packages.

Also, see https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=840793

Until the bug is fixed, a `/usr/share/emacs-snapshot/site-lisp` directory has
to be created and added to `load-path`. This is automatically handled by
`restore-emacs`.

# Using the `restore-emacs` script

``` text
usage: restore-emacs [--help|--version] | [SRCDIR] [EMACSFLAVOR]

Install Emacs from SRCDIR and register it as EMACSFLAVOR with the Emacs
infrastructure provided by the emacsen-common Debian package.

Options:
    -h, --help
        show this message
    --version
        show restore-emacs version
    SRCDIR:
        Emacs source directory (default: current directory)
    EMACSFLAVOR
        name of the installed Emacs flavor (default: emacs-snapshot)
```

# Backwards Compatibility

Compared to earlier versions of `restore-emacs`, the way Emacs is integrated
into the Debian Emacs management scripts has changed. The script has been
tested for backwards compatibility. However, if you have previously used the
`restore-emacs` it might be worth checking the following three directories:

* `/etc/emacs-snapshot`: Previously, this was a directory containing
  `site-start.d` as a symbolic link to `/etc/emacs/site-start.d`. Now,
  `restore-emacs` just creates a symbolic link from `/etc/emacs-snapshot`
  to `/etc/emacs`.
* `/usr/share/emacs-snapshot`: Previously, this was a symbolic link to
  `/usr/local/share/emacs/<version>`. Now, it is a local directory containing
  a `site-start` directory and a symbolic link to
  `/usr/local/share/emacs/<version>`.

Normally, if you have not modified any of those directories manually and if you
have not installed a different `emacs-snapshot` package (e.g. from the
https://emacs.secretsauce.net/ project), it should be safe to delete them. They
will be recreated with the new structure the next time you run `restore-emacs`.
So, after careful checking, consider running the following:

``` sh
sudo rm -r /etc/emacs-snapshot /usr/share/emacs-snapshot \
    /usr/local/share/emacs/site-lisp
```
just before using the updated `restore-emacs` script.

# Former Maintainers

- Reuben Thomas <rrt@sc3d.org>
- Michael Olson <mwolson@members.fsf.org> (Author)
