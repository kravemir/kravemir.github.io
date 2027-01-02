# Hugo static-site build — no global install required.
# On the first run the correct Hugo binary is downloaded into .hugo/bin/
# and cached for subsequent runs.

HUGO_VERSION  := 0.170.0
HUGO_DIR      := .hugo/bin
HUGO_BIN      := $(HUGO_DIR)/hugo

# Detect OS and architecture for the download URL
UNAME_S := $(shell uname -s)
UNAME_M := $(shell uname -m)

ifeq ($(UNAME_S),Linux)
	HUGO_OS := Linux
endif
ifeq ($(UNAME_S),Darwin)
	HUGO_OS := macOS
endif
ifeq ($(UNAME_S),Windows)
	HUGO_OS := Windows
endif

ifeq ($(UNAME_M),x86_64)
	HUGO_ARCH := amd64
endif
ifeq ($(UNAME_M),aarch64)
	HUGO_ARCH := arm64
endif
ifeq ($(UNAME_M),arm64)
	HUGO_ARCH := arm64
endif

HUGO_URL := https://github.com/gohugoio/hugo/releases/download/v$(HUGO_VERSION)/hugo_extended_$(HUGO_VERSION)_$(HUGO_OS)-$(HUGO_ARCH).tar.gz

.PHONY: build preview serve generate-favicons generate-fullscreen-images clean uninstall-hugo hugo

$(HUGO_BIN):
	@mkdir -p $(HUGO_DIR)
	@echo "Downloading Hugo $(HUGO_VERSION) ($(HUGO_OS)-$(HUGO_ARCH)) ..."
	@curl -sL $(HUGO_URL) | tar -xz -C $(HUGO_DIR) hugo
	@chmod +x $(HUGO_BIN)

hugo: $(HUGO_BIN)
	@$(HUGO_BIN) $(HUGO_ARGS)

generate-favicons:
	@bash bin/generate-favicons.sh

generate-fullscreen-images:
	@bash bin/generate-fullscreen-images.sh

build: $(HUGO_BIN) generate-favicons generate-fullscreen-images
	@$(HUGO_BIN) --cleanDestinationDir --gc

preview: $(HUGO_BIN) generate-favicons generate-fullscreen-images
	@$(HUGO_BIN) server --bind 0.0.0.0 --poll 700ms --disableFastRender --cleanDestinationDir --gc

serve: preview

clean:
	rm -rf public resources/_gen

uninstall-hugo:
	rm -rf $(HUGO_DIR)
