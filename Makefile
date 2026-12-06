# Copyright (C) 2026 Bob Rosbag <mail@bobrosbag.nl>
# SPDX-License-Identifier: GPL-3.0-or-later
#
# conky-system-monitor - install targets
#
#   make install        system-wide copy in $(DATADIR) (default
#                       /usr/local/share/conky-system-monitor)
#   make install-user   copy into ~/.config/conky, where Conky reads it
#   make uninstall      remove the system-wide copy
#   make check          syntax checks (bash -n, and luac -p when available)
#
# Variables: PREFIX, DATADIR, DESTDIR (staged installs for packaging),
# USERDIR (target of install-user).

PREFIX  ?= /usr/local
DATADIR ?= $(PREFIX)/share/conky-system-monitor
USERDIR ?= $(HOME)/.config/conky

INSTALL ?= install

DATA    = conky.conf toolbox.lua
SCRIPTS = display_watcher.sh

.PHONY: all install install-user uninstall check

all:
	@:

install:
	$(INSTALL) -d $(DESTDIR)$(DATADIR)
	$(INSTALL) -m 0644 $(DATA) $(DESTDIR)$(DATADIR)/
	$(INSTALL) -m 0755 $(SCRIPTS) $(DESTDIR)$(DATADIR)/

install-user:
	$(INSTALL) -d $(USERDIR)
	$(INSTALL) -m 0644 $(DATA) $(USERDIR)/
	$(INSTALL) -m 0755 $(SCRIPTS) $(USERDIR)/

uninstall:
	rm -f $(addprefix $(DESTDIR)$(DATADIR)/,$(DATA) $(SCRIPTS))
	-rmdir $(DESTDIR)$(DATADIR)

check:
	bash -n display_watcher.sh
	@if command -v luac >/dev/null 2>&1; then \
		echo "luac -p conky.conf toolbox.lua"; luac -p conky.conf toolbox.lua; \
	else \
		echo "luac not found, Lua syntax not checked"; \
	fi
