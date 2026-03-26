SHELL := /bin/sh

PACKAGE_DIRS := $(shell find packages -mindepth 2 -maxdepth 3 -name pubspec.yaml -exec dirname {} \; | sort)
WORKSPACES := . $(PACKAGE_DIRS)

.PHONY: list get upgrade analyze test clean format

define run_in_workspaces
	@for dir in $(WORKSPACES); do \
		echo "==> $$dir"; \
		( cd "$$dir" && $(1) ) || exit $$?; \
	done
endef

define run_tests_in_workspaces
	@for dir in $(WORKSPACES); do \
		echo "==> $$dir"; \
		( cd "$$dir" && flutter test ); \
		status=$$?; \
		if [ $$status -eq 79 ]; then \
			echo "No tests found. Skipping."; \
		elif [ $$status -ne 0 ]; then \
			exit $$status; \
		fi; \
	done
endef

test:
	$(run_tests_in_workspaces)


list:
	@printf '%s\n' $(WORKSPACES)

get:
	$(call run_in_workspaces,flutter pub get)

upgrade:
	$(call run_in_workspaces,flutter pub upgrade)

analyze:
	$(call run_in_workspaces,flutter analyze)

clean:
	$(call run_in_workspaces,flutter clean)

format:
	@flutter format --set-exit-if-changed .