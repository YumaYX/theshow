.DEFAULT_GOAL := recreate

VAGRANT ?= vagrant
PROVIDER ?= libvirt
LIBVIRT_URI ?= qemu:///system
DOMAIN_PREFIX ?= $(shell basename "$(CURDIR)" | tr -cd 'A-Za-z0-9_.-')
DOMAIN_NAME ?= $(DOMAIN_PREFIX)_default

.PHONY: recreate all up v-up destroy v-destroy clean-domain down ssh status provision reload halt clean

recreate: destroy up

all: recreate

up:
	$(VAGRANT) up --provider=$(PROVIDER)

v-up: up

ssh:
	$(VAGRANT) ssh --tty -c "sudo -i"

status:
	$(VAGRANT) status

provision:
	$(VAGRANT) provision

reload:
	$(VAGRANT) reload

halt:
	$(VAGRANT) halt

destroy:
	$(MAKE) clean-domain
	-$(VAGRANT) destroy -f
	-rm -rf .vagrant

v-destroy: destroy

clean-domain:
	@for d in $$(virsh -c $(LIBVIRT_URI) list --all --name 2>/dev/null | awk -v n="$(DOMAIN_NAME)" '$$0 == n || index($$0, n "_") == 1' || true); do \
		echo "Removing leftover libvirt domain: $$d"; \
		virsh -c $(LIBVIRT_URI) destroy "$$d" >/dev/null 2>&1 || true; \
		virsh -c $(LIBVIRT_URI) undefine "$$d" --remove-all-storage >/dev/null 2>&1 || \
		virsh -c $(LIBVIRT_URI) undefine "$$d" >/dev/null 2>&1 || true; \
	done

down: destroy

clean: destroy
