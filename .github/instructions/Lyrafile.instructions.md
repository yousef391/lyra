---
applyTo: "**/*.dart"
---
# Flutter Project Guidelines & Rules

## General Architecture
- **Pattern:** Use MVVM (Model-View-ViewModel) architecture strictly. 
    - **Views:** Only handle UI and user input.
    - **ViewModels:** Handle business logic and state management.
    - **Models:** Define data structures.
- **Principles:** Follow "Simple SOLID" principles. Ensure every class has a single responsibility and keep dependencies injectable where possible.

## Widget Standards
- **Classes over Functions:** Always define widgets as Classes (`extends StatelessWidget` or `extends StatefulWidget`). **Never** use functions that return a Widget (e.g., `Widget _buildHeader()`).
- **Component Separation:** - Do **not** over-separate simple widgets. 
    - If a widget is simple (e.g., an Icon with some padding or a specific Text style) and not reused elsewhere, keep it within the same file.
    - Only extract widgets into separate files if they are complex or intended for project-wide reuse.

## Styling & Theming
- **Core Theme:** Always use the centralized theme defined in the `core/` folder (e.g., `Theme.of(context).textTheme...`).
- **Modifications:** Do not hardcode colors or text styles in the view. If a specific style is missing, add it to the theme configuration in the `core` folder first, then reference it.
- **Consistency:** Only create new theme properties if absolutely necessary for the design system.

## Coding Style
- Use `const` constructors whenever possible for performance.
- Follow official Flutter linting rules (prefer-final-locals, avoid-print, etc.).
- Use meaningful names for ViewModels (e.g., `HomeViewModel` for `HomeView`).