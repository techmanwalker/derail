VERSION = $(shell grep '"Version":' ./package/metadata.json | grep -o '[0-9\.]*')
PLUGIN_ID = org.kde.karousel-toggle
PLUGIN_TYPE = Plasma/Applet
DESKTOPENTRYLOCATION := "$(HOME)/.local/share/applications"

.PHONY: install uninstall reinstall package info

install: createdesktopentry
	kpackagetool6 --type=$(PLUGIN_TYPE) --install=./package

upgrade: createdesktopentry
	kpackagetool6 --type=$(PLUGIN_TYPE) --upgrade=./package

uninstall: removedesktopentry
	kpackagetool6 --type=$(PLUGIN_TYPE) --remove=$(PLUGIN_ID)

reinstall: uninstall install

createdesktopentry:
	mkdir -p "$(DESKTOPENTRYLOCATION)"
	cp src/karousel-derail.desktop "$(DESKTOPENTRYLOCATION)"
	update-desktop-database "$(DESKTOPENTRYLOCATION)"

removedesktopentry:
	rm "$(DESKTOPENTRYLOCATION)/karousel-derail.desktop"
	update-desktop-database "$(DESKTOPENTRYLOCATION)"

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