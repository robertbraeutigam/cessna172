# *.inc.scad files are not models, the models include them. They are copied
# to target/ (models are rendered from there), and every model of the
# component depends on them. make removes the copies when it is done
# (intermediate files), so a target/ restored by the build workflow is up to
# date as long as its markers are. The shared ones in ../lib (bought parts
# every component uses, like the Arduino Nano) are copied the same way.
INCLUDE_SCADS=$(wildcard *.inc.scad)
LIB_SCADS=$(wildcard ../lib/*.inc.scad)
INCLUDE_COPIES=$(INCLUDE_SCADS:%=target/%) $(LIB_SCADS:../lib/%=target/%)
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
GITREV=$(shell git rev-parse --short HEAD)

# Views are rendered at twice the size, then trimmed, scaled down (that is
# the anti-aliasing) and centered with a margin, if ImageMagick is available
VIEW_SIZE=1600x1200
VIEW_FIT=1440x1080
VIEW_BACKGROUND=\#f8f8f8
VIEW_RENDER_SIZE=3200,2400
VIEW_OPTS=--preview --viewall --autocenter --projection=p --colorscheme=Tomorrow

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

# Montage: title, the "main" view, then the other views as thumbnails. The
# thumbnail tiles (380+2*10 wide) fill the 1600 width of VIEW_SIZE.
MONTAGE_TITLE_SIZE=1600x190
MONTAGE_COLUMNS=4
MONTAGE_THUMB=380x285+10+10

# Comments out every marker line, the recipes then uncomment one at a time
COMMENT_MARKERS=-e "s/{{gitrev}}/$(GITREV)/g" \
	-e "s/\(.*Make module.*\)/\/\/\1/g" \
	-e "s/\(.*Ignore module.*\)/\/\/\1/g" \
	-e "s/\(.*Make view.*\)/\/\/\1/g" \
	-e "s/\(.*Make print.*\)/\/\/\1/g" \
	-e "s/\(.*Make part.*\)/\/\/\1/g"

build: models views parts

models: $(MODEL_MARKS)

views: $(VIEW_MARKS)

parts: $(PART_MARKS)

target/%.inc.scad: %.inc.scad
	@mkdir -p target/
	@sed $(COMMENT_MARKERS) <$< >$@

target/%.inc.scad: ../lib/%.inc.scad
	@mkdir -p target/
	@sed $(COMMENT_MARKERS) <$< >$@

target/%: %.scad $(INCLUDE_COPIES) $(USE_DEPS)
	@mkdir -p target/
	@sed $(COMMENT_MARKERS) <$< >target/$<
	@if grep "Make module" >/dev/null $<; \
	then                                  \
		echo "Making multi module models $<"; \
		for m in `grep -o "Make module .*" <$< | cut -d " " -f 3`; \
		do \
			echo "Making sub-model $$m"; \
			sed "s/\/*\(.*\)Make module $$m *$$/\1/g" <target/$< >target/.model_$*.scad; \
			$(OPENSCAD) -o $@_$$m.stl target/.model_$*.scad || exit 1; \
		done; \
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
# statement to target/<file>_<name>.png, seen from that camera rotation
target/%.views: %.scad $(INCLUDE_COPIES) $(USE_DEPS)
	@mkdir -p target/
	@sed $(COMMENT_MARKERS) <$< >target/.views_$*.scad
	@grep -o "Make view .*" <$< | while read make view name rotation rest; \
	do \
		echo "Making view $$name"; \
		sed "s/\/*\(.*\)Make view $$name .*$$/\1/g" <target/.views_$*.scad >target/.view_$*.scad; \
		$(OPENSCAD) $(VIEW_OPTS) --imgsize=$(VIEW_RENDER_SIZE) --camera=0,0,0,$$rotation,0 \
			-o target/$*_$$name.png target/.view_$*.scad || exit 1; \
		if command -v convert >/dev/null; \
		then \
			convert target/$*_$$name.png -trim +repage -resize $(VIEW_FIT) \
				-background "$(VIEW_BACKGROUND)" -gravity center -extent $(VIEW_SIZE) \
				target/$*_$$name.png; \
		fi; \
	done
	@if grep "Make view" >/dev/null $< && command -v montage >/dev/null; \
	then \
		echo "Making montage"; \
		views=`grep -o "Make view .*" <$< | cut -d " " -f 3`; \
		main=`echo "$$views" | head -1`; \
		if echo "$$views" | grep -x main >/dev/null; then main=main; fi; \
		set --; \
		for v in $$views; \
		do \
			[ $$v = $$main ] || set -- "$$@" -label "`echo $$v | tr _ ' '`" target/$*_$$v.png; \
		done; \
		convert -size $(MONTAGE_TITLE_SIZE) xc:"$(VIEW_BACKGROUND)" -gravity north \
			-font DejaVu-Sans-Bold -pointsize 56 -fill "#22262b" \
			-annotate +0+36 "`head -1 $< | sed 's|^// *||'`" \
			-font DejaVu-Sans -pointsize 26 -fill "#7a828c" \
			-annotate +0+116 "$(notdir $(CURDIR))/$< · $(GITREV) · `date +%Y-%m-%d`" \
			-fill "#3d7bd9" -draw "rectangle 740,166 860,170" \
			target/.title_$*.png; \
		if [ $$# -gt 0 ]; \
		then \
			montage "$$@" -tile $(MONTAGE_COLUMNS)x -geometry $(MONTAGE_THUMB) \
				-font DejaVu-Sans -pointsize 26 -fill "#4a525c" \
				-background "$(VIEW_BACKGROUND)" target/.thumbs_$*.png; \
		else \
			convert -size 1x1 xc:"$(VIEW_BACKGROUND)" target/.thumbs_$*.png; \
		fi; \
		convert target/.title_$*.png target/$*_$$main.png target/.thumbs_$*.png \
			-background "$(VIEW_BACKGROUND)" -gravity center -append \
			-bordercolor "$(VIEW_BACKGROUND)" -border 0x30 +repage -depth 8 \
			target/$*_montage.png; \
	fi
	@touch $@

# Parts of the interactive 3D view (viewer/): "<statement> // Make part
# <name> <x>,<y>,<z> [<component>/<file>]" renders the statement to
# target/<file>_<name>.3mf with its colours, viewer/glb.py makes that
# target/<file>_<name>.glb.gz (the viewer's), and target/<file>_parts.json
# lists the parts in the order given, each with its offset when exploded
# and the file it comes from, if given (the viewer links its README and
# its own 3D view); the viewer starts from the "main" view's camera (or
# the first view's, or 55,0,-35)
target/%.parts: %.scad $(INCLUDE_COPIES) $(USE_DEPS) ../viewer/glb.py
	@mkdir -p target/
	@rm -f target/$*_parts.json
	@if grep "Make part" >/dev/null $<; \
	then \
		sed $(COMMENT_MARKERS) <$< >target/.parts_$*.scad; \
		title=`head -1 $< | sed 's|^// *||; s|[\\"]|\\\\&|g'`; \
		view=`grep -o "Make view main .*" <$< | cut -d " " -f 4`; \
		[ -n "$$view" ] || view=`grep -o "Make view .*" <$< | head -1 | cut -d " " -f 4`; \
		[ -n "$$view" ] || view=55,0,-35; \
		printf '{\n  "title": "%s",\n  "component": "%s",\n  "file": "%s",\n  "gitrev": "%s",\n  "view": [%s],\n  "parts": [' \
			"$$title" "$(notdir $(CURDIR))" "$<" "$(GITREV)" "$$view" >target/.parts_$*.json; \
		sep=; \
		for p in `grep -o "Make part .*" <$< | cut -d " " -f 3`; \
		do \
			echo "Making part $$p"; \
			offset=`grep -o "Make part $$p .*" <$< | cut -d " " -f 4`; \
			source=`grep -o "Make part $$p .*" <$< | cut -d " " -f 5 | tr -d " \r"`; \
			sed "s/\/*\(.*\)Make part $$p .*$$/\1/g" <target/.parts_$*.scad >target/.part_$*.scad; \
			$(OPENSCAD) -o target/$*_$$p.3mf target/.part_$*.scad || exit 1; \
			python3 -I ../viewer/glb.py target/$*_$$p.3mf target/$*_$$p.glb.gz || exit 1; \
			printf '%s\n    {"name": "%s", "file": "%s", "explode": [%s]%s}' \
				"$$sep" "$$p" "$*_$$p.glb.gz" "$$offset" \
				"$${source:+, \"source\": \"$$source\"}" >>target/.parts_$*.json; \
			sep=,; \
		done; \
		printf '\n  ]\n}\n' >>target/.parts_$*.json; \
		mv target/.parts_$*.json target/$*_parts.json; \
	fi
	@touch $@

clean:
	rm -rf target

.PHONY: build models views parts clean
