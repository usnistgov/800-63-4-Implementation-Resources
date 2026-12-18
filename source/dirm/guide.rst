:tocdepth: 1

User Guide
==========

A plain-language guide to completing your assessment and generating a Digital
Identity Acceptance Statement (DIAS).

Contents
--------

- What this tool does
- Before you start
- Workflow at a glance
- Step-by-step instructions
- Saving and reusing your work
- Quick tips for success
- Special note for federated systems
- Appendix A: Key terms

Notice
-------------------

This is a beta version (V1.0) of a Digital Identity Risk Management (DIRM) tool, produced by
the National Institute of Standards and Technology (NIST). In the spirit of continuous improvement,
NIST is open to feedback for how to improve the tool to meet organizational needs. The tool uses
built-in logic to suggest assurance levels appropriate to your system based on impact categories
and potential harms. It does NOT supersede the normative requirements in NIST SP 800-63-4, Digital
Identity Guidelines, but provides an interactive way to apply those requirements as you undertake
your DIRM process. Organizations make the final decisions on assurance levels, compensating or
supplemental controls, and how to appropriately mitigate digital identity risk. Using the DIRM tool
does not imply that NIST is prescribing or requiring a given assurance level, baseline, or other
requirements. The DIRM tool is simply there to facilitate organizational decision-making and risk management.

What this tool does
-------------------

The DIRM Tool walks you through the digital identity risk management process
in `NIST SP 800-63-4 <https://pages.nist.gov/800-63-4/sp800-63.html>`__ to
help you decide how strongly you need to verify identities, authenticate
users, and handle federated logins for an online service. When you finish, it
produces a DIAS that records your decisions, baseline assurance levels, and
any tailoring.

Everything stays in your browser. The tool does not upload your assessment to
a backend service.

Before you start
----------------

Your DIRM is an exercise in enterprise risk management. It will benefit from a
variety of stakeholder perspectives and should ideally be completed by a
multi-disciplinary team. Use the optional **Prepared by** field to capture one
or more names, titles, or roles that contributed to the assessment.

Before you begin, it helps to gather:

- the service name and business owner
- the service mission and business objectives
- partner dependencies and any external service providers
- legal or regulatory requirements that shape the service
- existing privacy, cyber threat, or customer-experience risk assessments, or
  any previous DIAS materials
- the main user populations for the service
- a sense of what data users can access and what actions they can take
- any identity proofing, authentication, or federation constraints already
  known

Workflow at a glance
--------------------

The tool has three main stages. Stage 2 repeats for each user group you
create.

The DIRM Tool is browser-based. Your edits are saved in that browser's local
storage on the current device, as reflected by the save status shown in the
upper right of the tool. You can go back and edit your responses later if you
reopen the tool in the same browser.

.. list-table::
   :header-rows: 1
   :widths: 28 72

   * - Stage
     - What you do
   * - Define the online service
     - Describe the online service, its purpose, business context,
       dependencies, and current identity environment.
   * - Assess each user group
     - For each user group, complete the profile, identify impacted entities,
       assess potential impacts, and review or tailor the calculated
       assurance levels.
   * - Generate the DIAS
     - Review the assembled assessment and download or print the final DIAS.

Step-by-step instructions
-------------------------
From the welcome screen, we recommend popping the tool out, using the top right icon, for a full-page experience.

.. _define-the-online-service:

Define the online service
^^^^^^^^^^^^^^^^^^^^^^^^^
Click `Get started →`, then complete the **Define the online service** page.

Required fields include:

- Online service name
- Business owner / unit
- Mission & business objectives

Optional but recommended fields include:

- Prepared by
- Partner dependencies
- Legal & regulatory requirements
- Functionality & data processed
- Preexisting identity tech / assessments
- Identity evidence availability

The optional **Prepared by** field is flexible by design. You can enter a
name, a role, multiple names, an office name, or leave it blank. If you enter
a value, the DIAS will include a **Prepared By** line near the generation
timestamp.

.. figure:: images/dirm-guide-page3-image1.png
   :alt: Define the online service page in the DIRM Tool
   :class: no-scaled-link
   :width: 900px
   :align: center

   Define the online service page.

When this page is complete, click **Next: User groups →**.

.. _assess-each-user-group:

Assess each user group
^^^^^^^^^^^^^^^^^^^^^^

The **User groups** page starts with one default group. Create a separate user
group for each distinct population that should be assessed independently.
Common examples include public applicants, beneficiaries, partner staff,
internal administrators, or call-center staff.

Use the row controls to:

- **Open →** a group for assessment
- duplicate a group
- reorder groups
- delete a group

Keep user groups separate when they have meaningfully different access,
actions, risks, or real-world constraints. Different groups may require
different assurance levels because their risk profiles can differ.

.. figure:: images/dirm-guide-page4-image1.png
   :alt: User groups page in the DIRM Tool
   :class: no-scaled-link
   :width: 900px
   :align: center

   User groups page.

For each user group
~~~~~~~~~~~~~~~~~~~

When you open a group, the tool walks you through four substeps:

- User group profile
- Impacted entities
- Assess potential impacts
- Tailor assurance levels

User group profile
++++++++++++++++++

On **User group profile**, describe who is in the group.

Required fields:

- User group name
- Group description

Optional but helpful fields:

- Available data
- Authorized actions
- Identity proofing
- Authentication
- Federation

Use the constraints fields to describe real-world conditions such as shared
devices, low digital literacy, lack of government ID, lack of smartphones, or
trust-framework limitations. These do not block the assessment. They become
useful inputs when you review or tailor the calculated assurance levels later.

Impacted entities
+++++++++++++++++

An impacted entity is not the same as a user group. A user group is the
population you are assessing. An impacted entity is a person, organization, or
population that could be harmed if access were misused.

One user group can affect several impacted entities.

Each group starts with two required impacted entities. The operating
organization is prefilled from your service owner and objectives, and the end
users of the service may also be prefilled based on entries elsewhere in the
assessment:

- the operating organization
- the end users of the service

Add others as needed, such as partner offices, service providers, downstream
agencies, contractors, or the public. These entities become the rows in the
impact matrix.

Assess potential impacts
++++++++++++++++++++++++

On **Assess potential impacts**, start by answering the applicability
questions using the tool’s wording:

#. Does this user group require or need to be offered an account or persistent
   access? *(Determines whether IAL/AAL are needed)*
#. Does this user group require validated personal information to execute
   transactions? *(Determines whether IAL applies)*
#. Will this user group be offered access to personal or protected
   information? *(Requires at least AAL2 per EO 13681)*
#. Will this user group authenticate using identity federation or Single
   Sign-On (SSO)? *(Determines whether FAL applies)*

If federation applies and the group’s assessed impact is high, the tool will
also show the additional compromised-IdP assessment needed to determine
whether **FAL2** or **FAL3** is appropriate.

Then complete the impact matrix. For each impacted entity, score the five NIST
impact categories:

.. list-table::
   :header-rows: 1
   :widths: 44 56

   * - Impact category
     - Ask yourself…
   * - Degradation of mission delivery
     - Could the service fail or become less effective?
   * - Damage to trust, standing, or reputation
     - Would trust or standing be damaged?
   * - Unauthorized access to information
     - Could personal information, intellectual property, or sensitive
       records be exposed?
   * - Financial loss or liability
     - Could there be fraud, lost assets, or liability?
   * - Loss of life or danger to human safety, health, or environment
     - Could people be physically harmed or exposed to dangerous conditions?

Important details for this step:

- Every impact cell starts blank until you make a selection.
- For each cell, choose **Low**, **Moderate**, **High**, or **N/A**.
- Add a short narrative explaining the score.
- The tool uses the highest scored cell across the matrix — the
  **high-water mark** — to calculate the baseline **IAL**, **AAL**, and
  **FAL**.

You cannot manually change the high-water mark in the DIAS. If you need a
different assurance level, use **Tailor IAL…**, **Tailor AAL…**, or
**Tailor FAL…**; the DIAS will show both the initial baseline and any tailored
level.

If all scored cells remain **Low**, the tool warns you before you continue so
you can confirm that result reflects the true risk.

.. figure:: images/dirm-guide-page8-image1.png
   :alt: Assess potential impacts page in the DIRM Tool
   :class: no-scaled-link
   :width: 900px
   :align: center

   Assess potential impacts page.

Tailor assurance levels
+++++++++++++++++++++++

After the impact matrix is complete, the tool calculates a baseline for each
applicable assurance level. Sometimes organizations may wish to modify, or tailor, the baseline as
written to meet the unique needs of their system or organizational context. Tailoring provides a process
to modify an initially assessed assurance level, implement compensating or supplemental controls, or
modify selected controls, for example based on external discussion related to privacy, usability, and resilience.

On **Tailor assurance levels**, first review the calculated baselines.

If the baseline fits the group as-is, no further action is required for that
volume.

If you need to adjust it, click **Tailor IAL…**, **Tailor AAL…**, or
**Tailor FAL…** to open the detailed tailoring view. There you can:

- change the assurance level up or down
- review each NIST requirement one by one
- mark requirements as **Implement**, **Modify**, **Not Implemented**, or
  leave them **Undecided**
- document compensating controls, supplemental controls, and residual risk
- explain why a tailored level differs from the assessed baseline

If you enable tailoring for an assurance level, any requirement left
**Undecided** is treated as an error and will block DIAS generation until it
is resolved.

Use **Mark all SHALL as Implement** when it helps you accept the baseline’s
mandatory requirements quickly, then adjust specific items as needed.

.. _generate-the-dias:

Generate the DIAS
^^^^^^^^^^^^^^^^^

Return to **User groups** and complete each group you want included. The page
shows a status indicator for each group so you can see whether it is complete,
incomplete, or not started.

When the groups are ready, go to **Digital Identity Acceptance Statement
(DIAS)**.

Before downloading the DIAS:

- fix any critical errors listed at the top of the page
- review any warnings that may need follow-up
- confirm the service context, group narratives, and tailoring explanations
  read clearly
- confirm the **Prepared By** entry appears if you intended to include it

Use either of these actions:

- **⬇ Download PDF**
- **🖨 Print / Save as PDF**

Saving and reusing your work
----------------------------

The tool stores your draft locally in the browser you are using.

.. list-table::
   :header-rows: 1
   :widths: 24 76

   * - Action
     - How
   * - Auto-save
     - Progress saves automatically in the same browser on the current device
       using local browser storage.
   * - Back up / share
     - Use **Export JSON** in the top banner to save a portable copy.
   * - Resume later
     - If you reopen the tool in the same browser on the same device, the
       latest saved version should already be loaded. Use **Import…** to load
       a previously exported JSON file, open another saved version, or
       continue work in a different browser or on a different device.
   * - Start over
     - Use **Reset** to erase local data. Export first if you might need it.

Important note: browser-based auto-save is convenient, but it is not a
substitute for saving a portable copy. If you switch browsers or devices,
clear local browser data, or need to share the work with someone else, export
the assessment as JSON.

Quick tips for success
----------------------

- Split user groups thoughtfully. Use one group per population with genuinely
  different access, actions, or risk.
- Write narratives. A short explanation beside each key decision makes the
  DIAS easier to review and defend.
- Review tailoring carefully. Tailoring is where constraints, implementation
  realities, compensating controls, and residual risk should be documented
  clearly.
- Use the built-in glossary. Underlined terms in the tool show helpful
  definitions.
- Export JSON regularly. It is the easiest way to back up work, share it, or
  build on a CSP’s prior assessment.

Special note for federated systems
----------------------------------

For federated systems, a Credential Service Provider (CSP) conducts DIRM
activities for its own system, but the Relying Party (RP) must also conduct
DIRM and prepare a DIAS for any system that leverages that CSP.

This means the RP assessment should coordinate with the CSP assessment and
reflect any agreed trust-agreement items, including tailoring decisions that
affect the RP’s use of the federated identity service.

One practical way to do this in the NIST DIRM Tool is to ask the CSP for an
exported assessment JSON file. The RP can then import that JSON, review it,
and modify it as needed for the RP’s own service context, impacted entities,
user populations, and residual risks.

Key terms
---------------------

.. list-table::
   :header-rows: 1
   :widths: 34 66

   * - Term
     - What it means
   * - IAL — Identity Assurance Level
     - How confident you need to be that a user is who they claim to be
       during identity proofing.
   * - AAL — Authentication Assurance Level
     - How strong the login or authentication needs to be.
   * - FAL — Federation Assurance Level
     - How strong the protections need to be when federation or single
       sign-on is used.
   * - User group
     - A population of users with shared needs or characteristics that should
       be assessed together.
   * - Impacted entities
     - The individuals, organizations, communities, or populations that could
       be harmed if the identity system is compromised.
   * - DIAS — Digital Identity Acceptance Statement
     - The report the tool generates to document the assessment, baselines,
       tailoring, and residual risk narratives.
   * - High-water mark
     - The highest scored impact in the matrix; the tool uses it to derive the
       baseline assurance levels.
   * - Supplemental controls
     - Additional protections you add beyond the baseline requirements.
   * - Compensating controls
     - Alternative safeguards used when a baseline requirement is implemented
       differently.
   * - Residual risk
     - The risk that remains after safeguards and tailoring decisions have
       been applied.

**This guide covers the DIRM Tool implementation of NIST SP 800-63-4. The tool and this
guide help document a digital identity risk-management process, but the authoritative
requirements remain the official NIST SP 800-63-4 publications and your organization’s policies.**
