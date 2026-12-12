# FitTrack design specification

Direction: a calm, editorial fitness journal for adults tracking everyday activity; no weight-loss pressure or medical claims. Screen order: Welcome -> Today dashboard -> Workouts -> Workout details -> Log activity -> Today. Profile is a persistent primary destination.

Research: official Flutter adaptive/responsive and accessibility guidance, Material 3 navigation principles, Apple HIG, WCAG 2.2 and Figma prototyping documentation. The UI/UX skill's initial fitness recommendation matched athletic typography but returned a marketing showcase pattern; that pattern is not used for this mobile dashboard. Its energetic accent direction is adapted to a quieter, higher-contrast palette.

## Tokens
- Canvas: #F5F4EF, white cards #FFFFFF.
- Ink: #192B24. Secondary text: #526359.
- Primary forest: #245C43; on-primary white.
- Pale green: #E3EEDB; on-container ink.
- Decorative lime: #D8F36A with dark ink; never white text.
- Error: #B3261E on white; errors always include words.
- 4/8 spacing scale; phone gutters 24 (16 on narrow views), tablet 32; max content width 1040.
- Default platform sans-serif; 32/28 section headlines, 22 card headings, 16 body, 14 supporting labels. Text scales with OS settings.
- Cards: radius 24, border #D5DED7, no heavy shadows. Primary buttons: at least 52 high, full width on forms. Native Material icons.

## Navigation and states
Three destinations: Today, Workouts, Profile. A rail replaces bottom navigation at width >=720 when text scaling <=1.5; otherwise use bottom navigation. Details and logging use Navigator pushes with visible Back controls. iOS uses Cupertino route transitions, adaptive switch and confirmation dialog. Preserve state between primary destinations.

Buttons use native focus/pressed feedback. Category chips expose selection. Form errors remain below fields and retain entered values. Saving returns to the previous screen with a confirmation. Empty activity history includes a direct logging action. Reset requires confirmation and restores fictional sample state.

## Accessibility and privacy
Use 48x48 minimum targets, descriptive semantics for progress, text values alongside charts, scrollable layouts and no fixed text heights. Use Wrap instead of cramped rows for filters. Respect reduced motion through native controls and no decorative continuous animation. No camera, location, contacts or health permissions. Profile is explicitly fictional. No tracking SDK, network request, account or persistent store.

## Design artifacts
wireframes.svg is the editable low-fidelity planning board. high-fidelity.svg will describe the final visual direction; prototype.html will connect the six designs for inspection. They are design evidence, not screenshots of software execution. Figma editing was not available through the initial canvas; no Figma completion is claimed.
