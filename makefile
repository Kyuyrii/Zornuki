PREFIX ?= $(HOME)/.local
INSTALL_ZORNUKI_CALLER ?= 0

install:
	install -Dm755 zornuki $(DESTDIR)$(PREFIX)/bin/zornuki
	install -Dm644 io.github.kyuyrii.zornuki.desktop $(DESTDIR)$(PREFIX)/share/applications/io.github.kyuyrii.zornuki.desktop
	install -Dm644 io.github.kyuyrii.zornuki.svg $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/io.github.kyuyrii.zornuki.svg
	install -Dm644 metainfo/io.github.kyuyrii.zornuki.metainfo.xml $(DESTDIR)$(PREFIX)/share/metainfo/io.github.kyuyrii.zornuki.metainfo.xml
	install -Dm644 translation/*.toml -t $(DESTDIR)$(PREFIX)/share/Zornuki/translation
ifeq ($(INSTALL_ZORNUKI_CALLER),1)
	install -Dm755 tool/zornuki-caller $(DESTDIR)$(PREFIX)/bin/zornuki-caller
endif

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/bin/zornuki
	rm -f $(DESTDIR)$(PREFIX)/bin/zornuki-caller
	rm -f $(DESTDIR)$(PREFIX)/share/applications/io.github.kyuyrii.zornuki.desktop
	rm -f $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/io.github.kyuyrii.zornuki.svg
	rm -f $(DESTDIR)$(PREFIX)/share/metainfo/io.github.kyuyrii.zornuki.metainfo.xml
	rm -rf $(DESTDIR)$(PREFIX)/share/Zornuki
