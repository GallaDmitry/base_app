# Copilot Instructions for AI Coding Agents

## Project Overview
- **Type:** Flutter mobile app starter
- **Purpose:** Provides a robust foundation for apps with authentication, profile management, API handling, localization, theming, and environment flavors.
- **Architecture:**
  - Uses [Riverpod](https://pub.dev/packages/riverpod) for state management (see `lib/features/`, `lib/shared_repository/`).
  - Navigation via [go_router](https://pub.dev/packages/go_router) (see `lib/routing/`).
  - API calls and error/loading states handled by `GuardWidget` and `LoadingController`.
  - Flavors for dev/stg/prod with separate configs (see `lib/api/env/`, `android/`, `ios/`).
  - Firebase (Analytics, Crashlytics) and Sentry integrated.

## Riverpod Layer Architecture
The app follows a **layered architecture**. Here's a quick breakdown of the architecture:

#### **🧠 Domain Layer** - *Framework Independent Core*
- **Model Classes**: Immutable data structures representing core business entities (`User`, `Product`, `Order`)
- **Business Logic**: Core rules and behaviors encapsulated within domain models
- **Key Constraint**: Framework-independent, highly testable foundation

#### **🗄️ Data Layer** - *External Communication Gateway*
- **Repositories**: Clean, type-safe APIs for data access, abstracting implementation details
- **Data Sources**: Concrete implementations for APIs, databases, local storage
- **DTOs**: Network-specific structures converted to/from domain models
- **Responsibility**: All data fetching, storage, synchronization with type-safe interfaces

#### **🎨 Presentation Layer** - *User Interface Management*
- **Widgets**: Visual UI components following Flutter best practices
- **Controllers**: _AsyncNotifier_/_Notifier_ subclasses managing UI state and user interactions
- **State Management**: Reactive UI state (loading, data, error) using Riverpod

#### **⚙️ Application Layer** - *Business Workflow Orchestration*
- **Service Classes**: Coordinate complex interactions between controllers and repositories
- **Use Case**: Multi-repository operations and intricate business workflows
- **Implementation**: Optional layer, used when simple repository access isn't sufficient

## Project Conventions
- **State:** Use Riverpod providers for all shared state. Avoid setState for app-wide logic.
- **Routing:** All navigation via go_router. Define routes in `lib/routing/`.
- **Localization:** Add/modify translations in `lib/l10n/`.
- **Themes:** Edit `lib/utils/theme/colors.dart` for color schemes.
- **Persistence:** Use sembast for user preferences.
- **API Endpoints:** Centralized in `_Endpoints_` class (see `lib/api/`).
- **Error Handling:** Use custom error widget (`ErrorWidget.builder`).

## Shared Widgets
Reusable UI components are centralized in `lib/shared_widgets/` to ensure consistency and reduce duplication across the app. Key patterns:

- **GuardWidget**: Handles loading, error, and success states for async UI. Wraps content to automatically show progress or error overlays based on Riverpod state.
- **AppButton**: Customizable button with adaptive styling and sizing.
- **AppTextAs/Am/Al/Bs/Bm/Bl/Hs/Hm/Hl**: Standardized text widgets for consistent typography.
- **PaginationList**: Infinite scroll/paginated list with async data loading and shimmer effect.
- **SearchField**: Search input with callback and optional search button.
- **AsyncErrorWidget**: Standard error display with retry support.
- **AppMenuItem**: List/menu item with label and optional trailing widget.
- **DismissableWidget, MenuWrapper, ScrollHeader, etc.**: Utility widgets for common UI patterns (swipe-to-dismiss, menu overlays, sticky headers, etc).

**Usage:**
- Prefer using these widgets over raw Flutter widgets for common UI elements.
- Compose screens by combining shared widgets and feature-specific widgets.
- When adding new shared widgets, document usage and keep APIs consistent with existing patterns.

## Integration Points
- **Firebase:** Analytics, Crashlytics, (future: FCM)
- **Sentry:** Error monitoring
- **Image Picker:** For profile images
- **flutter_secure_storage:** For credentials
- **sembast:** For preferences

## References
- See `README.md` for detailed setup and customization.
- For architecture rationale, see links to Andrea Bizzotto's articles in `README.md`.

---
**When in doubt, prefer patterns and structure found in `lib/features/`, `lib/shared_repository/`, `lib/shared_widgets/`, and `lib/routing/`.**
