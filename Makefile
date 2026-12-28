.PHONY: build icon test clean distclean build-linux test-linux

VERSION := 1.4.0.1

build:
	./scripts/build.sh

icon:
	swift scripts/make_icon.swift Resources

test: build
	WINRUN_HOME="$(CURDIR)/build/self-test-home" \
		"$(CURDIR)/build/stage/WinRun-$(VERSION)/WinRun.app/Contents/MacOS/WinRun" \
		--self-test "$(CURDIR)/build/stage/WinRun-$(VERSION)/TestApps/7-Zip/7zr.exe"

build-linux:
	./scripts/build-linux.sh

test-linux: build-linux
	WINRUN_HOME="$(CURDIR)/build/linux/self-test-home" \
		"$(CURDIR)/build/linux/stage/WinRun-$(VERSION)-linux-x86_64/winrun" \
		--self-test "$(CURDIR)/build/linux/stage/WinRun-$(VERSION)-linux-x86_64/TestApps/7-Zip/7zr.exe"

clean:
	rm -rf build dist

distclean: clean
	rm -rf .cache
