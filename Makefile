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
