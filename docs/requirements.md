# FitTrack requirements and evidence plan

Authority: this.docx, all seven rendered pages reviewed on 12 December 2026. Scope: individual Flutter front-end prototype; 35%; ULO2 and ULO4. Due date in brief: 13 December 2026 11:59 pm (institution timezone unspecified).

The brief requires a minimum of four screens; the user's six-screen plan will be implemented. No working authentication, database or backend is required. Figma is not mandatory. No additional AI limits appear in this brief beyond policy compliance and full disclosure; the student must review and own the work and declaration.

| ID | Requirement and highest descriptor | Planned implementation | Verification / evidence | Status |
|---|---|---|---|---|
| R01 | Polished, coherent visual hierarchy, type, spacing and colour | Shared theme; reusable cards, titles and controls; six connected screens | Screenshots, design specifications and source | NOT COMPLETE |
| R02 | Intuitive navigation across screens | Welcome to dashboard; three primary destinations; Navigator detail/form routes | Navigation widget test and mobile demonstration | NOT COMPLETE |
| R03 | Realistic interaction and feedback | Category chips; detail cards; validated form; in-memory updates; preferences; empty/error/success states | Interaction tests and screenshots | NOT COMPLETE |
| R04 | Responsive screen sizes | LayoutBuilder, MediaQuery, Flexible, Expanded; scroll; phone/tablet and orientation support | 320, 390, 430, 768 widths; landscape; enlarged text | NOT COMPLETE |
| R05 | Material and HIG conventions | Material 3; adaptive switches/dialogs and iOS route transitions; safe areas | Platform-specific test configurations; actual iOS where feasible | NOT COMPLETE |
| R06 | WCAG awareness | Contrast pairs >=4.5:1; semantic labels; logical focus; 48px controls | Flutter accessibility guideline tests; screen reader manual check if available | NOT COMPLETE |
| R07 | Privacy and ethical domain risks | Fictional data label; minimal form; no sensors/health collection; clear reset and no upload; gentle non-medical copy | Source and privacy screen; report | NOT COMPLETE |
| R08 | Modular readable Flutter/Dart; compiles and runs on emulator/device | Models, state, theme, widgets, screens | Format, analyze, widget/integration tests; APK build and Android run | NOT COMPLETE |
| R09 | Data and API Readiness | Models and documented future authenticated REST payload/storage/consent plan | Report note; no present backend claims | NOT COMPLETE |
| R10 | GitHub link and ZIP | Verified target owner/access/identity; genuine milestone commits | Repository and archive inspection | UNVERIFIED |
| R11 | PDF <=5 body pages, plus supplied cover and appendices | Supplied cover and declaration table; rationale; APA 7; actual evidence | Render all pages, verify cover, page count and citations | NOT COMPLETE |
| R12 | Recorded video <=3 minutes showing actual running app | Timed script plus device capture of navigation/validation/logging/responsiveness | Duration and frame inspection; student narration if needed | NOT COMPLETE |
| R13 | Presentation slides mentioned in due-date table | Six-slide concise presentation | Render and inspect every slide | NOT COMPLETE |
| R14 | AI/tool disclosure and missing student fields | Honest Codex/ChatGPT contribution description; blank signature and placeholders | Final student review | NOT COMPLETE |

## Initial environment
macOS 26.5.1, arm64, 65 GiB available; Git 2.50.1; Java 17 available. Full Xcode, Android SDK, Flutter and gh not initially on PATH. Browser target profile displays owner controls and no public repositories; CLI identity and remote permission remain unverified. Figma tab exists but editing was unavailable. Later connector attempt was denied access to the supplied file. Prefer editable local SVG/HTML design fallback if editing remains unavailable.
