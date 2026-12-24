.DEFAULT_GOAL := help
.PHONY: help run dev build clean stop

help:  ## Show these commands
	@grep -E '^[a-z]+:.*##' $(MAKEFILE_LIST) | sed -E 's/:.*## /\t/' | expand -t 10

run:  ## Prove, build and run the program
	bazel run :program

dev:  ## Recheck proofs quickly after an edit (ONLY=prefix for some functions)
	bazel run :program.dev $(if $(ONLY),-- --only $(ONLY))

build:  ## Prove and build, without running
	bazel build :program

clean:  ## Delete this project's build output (the next build takes minutes)
	bazel clean

stop:  ## Stop Bazel's background server to free memory
	bazel shutdown
