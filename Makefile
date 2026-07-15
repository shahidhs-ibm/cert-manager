include Makefile.org

COMPONENT ?= controller

.PHONY: docker-build
docker-build:
	$(CTR) build -f Dockerfile.ubi9 \
		--build-arg COMPONENT=$(COMPONENT) \
		-t cert-manager-$(COMPONENT):$(VERSION) .
