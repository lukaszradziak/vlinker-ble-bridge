SWIFTC ?= swiftc
BUILD_DIR := build
BINARY := $(BUILD_DIR)/vlinker-bridge
SOURCE := Sources/main.swift
PLIST := Info.plist
DEVICE ?= vlinker

.PHONY: all run check clean
all: $(BINARY)

$(BINARY): $(SOURCE) $(PLIST)
	mkdir -p $(BUILD_DIR)
	$(SWIFTC) -module-cache-path $(BUILD_DIR)/swift-cache \
		-Xlinker -sectcreate -Xlinker __TEXT -Xlinker __info_plist \
		-Xlinker $(abspath $(PLIST)) $(SOURCE) -o $(BINARY)

run: $(BINARY)
	./$(BINARY) "$(DEVICE)"

check:
	mkdir -p $(BUILD_DIR)
	$(SWIFTC) -module-cache-path $(BUILD_DIR)/swift-cache -typecheck $(SOURCE)
	plutil -lint $(PLIST)

clean:
	rm -rf $(BUILD_DIR)

APP := $(BUILD_DIR)/vLinker BLE Bridge.app
APP_ZIP := $(BUILD_DIR)/vLinker-BLE-Bridge.zip
.PHONY: app open-app
app:
	mkdir -p $(BUILD_DIR)
	@set -e; temp=$$(mktemp -d /tmp/vlinker-app.XXXXXX); \
	trap 'rm -rf "$$temp"' EXIT; \
	bundle="$$temp/vLinker BLE Bridge.app"; \
	mkdir -p "$$bundle/Contents/MacOS"; \
	cp AppInfo.plist "$$bundle/Contents/Info.plist"; \
	$(SWIFTC) -D GUI_APP -module-cache-path $(BUILD_DIR)/swift-cache $(SOURCE) -o "$$bundle/Contents/MacOS/vlinker-bridge"; \
	codesign --force --sign - "$$bundle"; \
	codesign --verify --deep --strict "$$bundle"; \
	rm -rf "$(APP)"; \
	ditto --norsrc --noextattr "$$bundle" "$(APP)"; \
	ditto -c -k --norsrc --keepParent "$$bundle" "$(APP_ZIP)"

open-app: app
	open "$(APP)"
