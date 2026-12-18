"""
Sphinx Read the Docs theme.

From https://github.com/ryan-roemer/sphinx-bootstrap-theme.
"""

import os
from os import path
from sys import version_info as python_version

from docutils import nodes
from sphinx import addnodes
from sphinx import version_info as sphinx_version
from sphinx.util.logging import getLogger
from sphinx.writers.html5 import HTML5Translator

from nccoe_rtd_theme.directives.kaltura import kalturaVideoDirective

__version__ = '1.0.3'
__version_full__ = __version__

logger = getLogger(__name__)


def get_html_theme_path():
    """Return list of HTML theme paths."""
    logger.warning(
        _('Calling get_html_theme_path is deprecated. If you are calling it to define html_theme_path, you are safe to remove that code.')
    )

    cur_dir = path.abspath(path.dirname(path.dirname(__file__)))
    return cur_dir


def config_initiated(app, config):
    theme_options = config.html_theme_options or {}
    if theme_options.get('canonical_url'):
        logger.warning(
            _('The canonical_url option is deprecated, use the html_baseurl option from Sphinx instead.')
        )

    if theme_options.get("analytics_id"):
        logger.warning(
            _('The analytics_id option is deprecated, use the sphinxcontrib-googleanalytics extension instead.')
        )

    if theme_options.get("analytics_anonymize_ip"):
        logger.warning(
            _('The analytics_anonymize_ip option is deprecated, use the sphinxcontrib-googleanalytics extension instead.')
        )

    if "extra_css_files" in config.html_context:
        logger.warning(
            _('The extra_css_file option is deprecated, use the html_css_files option from Sphinx instead.')
        )


KALTURA_PLAYER_JS = "https://cdnapisec.kaltura.com/p/684682/embedPlaykitJs/uiconf_id/55674542"


def add_kaltura_player(app, pagename, templatename, context, doctree):
    """Add the Kaltura player scripts to pages with a kaltura-video directive.

    Calling add_js_file from html-page-context adds the file to that page only.
    """
    if doctree is None:
        return
    if any('kaltura-video-player' in node.astext() for node in doctree.findall(nodes.raw)):
        app.add_js_file(KALTURA_PLAYER_JS)
        app.add_js_file("js/kaltura.js")


def extend_html_context(app, pagename, templatename, context, doctree):
     # Add ``sphinx_version_info`` tuple for use in Jinja templates
     context['sphinx_version_info'] = sphinx_version


class NCCOEHTML5Translator(HTML5Translator):
    """HTML translator with accessible toctree support."""

    def visit_title(self, node):
        if (
            isinstance(node.parent, addnodes.compact_paragraph) and
            node.parent.get("toctree")
        ):
            self.body.append(
                self.starttag(
                    node,
                    "p",
                    "",
                    CLASS="caption",
                    ROLE="heading",
                    **{"aria-level": "2"},
                )
            )
            self.body.append('<span class="caption-text">')
            self.context.append("</span></p>\n")
        else:
            super().visit_title(node)


# See http://www.sphinx-doc.org/en/stable/theming.html#distribute-your-theme-as-a-python-package
def setup(app):
    if python_version[0] < 3:
        logger.error("Python 2 is not supported with nccoe_rtd_theme, update to Python 3.")

    app.require_sphinx('6.0')
    if app.config.html4_writer:
        logger.error("'html4_writer' is not supported with nccoe_rtd_theme.")

    # Since Sphinx 6, jquery isn't bundled anymore and we need to ensure that
    # the sphinxcontrib-jquery extension is enabled.
    # See: https://dev.readthedocs.io/en/latest/design/sphinx-jquery.html
    if sphinx_version >= (6, 0, 0):
        # Documentation of Sphinx guarantees that an extension is added and
        # enabled at most once.
        # See: https://www.sphinx-doc.org/en/master/extdev/appapi.html#sphinx.application.Sphinx.setup_extension
        app.setup_extension("sphinxcontrib.jquery")
        # However, we need to call the extension's callback since setup_extension doesn't do it
        # See: https://github.com/sphinx-contrib/jquery/issues/23
        from sphinxcontrib.jquery import add_js_files as jquery_add_js_files
        jquery_add_js_files(app, app.config)

    # Register the theme that can be referenced without adding a theme path
    app.add_html_theme('nccoe_rtd_theme', path.abspath(path.dirname(__file__)))

    app.set_translator('html', NCCOEHTML5Translator, override=True)

    app.add_directive('kaltura-video', kalturaVideoDirective)

    # Site change: upstream adds the Kaltura player to every page (and
    # references a js/kaltura.js it does not ship). Load the player and
    # static/js/kaltura.js only on pages that embed a video instead.
    app.connect("html-page-context", add_kaltura_player)

    app.connect('config-inited', config_initiated)

    # sphinx emits the permalink icon for headers, so choose one more in keeping with our theme
    app.config.html_permalinks_icon = "\uf0c1"

    # Extend the default context when rendering the templates.
    app.connect("html-page-context", extend_html_context)

    return {'parallel_read_safe': True, 'parallel_write_safe': True}
