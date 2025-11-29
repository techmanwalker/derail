VERSION = $(shell grep '"Version":' ./package/metadata.json | grep -o '[0-9\.]*')
PLUGIN_ID = org.kde.karousel-derail
PLUGIN_TYPE = Plasma/Applet
DESKTOP_ENTRY_LOCATION := "$(HOME)/.local/share/applications"

.PHONY: install uninstall reinstall package info

install: createdesktopentry
	kpackagetool6 --type=$(PLUGIN_TYPE) --install=./package

upgrade: createdesktopentry
	kpackagetool6 --type=$(PLUGIN_TYPE) --upgrade=./package

uninstall: removedesktopentry
	kpackagetool6 --type=$(PLUGIN_TYPE) --remove=$(PLUGIN_ID)

reinstall: uninstall install

createdesktopentry:
	mkdir -p "$(DESKTOP_ENTRY_LOCATION)"
	ln -sf "$(HOME)/.local/share/plasma/plasmoids/karousel-derail/contents/code/karousel-derail.desktop" "$(DESKTOP_ENTRY_LOCATION)"; \
	update-desktop-database "$(DESKTOP_ENTRY_LOCATION)"; \

removedesktopentry:
	rm "$(DESKTOP_ENTRY_LOCATION)/karousel-derail.desktop"
	update-desktop-database "$(DESKTOP_ENTRY_LOCATION)"

package:
	tar -czf ./karousel-toggle_$(subst .,_,$(VERSION)).tar.gz ./package --transform s/package/karousel-toggle/

info:
	@echo "Plugin ID: $(PLUGIN_ID)"
	@echo "Version:   $(VERSION)"
	@echo "Type:      $(PLUGIN_TYPE)"
	@echo ""
	@echo "Targets:"
	@echo "  make install   - Install the plasmoid"
	@echo "  make upgrade   - Upgrade existing installation"
	@echo "  make uninstall - Remove the plasmoid"
	@echo "  make reinstall - Uninstall then install"
	@echo "  make package   - Create distributable tarball"
	@echo "  make info      - Show this information"