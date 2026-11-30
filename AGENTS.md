# AGENTS.md – FixIT development guidelines

## Project intent

Build FixIT as a native iPhone app in Swift and SwiftUI. The core product is an offline-first troubleshooting knowledge base. Optional AI analysis is explicitly secondary and must never be required for core functionality.

Read `README.md` and `docs/PROJECT.md` before making architectural changes.

## Priorities

1. Keep the app buildable and runnable.
2. Implement the smallest complete vertical slice before adding optional features.
3. Prioritize local search, result details, and persistent history.
4. Keep the interface polished, accessible, and consistent with the dark technical design.
5. Avoid unnecessary dependencies, backend services, accounts, and network requirements.

## Architecture

- Use SwiftUI for presentation.
- Use SwiftData for local persistence where appropriate.
- Separate views, models, and services.
- Keep search and matching logic out of SwiftUI view bodies.
- Use small, focused types and clear names.
- Prefer native Apple frameworks over third-party packages.
- Keep optional AI integration behind a separate service protocol or implementation.

## Safety and privacy

- Never commit API keys, tokens, credentials, or personal data.
- Do not add a secret or API key directly to the iOS app bundle.
- Do not execute commands on external systems. FixIT only displays diagnostic suggestions for the user to review.
- Do not send entered logs or error messages to an external service unless the user explicitly initiates an optional AI feature and the app clearly communicates that data is being sent.
- Keep core data on-device.

## Swift and SwiftUI conventions

- Follow current Swift and SwiftUI conventions supported by the project's deployment target.
- Use descriptive type and property names.
- Keep views small and compose reusable UI components.
- Handle empty input, no results, and persistence failures gracefully.
- Avoid force unwraps and unsafe assumptions.
- Use accessibility labels where controls are not self-explanatory.
- Do not invent APIs. Verify framework availability against the project's deployment target.

## UI direction

- Modern Dark Mode.
- Technical, minimal, professional visual language.
- Strong contrast and readable typography.
- Blue accent color; green for successful matches; orange for warnings.
- Use monospaced typography for log excerpts and commands.
- Prefer native navigation and interaction patterns.

## Working process

- Inspect the existing project before editing.
- Make focused changes and explain which files changed.
- Build or run relevant tests after meaningful changes whenever Xcode tools are available.
- Fix compile errors introduced by the change before moving on.
- Do not silently change the product scope or data model; explain significant trade-offs.
- Keep the required prototype scope ahead of optional features.
- Do not claim a build or test passed unless it was actually run and succeeded.

## Git hygiene

- Do not commit generated build products, DerivedData, secrets, or local machine-specific settings.
- Use clear, focused commit messages.
- Preserve unrelated user changes.
