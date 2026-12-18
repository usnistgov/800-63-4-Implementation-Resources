# You can set these variables from the command line, and also
# from the environment for the first two.
SPHINXOPTS    ?=
SPHINXBUILD   ?= sphinx-build
SOURCEDIR     = source
BUILDDIR      = public

# Put it first so that "make" without argument is like "make help".
help:
	@$(SPHINXBUILD) -M help "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)

.PHONY: help Makefile clean html dirm-tool

# Rebuild the DIRM Tool from its repo and copy its builds (the <dirm-tool>
# embed and the single-file page) into source/_extra/dirm/tool/. Override with
#   make dirm-tool DIRM_REF=v1.0.0 DIRM_REPO=/path/to/DIRM-Tool-Development-Space
# DIRM_REF=working-tree builds uncommitted DIRM changes for a local preview.
DIRM_REF ?= origin/dev
dirm-tool:
	DIRM_REPO="$(DIRM_REPO)" scripts/update-dirm-tool.sh "$(DIRM_REF)"

# Clean target to remove the build directory
clean:
	rm -rf "$(BUILDDIR)"

# HTML target to build the documentation
html:
	@$(SPHINXBUILD) -b html "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS)
	touch $(BUILDDIR)/.no-jekyll

livehtml:
	sphinx-autobuild "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)

# Catch-all target: route all unknown targets to Sphinx using the new
# "make mode" option.  $(O) is meant as a shortcut for $(SPHINXOPTS).
%: Makefile
	@$(SPHINXBUILD) -M $@ "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)
	touch $(BUILDDIR)/.no-jekyll