# The build of every component: each component's Makefile is the one line
# "include ../component.mk", run in the component's directory (paths here
# are relative to it). The top-level Makefile runs them all.
#
# *.inc.scad files are not models, the models include them. They are copied
# to target/ (models are rendered from there), and every model of the
# component depends on them. make removes the copies when it is done
# (intermediate files), so a target/ restored by the build workflow is up to
# date as long as its markers are. A copy keeps its source's time, so making
# it for one model does not make it newer than the others'. The shared ones
# in ../lib (bought parts every component uses, like the Arduino Nano) are
# copied the same way.
INCLUDE_SCADS=$(wildcard *.inc.scad)
LIB_SCADS=$(wildcard ../lib/*.inc.scad)
INCLUDE_COPIES=$(INCLUDE_SCADS:%=target/%) $(LIB_SCADS:../lib/%=target/%)
# (said explicitly: with .SECONDEXPANSION, below, make would keep them)
.INTERMEDIATE: $(INCLUDE_COPIES)
MODEL_SCADS=$(filter-out $(INCLUDE_SCADS),$(wildcard *.scad))
# Other components' files a model takes modules from (use <../../<dir>/<file>>,
# from target/: the frame's complete cockpit), with their includes: every
# model depends on them. Their includes of lib/ are found on OPENSCADPATH.
USE_SCADS=$(sort $(shell sed -n 's|.*use <\.\./\(\.\./[^>]*\.scad\)>.*|\1|p' $(MODEL_SCADS)))
USE_DEPS=$(USE_SCADS) $(wildcard $(addsuffix *.inc.scad,$(sort $(dir $(USE_SCADS)))))
export OPENSCADPATH:=$(abspath ../lib)$(if $(OPENSCADPATH),:$(OPENSCADPATH))
MODEL_MARKS=$(MODEL_SCADS:%.scad=target/%)
VIEW_MARKS=$(MODEL_SCADS:%.scad=target/%.views)
PART_MARKS=$(MODEL_SCADS:%.scad=target/%.parts)
# Slicer projects: the files with STLs (modules, or a whole model)
PROJECT_SCADS=$(filter-out /dev/null,$(sort $(shell grep -l "Make module" /dev/null $(MODEL_SCADS)) \
	$(shell grep -L "Make module\|Make view\|Make print" /dev/null $(MODEL_SCADS))))
PROJECTS=$(PROJECT_SCADS:%.scad=target/%.project.3mf)
GITREV=$(shell git rev-parse --short HEAD)

# OpenSCAD is $(OPENSCAD): unset, a recipe line "@$(OPENSCAD) -o ..." would
# start with "-", which make takes as "ignore errors", and the markers would
# be made without their STLs
ifeq ($(strip $(OPENSCAD)),)
ifneq ($(filter-out clean colorschemes,$(or $(MAKECMDGOALS),build)),)
$(error OPENSCAD is not set: set it to the OpenSCAD command (see README.md, Building))
endif
endif

# Views are rendered at twice the size, then trimmed, scaled down (that is
# the anti-aliasing) and centered with a margin, if ImageMagick is available.
# Every view comes in two themes (the design system's light and dark
# ground, "tile"): target/<file>_<view>.png and <file>_<view>_dark.png. It
# is rendered once, with the light ground (colour scheme "Cockpit light", a
# copy of OpenSCAD's Tomorrow with that background, viewer/colorschemes/);
# the dark one swaps the ground's pixels for the dark ground before scaling
# down, so the anti-aliased edges carry the right ground (the render has hard
# edges; see-through parts in front of the ground keep the light one, and
# without ImageMagick there is no dark view). The hero (target/<file>_hero.png) and the thumbnail
# (<file>_thumb.png), and their _dark copies, are cut from the main view (or
# the first). View names hero, thumb and *_dark are reserved.
VIEW_SIZE=1600x1200
VIEW_FIT=1440x1080
HERO_SIZE=1600x900
HERO_FIT=1440x810
THUMB_SIZE=640x480
THUMB_FIT=576x432
# The light one is the colour scheme's background
VIEW_BACKGROUND_light=\#f8f8f8
VIEW_BACKGROUND_dark=\#161b22
VIEW_RENDER_SIZE=3200,2400
VIEW_OPTS=--preview --viewall --autocenter --projection=p
# OpenSCAD finds render colour schemes in its user config directory: the
# Makefile copies the scheme there
COLORSCHEME_DIR=$(HOME)/.config/OpenSCAD/color-schemes/render
COLORSCHEMES=$(COLORSCHEME_DIR)/cockpit-light.json
# Not intermediate: make must not delete them when it is done (other
# components' makes, run in parallel, use them)
.SECONDARY: $(COLORSCHEMES)

# Prints: 2D drawings exported 1:1 to a PDF page (filled black on white,
# with OpenSCAD's scale bar to check the printer did not scale it), for
# parts printed on paper, like the compass card. "Make print <name>
# <colour>,<colour>,..." makes a colour print: the statement is rendered
# once per colour with print_color set to it (the file draws only that
# colour's shapes then), filled with it, and qpdf lays the layers over each
# other in the order given. The export centers each layer on its own
# outline: the file draws registration marks in every layer.
PRINT_OPTS=-O export-pdf/paper-size=a4 -O export-pdf/orientation=auto \
	-O export-pdf/fill=true -O export-pdf/stroke=false

# Comments out every marker line, the recipes then uncomment one at a time
COMMENT_MARKERS=-e "s/{{gitrev}}/$(GITREV)/g" \
	-e "s/\(.*Make module.*\)/\/\/\1/g" \
	-e "s/\(.*Ignore module.*\)/\/\/\1/g" \
	-e "s/\(.*Make view.*\)/\/\/\1/g" \
	-e "s/\(.*Make print.*\)/\/\/\1/g" \
	-e "s/\(.*Make part.*\)/\/\/\1/g"

# Every module, view and part is a make job of its own, with a marker
# target/<file>.<name>.module, <file>.<name>.view or <file>.<name>.part, so make -j renders a file's in parallel. The
# file's marker (target/<file>, .views, .parts) depends on them and finishes
# the file. The markers are intermediate: make removes them when it is
# done, and does not make them again while the file's marker is up to date.
.SECONDEXPANSION:
# The names of a file's markers of a kind: $(call marker_names,<kind>,<file>)
marker_names=$(shell grep -o "Make $(1) [^ ]*" $(2) 2>/dev/null | cut -d " " -f 3)
# A file's marker is made again when an output of it is missing (a render
# that failed without stopping make, or an output deleted by hand), not
# only when a source changed: $(call missing,<outputs>) is FORCE then
missing=$(if $(filter-out $(wildcard $(1)),$(1)),FORCE)
# Its STLs: one per module, or the whole model (no modules, views or prints)
model_stls=$(if $(call marker_names,module,$(1).scad),\
	$(foreach m,$(call marker_names,module,$(1).scad),target/$(1)_$(m).stl),\
	$(if $(shell grep -l "Make view\|Make print" $(1).scad),,target/$(1).stl))
# A module's, view's or part's file and name
MARKER_FILE=$(basename $*)
MARKER_NAME=$(patsubst .%,%,$(suffix $*))

build: models views parts projects

# The views' colour schemes alone: the top-level Makefile installs them
# before it runs the components in parallel
colorschemes: $(COLORSCHEMES)

models: $(MODEL_MARKS)

projects: $(PROJECTS)

views: $(VIEW_MARKS)

parts: $(PART_MARKS)

$(COLORSCHEME_DIR)/%.json: ../viewer/colorschemes/%.json
	@mkdir -p $(COLORSCHEME_DIR)
	@cp $< $@

target/%.inc.scad: %.inc.scad
	@mkdir -p target/
	@sed $(COMMENT_MARKERS) <$< >$@
	@touch -r $< $@

target/%.inc.scad: ../lib/%.inc.scad
	@mkdir -p target/
	@sed $(COMMENT_MARKERS) <$< >$@
	@touch -r $< $@

target/%.module: $$(basename $$*).scad $(INCLUDE_COPIES) $(USE_DEPS)
	@mkdir -p target/
	@echo "Making sub-model $(MARKER_NAME) of $<"
	@sed $(COMMENT_MARKERS) <$< | sed "s/\/*\(.*\)Make module $(MARKER_NAME)\( .*\)*$$/\1/g" >target/.model_$*.scad
	@$(OPENSCAD) -o target/$(MARKER_FILE)_$(MARKER_NAME).stl target/.model_$*.scad
	@touch $@

target/%: %.scad $(INCLUDE_COPIES) $(USE_DEPS) \
		$$(foreach m,$$(call marker_names,module,$$*.scad),target/$$*.$$(m).module) \
		$$(call missing,$$(call model_stls,$$*))
	@mkdir -p target/
	@sed $(COMMENT_MARKERS) <$< >target/$<
	@if grep "Make module" >/dev/null $<; \
	then                                  \
		echo "Made multi module models $<"; \
	elif grep "Make view\|Make print" >/dev/null $<; \
	then                                  \
		echo "No models in $<, only views or prints"; \
		$(OPENSCAD) -o target/.check_$*.echo target/$< || exit 1; \
	else                                  \
		echo "Making single module model $<"; \
		$(OPENSCAD) -o $@.stl target/$< || exit 1; \
	fi;
	@grep -o "Make print .*" <$< | while read make print name colors rest; \
	do \
		echo "Making print $$name"; \
		sed "s/\/*\(.*\)Make print $$name\( .*\)*$$/\1/g" <target/$< >target/.print_$*.scad; \
		if [ -z "$$colors" ]; \
		then \
			$(OPENSCAD) $(PRINT_OPTS) -o $@_$$name.pdf target/.print_$*.scad || exit 1; \
		else \
			rm -f $@_$$name.pdf; \
			scale=true; \
			for c in `echo $$colors | tr , " "`; \
			do \
				echo "Making print $$name, $$c"; \
				$(OPENSCAD) $(PRINT_OPTS) -O export-pdf/fill-color=$$c -O export-pdf/show-scale=$$scale \
					-D "print_color=\"$$c\"" -o target/.print_$*_layer.pdf target/.print_$*.scad || exit 1; \
				if [ -f $@_$$name.pdf ]; \
				then \
					qpdf --warning-exit-0 $@_$$name.pdf --overlay target/.print_$*_layer.pdf -- \
						target/.print_$*_all.pdf || exit 1; \
					mv target/.print_$*_all.pdf $@_$$name.pdf; \
				else \
					mv target/.print_$*_layer.pdf $@_$$name.pdf; \
				fi; \
				scale=false; \
			done; \
		fi; \
	done
	@touch $@

# Views: "<statement> // Make view <name> <rx>,<ry>,<rz>" renders the
# statement to target/<file>_<name>.png and <file>_<name>_dark.png, seen
# from that camera rotation; the main view (or the first) also makes the
# hero and the thumbnail in both themes
target/%.view: $$(basename $$*).scad $(INCLUDE_COPIES) $(USE_DEPS) \
		$(wildcard ../viewer/colorschemes/*.json) | $(COLORSCHEMES)
	@mkdir -p target/
	@case $(MARKER_NAME) in hero|thumb|*_dark) echo "$<: view name $(MARKER_NAME) is reserved" >&2; exit 1;; esac
	@echo "Making view $(MARKER_NAME) of $<"
	@sed $(COMMENT_MARKERS) <$< | sed "s/\/*\(.*\)Make view $(MARKER_NAME) .*$$/\1/g" >target/.view_$*.scad
	@png=target/$(MARKER_FILE)_$(MARKER_NAME); \
	rotation=`grep -o "Make view $(MARKER_NAME) .*" <$< | cut -d " " -f 4`; \
	$(OPENSCAD) $(VIEW_OPTS) --colorscheme="Cockpit light" --imgsize=$(VIEW_RENDER_SIZE) \
		--camera=0,0,0,$$rotation,0 -o $$png.png target/.view_$*.scad || exit 1; \
	if command -v convert >/dev/null; \
	then \
		convert $$png.png -fill "$(VIEW_BACKGROUND_dark)" -opaque "$(VIEW_BACKGROUND_light)" \
			-trim +repage -resize $(VIEW_FIT) \
			-background "$(VIEW_BACKGROUND_dark)" -gravity center -extent $(VIEW_SIZE) $${png}_dark.png; \
		convert $$png.png -trim +repage -resize $(VIEW_FIT) \
			-background "$(VIEW_BACKGROUND_light)" -gravity center -extent $(VIEW_SIZE) $$png.png; \
	fi
	@touch $@

target/%.views: %.scad $(INCLUDE_COPIES) $(USE_DEPS) $(wildcard ../viewer/colorschemes/*.json) \
		$$(foreach v,$$(call marker_names,view,$$*.scad),target/$$*.$$(v).view) \
		$$(call missing,$$(foreach v,$$(call marker_names,view,$$*.scad),target/$$*_$$(v).png)) \
		| $(COLORSCHEMES)
	@mkdir -p target/
	@if grep "Make view" >/dev/null $< && command -v convert >/dev/null; \
	then \
		views=`grep -o "Make view .*" <$< | cut -d " " -f 3`; \
		main=`echo "$$views" | head -1`; \
		if echo "$$views" | grep -x main >/dev/null; then main=main; fi; \
		echo "Making hero and thumbnail from $$main"; \
		for theme in light dark; \
		do \
			if [ $$theme = light ]; then sfx=; bg="$(VIEW_BACKGROUND_light)"; \
			else sfx=_dark; bg="$(VIEW_BACKGROUND_dark)"; fi; \
			convert target/$*_$$main$$sfx.png -trim +repage -resize $(HERO_FIT) \
				-background "$$bg" -gravity center -extent $(HERO_SIZE) target/$*_hero$$sfx.png; \
			convert target/$*_$$main$$sfx.png -trim +repage -resize $(THUMB_FIT) \
				-background "$$bg" -gravity center -extent $(THUMB_SIZE) target/$*_thumb$$sfx.png; \
		done; \
	fi
	@touch $@

# Parts of the interactive 3D view (viewer/): "<statement> // Make part
# <name> <x>,<y>,<z> [<component>/<file>]" renders the statement to
# target/<file>_<name>.3mf with its colours, viewer/glb.py makes that
# target/<file>_<name>.glb.gz (the viewer's), and target/<file>_parts.json
# lists the parts in the order given, each with its offset when exploded
# and the file it comes from, if given (the viewer links its page and its
# own 3D view), the model's name (the first line of the .scad up to its
# colon), its page (<dir>/README.md for a directory with one model with
# parts, else <dir>/<file>.md) and every named view's camera; the viewer
# starts from the "main" view's camera (or the first view's, or 55,0,-35)
target/%.part: $$(basename $$*).scad $(INCLUDE_COPIES) $(USE_DEPS) ../viewer/glb.py
	@mkdir -p target/
	@echo "Making part $(MARKER_NAME) of $<"
	@sed $(COMMENT_MARKERS) <$< | sed "s/\/*\(.*\)Make part $(MARKER_NAME) .*$$/\1/g" >target/.part_$*.scad
	@$(OPENSCAD) -o target/$(MARKER_FILE)_$(MARKER_NAME).3mf target/.part_$*.scad
	@python3 -I ../viewer/glb.py target/$(MARKER_FILE)_$(MARKER_NAME).3mf target/$(MARKER_FILE)_$(MARKER_NAME).glb.gz
	@touch $@

target/%.parts: %.scad $(INCLUDE_COPIES) $(USE_DEPS) ../viewer/glb.py \
		$$(foreach p,$$(call marker_names,part,$$*.scad),target/$$*.$$(p).part) \
		$$(call missing,$$(foreach p,$$(call marker_names,part,$$*.scad),target/$$*_$$(p).glb.gz))
	@mkdir -p target/
	@rm -f target/$*_parts.json
	@if grep "Make part" >/dev/null $<; \
	then \
		name=`head -1 $< | sed 's|^// *||; s|:.*||; s|[\\"]|\\\\&|g'`; \
		if [ `grep -l "Make part" $(MODEL_SCADS) | wc -l` = 1 ]; then page=README.md; else page=$*.md; fi; \
		view=`grep -o "Make view main .*" <$< | cut -d " " -f 4`; \
		[ -n "$$view" ] || view=`grep -o "Make view .*" <$< | head -1 | cut -d " " -f 4`; \
		[ -n "$$view" ] || view=55,0,-35; \
		views=`grep -o "Make view .*" <$< | while read make v n r rest; do printf '"%s": [%s], ' "$$n" "$$r"; done | sed 's/, $$//'`; \
		printf '{\n  "name": "%s",\n  "page": "%s",\n  "component": "%s",\n  "file": "%s",\n  "gitrev": "%s",\n  "view": [%s],\n  "views": {%s},\n  "parts": [' \
			"$$name" "$(notdir $(CURDIR))/$$page" "$(notdir $(CURDIR))" "$<" "$(GITREV)" "$$view" "$$views" >target/.parts_$*.json; \
		sep=; \
		for p in `grep -o "Make part .*" <$< | cut -d " " -f 3`; \
		do \
			offset=`grep -o "Make part $$p .*" <$< | cut -d " " -f 4`; \
			source=`grep -o "Make part $$p .*" <$< | cut -d " " -f 5 | tr -d " \r"`; \
			printf '%s\n    {"name": "%s", "file": "%s", "explode": [%s]%s}' \
				"$$sep" "$$p" "$*_$$p.glb.gz" "$$offset" \
				"$${source:+, \"source\": \"$$source\"}" >>target/.parts_$*.json; \
			sep=,; \
		done; \
		printf '\n  ]\n}\n' >>target/.parts_$*.json; \
		mv target/.parts_$*.json target/$*_parts.json; \
	fi
	@touch $@

# Slicer projects: "<statement> // Make module <name> [<colour>]
# [<material>] [<key>=<value> ...]": slicer/project.py puts the file's
# STLs on plates in target/<file>.project.3mf, with the printer, process
# and filament settings of slicer/template.3mf (a project saved in
# Anycubic Slicer Next); <name>_<colour> modules are parts of <name>'s
# object in that filament, <material> a filament type of the template
# (pla, petg), <key>=<value> the slicer's settings for the object
target/%.project.3mf: target/% ../slicer/project.py ../slicer/template.3mf
	@echo "Making slicer project $@"
	@python3 -I ../slicer/project.py $*.scad ../slicer/template.3mf $@

clean:
	rm -rf target

.PHONY: build models views parts projects colorschemes clean FORCE

FORCE:
