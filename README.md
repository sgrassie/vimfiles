# vimfiles

My Vim configuration files, shared between Windows, Mac and Linux.
You might get some usage out of these, but I'm a relative vim newbie and I'm still learning. Be warned.

## Requirements

* Vim 9 or later. SuperTab turns itself off on older versions.
* Optional: the [Hack](https://sourcefoundry.org/hack/) font for GUI Vim.
* Optional: [ripgrep](https://github.com/BurntSushi/ripgrep#installation) for fast project search with `:grep` and CtrlP.
* Optional: ctags for Tagbar on Mac and Linux. Windows uses the copy in `bin`.

## Installing

Clone into the folder Vim looks in, including the plugins, which are submodules.

Windows (PowerShell):

```
git clone --recurse-submodules https://github.com/sgrassie/vimfiles.git "$HOME\vimfiles"
```

Mac and Linux:

```
git clone --recurse-submodules https://github.com/sgrassie/vimfiles.git ~/.vim
```

Vim loads `vimrc` from that folder only if there is no `.vimrc` (or `_vimrc` on Windows) in your home folder.

## Updating a machine

```
git pull
git submodule sync
git submodule update --init
```

`git submodule sync` picks up plugins that have moved to a new address.

## Updating the plugins

```
git submodule update --remote
```

Then commit the changes so that the repo uses the new versions.
