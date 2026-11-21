POCKETBASE_VERSION := v0.42.3
XPB_VERSION := v0.1.0
PLUGIN_MODULE := github.com/mjadobson/pb-plugin-base

.PHONY: build-pocketbase-binary
build-pocketbase-binary:
	go run github.com/pocketbuilds/xpb/cmd/xpb@$(XPB_VERSION) build $(POCKETBASE_VERSION) \
		--with github.com/pocketbuilds/xpb@$(XPB_VERSION) \
		--with "$(PLUGIN_MODULE)=$(CURDIR)" \
		--output "$(CURDIR)/pocketbase"
