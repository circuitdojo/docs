.POSIX:

OPTIMIZED_DIR := optimized
DEST_DIR := book

SERVER := 159.65.226.127
USER := root
TARGET := docs
CONTENT_DIR := src

# Full path
DEPLOY_DIR := /usr/local/bastille/jails/caddy/root/var/www/$(TARGET).jaredwolff.com

IMAGES := \
	$(wildcard $(CONTENT_DIR)/img/*.jpg) \
	$(wildcard $(CONTENT_DIR)/img/*.JPG) \
	$(wildcard $(CONTENT_DIR)/img/*.jpeg) \
	$(wildcard $(CONTENT_DIR)/img/*.png) \
	$(wildcard $(CONTENT_DIR)/img/*/*.jpg) \
	$(wildcard $(CONTENT_DIR)/img/*/*.JPG) \
	$(wildcard $(CONTENT_DIR)/img/*/*.jpeg) \
	$(wildcard $(CONTENT_DIR)/img/*/*.png) \
	$(wildcard $(CONTENT_DIR)/*/img/*.jpg) \
	$(wildcard $(CONTENT_DIR)/*/img/*.jpeg) \
	$(wildcard $(CONTENT_DIR)/*/img/*.png) \
	$(wildcard $(CONTENT_DIR)/*/img/*.JPG) \

OPTIMIZED_IMAGES := \
	$(subst $(CONTENT_DIR)/,$(OPTIMIZED_DIR)/,$(IMAGES))

.PHONY: all
all: build optimize

.PHONY: clean
clean:
	rm -rf $(DEST_DIR)/
	rm -rf $(OPTIMIZED_DIR)/

.PHONY: serve
serve:
	mdbook serve -p 3001

.PHONY: ssh
ssh:
	@ssh $(USER)@$(SERVER)

.PHONY: build
build:
	@echo "🍳 Generating site"
	@echo "Processing images: $(IMAGES)"
	mdbook build
	# Create optimized directory if it doesn't exist
	mkdir -p $(OPTIMIZED_DIR)/
	rsync -av --del -f"+ */" -f"- *" $(CONTENT_DIR)/ $(OPTIMIZED_DIR)/

.PHONY: optimize
optimize: build $(OPTIMIZED_IMAGES)
	@echo "🧂 Optimizing images"
	# Copy optimized images to destination
	rsync -r $(OPTIMIZED_DIR)/ $(DEST_DIR)/
	du -sh $(CONTENT_DIR)/
	du -sh $(DEST_DIR)/

# Rule to handle image optimization with better error handling
$(OPTIMIZED_IMAGES):
	@echo "Processing image: $(subst $(OPTIMIZED_DIR)/,$(CONTENT_DIR)/,$@)"
	@if [ -f "$(subst $(OPTIMIZED_DIR)/,$(CONTENT_DIR)/,$@)" ]; then \
		echo "Converting $(subst $(OPTIMIZED_DIR)/,$(CONTENT_DIR)/,$@) to $@"; \
		magick convert -strip -compress JPEG -resize '730>' "$(subst $(OPTIMIZED_DIR)/,$(CONTENT_DIR)/,$@)" "$@" || true; \
	else \
		echo "Warning: Source image not found: $(subst $(OPTIMIZED_DIR)/,$(CONTENT_DIR)/,$@)"; \
	fi

.PHONY: deploy
deploy: all
	@echo rsync to $(DEPLOY_DIR)
	@ssh $(USER)@$(SERVER) mkdir -p $(DEPLOY_DIR)
	@rsync -zr --del $(DEST_DIR)/ $(USER)@$(SERVER):$(DEPLOY_DIR)/
	@echo "🚀 Docs are deployed!"
