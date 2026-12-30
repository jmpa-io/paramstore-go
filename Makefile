
# Default PROJECT, if not given by another Makefile.
ifndef PROJECT
PROJECT=paramstore
endif

# Targets.
get: binary-go-get ## Builds the 'get' binary.
tracing: binary-go-tracing ## Builds the 'tracing' binary.
run: get tracing

PHONY += get tracing run

---: ## ---

# Includes the common Makefile.
# NOTE: this recursively goes back and finds the `.git` directory and assumes
# this is the root of the project. This could have issues when this assumtion
# is incorrect.
include $(shell d=$$PWD; while [ ! -e "$$d/.git" ] && [ -n "$$d" ]; do d=$${d%/*}; done; echo "$${d:-/}")/Makefile.common.mk

