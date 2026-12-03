# Project memory

## Product intent & audience

- E-commerce app (Next.js) with a shopping cart; products in cart can be individually selected/deselected before purchase; totals reflect only selected items.
- Users shop on mobile as well as desktop — touch-friendly controls matter.

## Brand personality & voice

- Tech-forward, modern, bright, friendly — "công nghệ" but easy on the eyes, not harsh.
- Vietnamese-language UI (e.g. "Chọn tất cả", cart copy).

## Visual design & UX direction

- Palette: bright tech cyan/teal accents (previously crimson red — deliberately replaced in favor of readability + tech feel).
- Signature tech elements retained: interactive background grid, glow effects, technical mono/display typography.
- Soft rounded corners (10–16px) replacing sharp edges.
- Cart UX patterns: large square checkboxes with clear selected/deselected states; selected cards get a glowing border, deselected cards dim; "Chọn tất cả" row shows live selected count; summary bar highlights total of selected items only.

## Decisions, constraints & rationale

- Restyling does not break tests: tests do not bind to UI class names (verified); 51 UI tests pass after restyle.
- Cart per-item selection already existed; this turn's work was visual emphasis, not new functionality.
- Build's page-data-collection step gets killed for memory in this environment — known environment limitation, not a code error; rely on TypeScript check + unit tests for verification.

## Open questions & assumptions

- No authoritative `.bolt/prompt`; instructions come only from turn-by-turn requests.
- Assumed full-site recolor (not just cart) was desired when user asked for a fresher look — confirm if scope should be narrower.
- Mobile checkout flow beyond cart selection not yet examined.