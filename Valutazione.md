### Objective

Extend the base Flutter application by adding a new **Movie Browser** feature module.  
This assessment evaluates your ability to:

- Integrate a new feature into an existing codebase
- Write clean, maintainable, and testable Flutter code
- Interact with an external REST API
- Demonstrate proficiency in unit, widget, and integration testing

You are expected to demonstrate both technical fluency and architectural discipline, consistent with the project's conventions. **Testing is a primary evaluation criterion** – we expect production-grade test coverage and quality. Technical Assessment – Movie Browser Module

---

## 🧩 Project Context

You will work on a **preconfigured Flutter project** that already includes:

- Authentication and profile management
- Established navigation using `go_router`
- Predefined architecture and folder structure
- State management using `Riverpod`
- Networking setup with `Dio` and error handling patterns
- Dependency injection setup and shared utilities
---

Your task is to implement the **Movies** feature as a modular, testable addition to this existing codebase.

## 🎯 Assignment Overview

### Feature Requirements

Implement a new module under:

```
lib/features/movies/
```

This module should include:

#### a. Movie List Screen
- Fetch and display *trending movies* using [The Movie Database (TMDB) API](https://developer.themoviedb.org/docs).
- Each movie card should show:
    - Poster image
    - Title
    - Average rating
- Handle **loading**, **error**, and **empty** states gracefully.
- Include pull-to-refresh or reload capability.

#### b. Movie Details Screen
- When tapping a movie, display:
    - Title, overview, release date, rating, and poster image.
- Include a **"Favorite"** toggle button.
- Persist favorites locally using an appropriate storage solution.

#### c. Favourite Movies Screen
- Display a list of movies marked as favorites.
- Allow users to remove movies from their favorites.

#### d. Search Functionality
- Implement a search bar on the Movie List Screen.
- Handle loading and error states for search results.


### Bonus (Optional)

- Pagination or infinite scroll
- Implement **debounce** logic in search functionality to limit API calls.
- Smooth animations and transitions

### TMDB API Setup
1. Register for a free API key at [TMDB](https://www.themoviedb.org/settings/api)
2. Add your API key to the project. **Secure it appropriately**.
3. Use the existing `Endpoints` class pattern in `lib/api/endpoints.dart`

---

## ⚙️ Technical Requirements

| Category | Description                                                                                      |
|-----------|--------------------------------------------------------------------------------------------------|
| **Architecture** | Follow the project's modular and layered pattern. Place new code inside `/lib/features/movies/`. |
| **Networking** | Use `Dio` (already configured). Leverage existing interceptors for loading states and token management. Handle API and parsing errors robustly using the `ApiException` pattern. |
| **State Management** | Use the project's state management solution. |
| **Navigation** | Integrate routes into the existing navigation system. |
| **Persistence** | Use an appropriate local storage solution available in the project. |
| **UI/UX** | Maintain consistency with existing app styles and patterns. |

---

## 🧪 Testing Requirements

Testing is **non-negotiable** and the **primary evaluation factor** in this assessment.

We strongly encourage a **Test-Driven Development (TDD)** approach: write tests first, then implement the feature. This demonstrates advanced development practices and helps ensure comprehensive coverage.

### Required Test Coverage

You must include **comprehensive** tests across all layers:

#### 1. **Unit Tests** (Critical)
Write unit tests for:
- **Repository layer**: Test all data operations with mocked API responses
  - Success scenarios (e.g., fetching trending movies, searching movies)
  - Error scenarios (e.g., network errors, API errors, parsing errors)
  - Edge cases (e.g., empty results, malformed data)
- **State management**: Test all providers/notifiers/controllers
  - State transitions (loading → data → error)
  - User interactions (toggling favorites, refreshing, searching)
  - Debounce logic for search (if implemented)
- **Models**: Test JSON serialization/deserialization
  - Valid data parsing
  - Handling missing or null fields
  - Invalid data handling
- **Local storage**: Test favorites persistence
  - Adding/removing favorites
  - Loading favorites
  - Handling storage errors

#### 2. **Widget Tests** (Critical)
Write widget tests for:
- **Movie List Screen**
  - Initial loading state display
  - Successful data rendering (movie cards, images, titles, ratings)
  - Error state with retry functionality
  - Empty state handling
  - Pull-to-refresh behavior
  - Search functionality (if implemented)
- **Movie Details Screen**
  - Correct display of movie information
  - Favorite toggle button functionality
  - State persistence across rebuilds
- **Favorites Screen**
  - Display of favorited movies
  - Empty favorites state
  - Removing favorites functionality

#### 3. **Integration Tests** (Optional)
If time permits, include at least one integration test demonstrating:
- Complete user flow (e.g., browsing → details → favoriting)
- Navigation between screens
- End-to-end functionality

#### **Test Quality Standards**

- **Use `mocktail`** for mocking dependencies
- **Follow the Robot pattern** (see `test/base_robot.dart`) for widget tests
- **Aim for high code coverage** (>80% is expected for a senior role)
- **Test edge cases**, not just happy paths
- **Use descriptive test names** that explain what is being tested
- **Organize tests** with proper `group()` blocks
- **Avoid testing implementation details** – focus on behavior
- **Ensure tests are deterministic** and don't depend on timing or external state

---

## 📊 Evaluation Criteria

| Area | Weight | Success Criteria |
|-------|--------|------------------|
| **Testing Coverage & Quality** | 40% | Comprehensive unit and widget tests covering all layers. High code coverage (>80%). Proper use of mocking. Tests demonstrate TDD mindset. Edge cases and error scenarios well-covered. Tests are maintainable and follow best practices. |
| **Architecture & Structure** | 20% | Code integrates seamlessly with existing modules and follows established conventions. Clear separation of concerns. Proper layering (data/domain/presentation). |
| **Code Quality** | 15% | Readable, consistent, and idiomatic Dart/Flutter code. Proper use of async/await. Clean error handling. Well-structured and maintainable. |
| **API Integration & Async Handling** | 10% | Clear networking layer, correct async behavior, robust error handling. Proper use of existing Dio setup and error patterns. |
| **UI/UX Implementation** | 10% | Clean, consistent interface with appropriate feedback for loading and error states. Follows existing design patterns. |
| **Documentation & Clarity** | 5% | Clear README explaining approach, design decisions, testing strategy, and how to run tests. Code comments where necessary. |

---

## Deliverables

Your submission must include:

1. **Source Code**
   - Complete implementation of the Movies feature under `lib/features/movies/`
   - All necessary models, repositories, providers, and UI components
   - Integration with existing navigation and architecture

2. **Comprehensive Test Suite**
   - Unit tests under `test/features/movies/`
   - Widget tests for all screens
   - Mocks and test utilities
   - All tests must pass when running `flutter test`

3. **Documentation**
   - A SOLUTION.md explaining:
     - Your approach and design decisions
     - Structure of the new module

---

## 🕒 Expected Effort

Estimated effort: **6–8 hours**

**Note on Development Tools**: You're welcome to use modern development tools including AI assistants (GitHub Copilot, ChatGPT, Claude, etc.). We value efficiency and the effective use of available tools. However, you'll be evaluated on the **quality, understanding, and maintainability** of your final solution. So ensure you thoroughly review and refine any AI-generated code to meet production standards.

**Important**: Focus on **quality over quantity**. We prefer:
- Fewer features with excellent test coverage
- Well-structured, maintainable code
- Comprehensive testing over additional features

Partial but well-tested and well-structured solutions are **strongly preferable** to complete but poorly tested ones.


---

## 🧭 Success Indicators

A successful submission will:

✅ **Testing Excellence**
- Demonstrate TDD mindset through comprehensive test coverage
- Include thorough unit tests for all business logic
- Provide meaningful widget tests for all screens
- Achieve >80% code coverage
- Test both happy paths and edge cases
- Use proper mocking and test isolation

✅ **Technical Excellence**
- Integrate cleanly into the existing architecture
- Demonstrate mastery of async data flow
- Deliver robust, readable, and maintainable code
- Follow established patterns and conventions
- Handle errors gracefully at all layers

✅ **Professional Practices**
- Provide clear documentation of approach and decisions
- Show clean Git history with meaningful commits
- Include comprehensive README/solution documentation
- Demonstrate attention to detail and code quality

---

## ❌ Red Flags

Submissions will be negatively evaluated if they:

- Lack comprehensive testing or have superficial tests
- Skip unit tests for core business logic
- Have failing tests or tests that don't actually verify behavior
- Don't follow the existing project structure
- Include hard-coded API keys in code (should be configurable)
- Have poor error handling
- Lack documentation

---

**Good luck!**  
We value **testing excellence**, clarity of thought, technical proficiency, and professional development practices. This assessment reflects the standards we maintain in our production codebase.

**Remember**: In a senior role, you'll be expected to write tests first and maintain high code quality standards. Show us your best work!
