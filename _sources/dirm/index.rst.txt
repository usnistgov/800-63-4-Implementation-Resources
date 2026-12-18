Digital Identity Risk Management Tool
=====================================

.. The landing page for the DIRM Tool: what it is, how it works, and where
   to go next. The tool itself is on app.rst; the step-by-step
   instructions are on guide.rst.

.. container:: sphx-hero

   .. rst-class:: badge

   Interactive tool · NIST SP 800-63-4 §3

   .. rst-class:: lede dirm-lede

   This is a beta version (V1.0) of an interactive Digital Identity Risk Management (DIRM) tool
   to help you assess your system, select assurance levels, produce a Digital Identity Acceptance Statement (DIAS).
   We welcome your feedback. This tool does not supersede the normative requirements in NIST SP 800-63-4,
   Digital Identity Guidelines, but provides an interactive way to apply those requirements as you undertake
   your DIRM process. Using the DIRM tool does not imply that NIST is prescribing or requiring a given assurance
   level, baseline, or other requirements. The DIRM tool is simply there to facilitate organizational
   decision-making and risk management.

   .. raw:: html

      <ul class="ctas">
        <li><a href="app.html">Open the tool →</a></li>
        <li><a href="guide.html">Read the user guide</a></li>
        <li><a href="tool/index.html" download="DIRM-Tool.html">Download for offline use</a></li>
      </ul>

.. Sidebar entries under this page. "Overview" is this page itself; the
   headings below are rubrics so they don't add their own sidebar entries.

.. toctree::
   :hidden:

   Overview <self>
   app
   guide

.. rubric:: Overview
   :heading-level: 2
   :name: overview

.. grid:: 1 1 3 3
   :class-container: what-grid
   :gutter: 2

   .. grid-item-card::
      :class-card: what-card
      :link: guide.html#define-the-online-service

      .. rst-class:: icon

      1

      Define the service
      ^^^^^^^^^^^^^^^^^^
      Describe the online service: its mission, owner, partners, and legal
      and regulatory context.

   .. grid-item-card::
      :class-card: what-card
      :link: guide.html#assess-each-user-group

      .. rst-class:: icon

      2

      Assess each user group
      ^^^^^^^^^^^^^^^^^^^^^^
      For each population that uses the service, score the potential
      impacts, then review and tailor the IAL, AAL, and FAL the tool
      calculates.

   .. grid-item-card::
      :class-card: what-card
      :link: guide.html#generate-the-dias

      .. rst-class:: icon

      3

      Generate the DIAS
      ^^^^^^^^^^^^^^^^^
      Resolve anything the tool flags, then download or print the statement
      for your records.

.. rubric:: Tips
   :heading-level: 2
   :name: tips

- **Split user groups thoughtfully.** Use one group per population with
  genuinely different access or risk.
- **Write narratives.** They make your DIAS defensible and easier to review.
- **Review and tailor.** The detailed requirements in the tailoring view help
  inform your technology selection.
- **Save a copy to come back to.** The tool saves as you go, but only in this
  browser. Use **Export JSON** to keep a copy you can reload with **Import…**
  to pick up where you left off, on any computer, or to reuse for the next
  iteration of your assessment.
