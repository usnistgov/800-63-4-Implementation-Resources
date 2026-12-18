DIRM Tool
=========

.. The tool itself (the landing page is index.rst, instructions guide.rst).
   It renders straight into this page as a <dirm-tool> element,
   loaded from dirm/tool/dirm-tool-embed.js (the DIRM Tool's embed build,
   `npm run build:embed`). It draws inside the element's shadow root, so
   the site's CSS and the tool's CSS do not affect each other. The
   single-file build at dirm/tool/index.html is still published for the
   full-screen and download icons in the breadcrumb row
   (_templates/breadcrumbs.html). Styles: "DIRM Tool embed" in
   _static/custom.css.

.. raw:: html

   <div class="dirm-embed">
     <dirm-tool></dirm-tool>
   </div>
   <script type="module" src="tool/dirm-tool-embed.js"></script>
