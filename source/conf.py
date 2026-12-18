# Configuration file for the Sphinx documentation builder.
#
# For the full list of built-in configuration values, see the documentation:
# https://www.sphinx-doc.org/en/master/usage/configuration.html

# -- Project information -----------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#project-information
import os
import sys

sys.path.append(os.path.abspath("_themes"))

# Edited by Clayton J Barnette 03/24/2026 while moving code from Local to GitLab Pages
project = 'Digital Identity Guidelines Implementation Resources'
author = 'NIST Digital Identity Group'
email = u'nccoe@nist.gov'
googleanalytics_id = 'G-RJSMY46M5C'

# -- General configuration ---------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#general-configuration

extensions = [
    'sphinxcontrib.rsvgconverter',
    'sphinx.ext.intersphinx',
    'sphinx.ext.autodoc',
    'sphinx.ext.autosummary',
    'sphinx_design',
    'sphinx.ext.mathjax',
    'sphinx.ext.viewcode',
    'nccoe_rtd_theme',
    "sphinxcontrib.mermaid",
    "sphinx_datatables",
    "sphinxcontrib.googleanalytics",
    "sphinx_collapse",
    'faq_directive'
]

templates_path = ['_templates']
source_suffix = '.rst'
gettext_compact = False
exclude_patterns = ['build', 'Thumbs.db', '.DS_Store', '.git']

master_doc = 'index'
suppress_warnings = ['image.nonlocal_uri']
pygments_style = 'default'



# html_logo = "_static/img/nccoe-logo.svg"
html_logo = ""
html_show_sourcelink = False
html_favicon = "_static/img/favicon.ico"

html_theme = "nccoe_rtd_theme"
html_theme_path = [os.path.abspath("_themes")]
html_static_path = ['_static']
# Copied verbatim into the build root: _extra/dirm/tool/index.html is the
# single-file DIRM Tool, served at dirm/tool/ (see scripts/update-dirm-tool.sh).
html_extra_path = ['_extra']
html_theme_options = {
    'logo_only': False,
    'prev_next_buttons_location': 'bottom',
    'style_external_links': True,
    'vcs_pageview_mode': '',
    'style_nav_header_background': 'white',
    'flyout_display': 'hidden',
    'version_selector': False,
    'language_selector': False,
    # Toc options
    'collapse_navigation': True,
    'sticky_navigation': True,
    'navigation_depth': 4,
    'includehidden': True,
    'titles_only': False,
    'project_page': '/',
}
# Read by the theme's layout.html. The comment-capture panel (pages whose
# source has ".. meta:: :comments: on") emails comments to this address.
html_context = {
    "email": "dig-comments@nist.gov",
}
html_css_files = [
    "custom.css"
]

html_js_files = [
    "main.js"
]

numfig = True
