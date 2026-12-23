.DEFAULT_GOAL := help

# Assumes SolidCraft 0.30.1 (`solidcraft-cli` on PATH, or SOLIDCRAFT_CLI set
# to its path; on macOS the app bundle keeps it at
# /Applications/SolidCraft.app/Contents/MacOS/solidcraft-cli), Python 3 and
# Prettier 3.x. Run from the repository root.
SOLIDCRAFT_CLI ?= solidcraft-cli
SC := $(SOLIDCRAFT_CLI)
MODEL := iholder-pro/v1
SCRATCH ?= $(patsubst %/,%,$(or $(TMPDIR),/tmp))/models-build
RENDER_DEPS := $(MODEL)/iholder-pro.sc $(MODEL)/render/scene.json

# Rotation that lays the holder on its side face, ready to print.
LAY_ON_SIDE := {"bodies":["Holder"],"axis":[0,1,0],"angle":90,\
 "translate":["plate_drop","hook_reach","plate_width / 2"]}

# Reads `solidcraft-cli eval` output and fails unless it holds one closed body.
CHECK_BODY := import json, sys; d = json.load(sys.stdin); b = d['bodies']; \
 ok = d['body_count'] == 1 and b[0]['closed']; \
 state = 'PASS' if ok else 'FAIL'; \
 print('%s: volume %.3f mm3, %d body, closed=%s' % (state, \
 b[0]['volume_mm3'], d['body_count'], b[0]['closed'])); \
 sys.exit(0 if ok else 1)

.PHONY: help
help: ## Show available targets
	@awk 'BEGIN { FS = "## " } /^[a-zA-Z0-9_-]+:.* ##/ \
	{ sub(/:.*/, "", $$1); printf "  %-16s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

.PHONY: build
build: $(MODEL)/iholder-pro.stl ## Build design and print file

$(MODEL)/iholder-pro.sc: $(MODEL)/iholder-pro.json
	$(SC) run $< --save $@ --quiet
	rm -f $@.bak

$(SCRATCH)/print.sc: $(MODEL)/iholder-pro.sc
	@mkdir -p $(SCRATCH)
	$(SC) exec --in $< --save $@ solid.move '$(LAY_ON_SIDE)' > /dev/null
	rm -f $@.bak

$(MODEL)/iholder-pro.stl: $(SCRATCH)/print.sc
	$(SC) run $< --out $@ --quiet

.PHONY: render
render: $(RENDER_DEPS) ## Render the pictures of the part (GPU, about 5 min)
	@mkdir -p $(SCRATCH)
	$(SC) run $(MODEL)/render/scene.json --in $(MODEL)/iholder-pro.sc \
		--save $(SCRATCH)/scene.sc --quiet
	rm -f $(SCRATCH)/scene.sc.bak
	$(SC) render $(SCRATCH)/scene.sc --setup Front --overwrite \
		--timeout 3600 --out $(MODEL)/render/front.png > /dev/null
	$(SC) render $(SCRATCH)/scene.sc --setup Back --overwrite \
		--timeout 3600 --out $(MODEL)/render/back.png > /dev/null

.PHONY: check-model
check-model: ## Build the script into scratch; require one closed body
	@mkdir -p $(SCRATCH)
	$(SC) run $(MODEL)/iholder-pro.json --save $(SCRATCH)/check.sc --quiet
	rm -f $(SCRATCH)/check.sc.bak
	$(SC) eval $(SCRATCH)/check.sc | python3 -c "$(CHECK_BODY)"

.PHONY: format
format: ## Rewrite every Markdown file with Prettier
	prettier --write "**/*.md"

.PHONY: format-check
format-check: ## Verify Markdown formatting without changing files
	prettier --check "**/*.md"

.PHONY: check
check: check-model format-check ## Run every gate: design, Markdown
