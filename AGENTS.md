# Repository Guidelines

## Project Structure & Module Organization
- Entry point: `ShopAssist/ShopAssistApp.swift` launches `HomePageView`.
- Domain models live in `ShopAssist/Domain`, view models in `ShopAssist/ViewModels`, and SwiftUI screens/shared components in `ShopAssist/Views/Screens` and `ShopAssist/Views/Shared`.
- Styling helpers sit in `ShopAssist/Style` (button styles, gradients, card shapes). Protocols for shared behaviors are in `ShopAssist/Protocols`.
- Localization is centralized in `ShopAssist/Localization` (`AppStrings.swift` + `Localizable.xcstrings`). Colors and icons belong in `ShopAssist/Assets.xcassets`.
- App-bundled JSON such as `ShopAssist/car_questions.json` is loaded with `JSONLoader.load(_:)`; keep new data files in the same folder for predictable bundling.

## Build, Test, and Development Commands
- Open in Xcode: `open ShopAssist.xcodeproj` (or `xed ShopAssist` from the repo root).
- CLI build parity: `xcodebuild -scheme ShopAssist -destination "platform=iOS Simulator,name=iPhone 15" clean build`.
- Tests (once added): `xcodebuild test -scheme ShopAssist -destination "platform=iOS Simulator,name=iPhone 15"`.
- SwiftUI previews are available in view files under `ShopAssist/Views`; keep them compiling for fast UI checks.

## Coding Style & Naming Conventions
- SwiftUI-first, 4-space indentation, trailing commas only when they improve diffs. Prefer `struct` for models and `final class` for observable view models.
- Type names use PascalCase; functions/properties use lowerCamelCase. Suffix views with `View` and view models with `ViewModel`.
- Keep view state private (`@StateObject`, `@ObservedObject`) and expose only what the view needs. Use `// MARK:` to group related helpers.
- Reuse the palette from `Assets.xcassets` (`accentColor`, `mainTeal`, `mainGreen`, `mainYellow`) and shared styles in `Style/` to keep UI consistent.

## Testing Guidelines
- Add an XCTest target (e.g., `ShopAssistTests`) for new logic. Name tests `test<When>_<Expect>()`.
- Prioritize view-model coverage: selection toggling in `QuestionCardViewModel`, navigation and answer persistence in `QuestionsPageViewModel`, and JSON decoding in `JSONLoader`.
- Keep tests deterministic by using small inline JSON fixtures that mirror `car_questions.json`. Run the `xcodebuild test` command above before opening a PR.

## Commit & Pull Request Guidelines
- Use concise, imperative commit messages; Conventional Commit prefixes (`feat:`, `fix:`, `chore:`) keep history scannable.
- For PRs, include: purpose and scope, linked issue (if any), test/preview results, and before/after screenshots for UI changes.
- Touching localization or data? Call it out explicitly and mention any new keys/files (`AppStrings`, `.xcstrings`, JSON) so reviewers can verify bundle impacts.
