# Builds every component: "make <goal>" runs "make <goal>" in each component
# directory (the ones with a Makefile, which includes component.mk), all
# under one job server, so "make -j" renders components and the modules,
# views and parts of their files in parallel. "make <component>" builds one.
COMPONENTS=$(patsubst %/Makefile,%,$(wildcard */Makefile))
GOALS=build models views parts projects clean
GOAL=$(or $(filter $(GOALS),$(MAKECMDGOALS)),build)

$(GOALS): $(COMPONENTS)

# The views' colour schemes are installed once, before the components'
# makes (in parallel they would copy them at the same time)
$(COMPONENTS): colorschemes
	@$(MAKE) -C $@ $(GOAL)

colorschemes:
	@$(MAKE) --no-print-directory -C $(firstword $(COMPONENTS)) colorschemes

# The MobiFlight files (board configs and the cockpit's project) from the
# components' *.mobiflight.toml and mobiflight/local.toml, into
# mobiflight/target/, after the check against hand-made configs
mobiflight:
	@python3 mobiflight/test_mobiflight.py
	@python3 mobiflight/mobiflight.py

.PHONY: $(GOALS) $(COMPONENTS) colorschemes mobiflight
