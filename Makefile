.DEFAULT_GOAL := help

# Assumes SolidCraft 0.70.0 (`solidcraft-cli` on PATH, or SOLIDCRAFT_CLI set
# to its path; on macOS the app bundle keeps it at
# /Applications/SolidCraft.app/Contents/MacOS/solidcraft-cli), Python 3 and
# Prettier 3.x. Run from the repository root.
SOLIDCRAFT_CLI ?= solidcraft-cli
SC := $(SOLIDCRAFT_CLI)
MODEL := iholder-pro/v1
CABLE := cable-organizer/v1
PAPER := paper-holder/v1
PAPER_V2 := paper-holder/v2
SCRATCH ?= $(patsubst %/,%,$(or $(TMPDIR),/tmp))/models-build
RENDER_DEPS := $(MODEL)/iholder-pro.sc $(MODEL)/render/scene.json

# Rotation that lays the holder on its side face, ready to print.
LAY_ON_SIDE := {"bodies":["Holder"],"axis":[0,1,0],"angle":90,\
 "translate":["plate_drop","hook_reach","plate_width / 2"]}
LAY_CABLE_ON_SIDE := {"bodies":["Holder"],"axis":[0,1,0],"angle":90,\
 "translate":["datum","datum","width / 2"]}
LAY_PAPER_ON_SIDE := {"bodies":["Holder"],"axis":[0,1,0],"angle":90,\
 "translate":["0","hook_reach","half_width"]}
LAY_PAPER_V2_ON_SIDE := {"bodies":["Holder"],"axis":[0,1,0],"angle":90,\
 "translate":["edge_radius - base_run","hook_reach","plate_width / 2"]}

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
build: $(MODEL)/iholder-pro.stl $(CABLE)/cable-organizer.stl $(PAPER)/paper-holder.stl $(PAPER_V2)/paper-holder.stl ## Build designs and print files

$(MODEL)/iholder-pro.sc: $(MODEL)/iholder-pro.json
	$(SC) run $< --save $@ --quiet
	rm -f $@.bak

$(SCRATCH)/print.sc: $(MODEL)/iholder-pro.sc
	@mkdir -p $(SCRATCH)
	$(SC) exec --in $< --save $@ solid.move '$(LAY_ON_SIDE)' > /dev/null
	rm -f $@.bak

$(MODEL)/iholder-pro.stl: $(SCRATCH)/print.sc
	$(SC) run $< --out $@ --quiet

$(CABLE)/cable-organizer.sc: $(CABLE)/cable-organizer.json
	$(SC) run $< --save $@ --quiet
	rm -f $@.bak

$(SCRATCH)/cable-print.sc: $(CABLE)/cable-organizer.sc
	@mkdir -p $(SCRATCH)
	$(SC) exec --in $< --save $@ solid.move '$(LAY_CABLE_ON_SIDE)' > /dev/null
	rm -f $@.bak

$(CABLE)/cable-organizer.stl: $(SCRATCH)/cable-print.sc
	$(SC) run $< --out $@ --quiet

$(PAPER)/paper-holder.sc: $(PAPER)/paper-holder.json
	$(SC) run $< --save $@ --quiet
	rm -f $@.bak

$(SCRATCH)/paper-print.sc: $(PAPER)/paper-holder.sc
	@mkdir -p $(SCRATCH)
	$(SC) exec --in $< --save $@ solid.move '$(LAY_PAPER_ON_SIDE)' > /dev/null
	rm -f $@.bak

$(PAPER)/paper-holder.stl: $(SCRATCH)/paper-print.sc
	$(SC) run $< --out $@ --quiet

$(PAPER_V2)/paper-holder.sc: $(PAPER_V2)/paper-holder.json
	$(SC) run $< --save $@ --quiet
	rm -f $@.bak

$(SCRATCH)/paper-v2-print.sc: $(PAPER_V2)/paper-holder.sc Makefile
	@mkdir -p $(SCRATCH)
	$(SC) exec --in $< --save $@ solid.move '$(LAY_PAPER_V2_ON_SIDE)' > /dev/null
	rm -f $@.bak

$(PAPER_V2)/paper-holder.stl: $(SCRATCH)/paper-v2-print.sc
	$(SC) run $< --out $@ --quiet

.PHONY: render
render: $(RENDER_DEPS) render-cable render-paper render-paper-v2 ## Render all models on the GPU
	@mkdir -p $(SCRATCH)
	$(SC) run $(MODEL)/render/scene.json --in $(MODEL)/iholder-pro.sc \
		--save $(SCRATCH)/scene.sc --quiet
	rm -f $(SCRATCH)/scene.sc.bak
	$(SC) render $(SCRATCH)/scene.sc --setup Front --overwrite \
		--timeout 3600 --out $(MODEL)/render/front.png > /dev/null
	$(SC) render $(SCRATCH)/scene.sc --setup Back --overwrite \
		--timeout 3600 --out $(MODEL)/render/back.png > /dev/null

.PHONY: render-cable
render-cable: $(CABLE)/cable-organizer.sc $(CABLE)/render/scene.json ## Render the cable organizer on the GPU
	@mkdir -p $(SCRATCH)
	$(SC) run $(CABLE)/render/scene.json --in $< --save $(SCRATCH)/cable-scene.sc --quiet
	rm -f $(SCRATCH)/cable-scene.sc.bak
	$(SC) render $(SCRATCH)/cable-scene.sc --setup Front --overwrite \
		--timeout 3600 --out $(CABLE)/render/front.png > /dev/null
	$(SC) render $(SCRATCH)/cable-scene.sc --setup Back --overwrite \
		--timeout 3600 --out $(CABLE)/render/back.png > /dev/null

.PHONY: render-paper
render-paper: $(PAPER)/paper-holder.sc $(PAPER)/render/scene.json ## Render the paper holder on the GPU
	@mkdir -p $(SCRATCH)
	$(SC) run $(PAPER)/render/scene.json --in $< --save $(SCRATCH)/paper-scene.sc --quiet
	rm -f $(SCRATCH)/paper-scene.sc.bak
	$(SC) render $(SCRATCH)/paper-scene.sc --setup Back --overwrite \
		--timeout 3600 --out $(PAPER)/render/back.png > /dev/null
	$(SC) render $(SCRATCH)/paper-scene.sc --setup Front --overwrite \
		--timeout 3600 --out $(PAPER)/render/front.png > /dev/null

.PHONY: render-paper-v2
render-paper-v2: $(PAPER_V2)/paper-holder.sc $(PAPER_V2)/render/scene.json ## Render the A4 support on the GPU
	@mkdir -p $(SCRATCH)
	$(SC) run $(PAPER_V2)/render/scene.json --in $< --save $(SCRATCH)/paper-v2-scene.sc --quiet
	rm -f $(SCRATCH)/paper-v2-scene.sc.bak
	$(SC) render $(SCRATCH)/paper-v2-scene.sc --setup Back --overwrite \
		--timeout 3600 --out $(PAPER_V2)/render/back.png > /dev/null
	$(SC) render $(SCRATCH)/paper-v2-scene.sc --setup Front --overwrite \
		--timeout 3600 --out $(PAPER_V2)/render/front.png > /dev/null

.PHONY: check-model
check-model: ## Build each script into scratch; require one closed body per model
	@mkdir -p $(SCRATCH)
	$(SC) run $(MODEL)/iholder-pro.json --save $(SCRATCH)/check.sc --quiet
	rm -f $(SCRATCH)/check.sc.bak
	$(SC) eval $(SCRATCH)/check.sc | python3 -c "$(CHECK_BODY)"
	$(SC) run $(CABLE)/cable-organizer.json --save $(SCRATCH)/cable-check.sc --quiet
	rm -f $(SCRATCH)/cable-check.sc.bak
	$(SC) eval $(SCRATCH)/cable-check.sc | python3 -c "$(CHECK_BODY)"
	$(SC) run $(PAPER)/paper-holder.json --save $(SCRATCH)/paper-check.sc --quiet
	rm -f $(SCRATCH)/paper-check.sc.bak
	$(SC) eval $(SCRATCH)/paper-check.sc | python3 -c "$(CHECK_BODY)"
	$(SC) run $(PAPER_V2)/paper-holder.json --save $(SCRATCH)/paper-v2-check.sc --quiet
	rm -f $(SCRATCH)/paper-v2-check.sc.bak
	$(SC) eval $(SCRATCH)/paper-v2-check.sc | python3 -c "$(CHECK_BODY)"

.PHONY: format
format: ## Rewrite every Markdown file with Prettier
	prettier --write "**/*.md"

.PHONY: format-check
format-check: ## Verify Markdown formatting without changing files
	prettier --check "**/*.md"

.PHONY: check
check: check-model format-check ## Run every gate: design, Markdown
