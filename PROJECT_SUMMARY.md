# SRMS - School Resource Management System

## Project Overview

A production-grade Flutter application built with clean architecture principles, designed for managing school resources including menu items, courses, students, and grades.

## Architecture Overview

### 🏗️ Clean Architecture Implementation

The project follows clean architecture with clear separation of concerns:

```
lib/
├── app/
│   ├── core/                    # Core utilities and shared components
│   │   ├── constants/           # App-wide constants
│   │   ├── error/              # Error handling (exceptions, failures, mappers)
│   │   ├── injection/          # Dependency injection setup
│   │   ├── network/            # HTTP client configuration
│   │   ├── usecases/           # Base use case abstractions
│   │   └── utils/              # Utilities (logger, JSON, date, result type)
│   │
│   ├── domain/                  # Business logic layer
│   │   ├── entities/           # Core business entities
│   │   ├── repositories/       # Repository interfaces
│   │   └── usecases/           # Business use cases
│   │
│   ├── data/                    # Data access layer
│   │   ├── datasources/        # Remote/local data sources
│   │   ├── models/             # Data models with JSON serialization
│   │   ├── repositories/       # Repository implementations
│   │   └── services/           # Storage and utility services
│   │
│   └── presentation/            # UI layer
│       ├── controllers/        # State management (GetX controllers)
│       ├── pages/              # Screen implementations
│       ├── routes/             # Navigation setup
│       ├── theme/              # App theming
│       └── widgets/            # Reusable UI components
```

## 🔧 Technology Stack

### Core Dependencies

- **Flutter 3.10+** - UI framework
- **GetX 4.6.6** - State management and navigation
- **GetIt 7.6.4** - Dependency injection
- **Dio 5.4.0** - HTTP client with interceptors
- **Equatable 2.0.5** - Value equality

### Storage & Security

- **flutter_secure_storage** - Secure token storage
- **shared_preferences** - Local preferences

### UI & UX

- **cached_network_image** - Image caching
- **flutter_spinkit** - Loading animations
- **Material 3** - Design system

### Development & Testing

- **very_good_analysis** - Strict linting rules
- **mockito** - Mocking for tests
- **bloc_test** - Testing utilities

## 🎨 Features Implemented

### Core Infrastructure

- ✅ Dependency injection container
- ✅ Error handling with custom failure types
- ✅ HTTP client with authentication interceptors
- ✅ Secure storage service
- ✅ Custom Result type for error handling
- ✅ Logger utility with pretty printing
- ✅ Light/Dark theme support

### Domain Layer

- ✅ User entity with role-based properties
- ✅ MenuItem entity with business logic
- ✅ Course and Grade entities (scaffolded)
- ✅ Repository interfaces
- ✅ Use case implementations

### Data Layer

- ✅ Remote data sources with proper error handling
- ✅ Repository implementations
- ✅ Model classes with JSON serialization
- ✅ Storage service with secure token management

### Presentation Layer

- ✅ Splash screen with authentication check
- ✅ Menu page with search and filtering
- ✅ Dashboard with navigation cards
- ✅ Login page (basic implementation)
- ✅ Responsive UI components
- ✅ Error and loading widgets

### State Management

- ✅ GetX controllers with reactive state
- ✅ Proper dependency injection
- ✅ Route bindings and lazy loading

## 🌐 API Integration

### Menu API Endpoint

- **GET** `/api/menu/items` - Retrieve menu items
- Supports the provided localhost:9090 endpoint
- Error handling for network failures
- Response parsing and data transformation

## 🧪 Testing Strategy

### Unit Tests

- ✅ Use case testing with mocked repositories
- ✅ Domain entity validation
- ✅ Error handling verification

### Widget Tests

- ✅ Basic smoke test for app initialization
- Scaffolded for additional UI testing

### Integration Tests

- Placeholder setup for end-to-end testing

## 📱 User Interface

### Design System

- Material 3 design principles
- Consistent color scheme and typography
- Responsive layouts for various screen sizes
- Accessibility considerations

### User Roles Support

- General Manager
- Head Chef
- Section Supervisor
- Controller
- Customer
- Warehouse Keeper
- Waiter
- Hall Manager

## 🔒 Security Features

- JWT token secure storage
- Automatic token injection in API calls
- Secure local data persistence
- Authentication state management

## 🚀 CI/CD Pipeline

- GitHub Actions workflow
- Automated code analysis
- Test execution
- Build verification
- Code coverage reporting

## 📋 Next Steps

### Immediate Development

1. Implement authentication API integration
2. Complete CRUD operations for menu items
3. Add form validation
4. Implement user profile management

### Feature Expansion

1. Course management module
2. Student enrollment system
3. Grade tracking and reporting
4. Role-based access control

### Production Readiness

1. Error tracking and analytics
2. Performance monitoring
3. Offline capability
4. Push notifications

## 🛠️ Development Commands

```bash
# Install dependencies
flutter pub get

# Run code generation (when needed)
flutter packages pub run build_runner build

# Run tests
flutter test

# Run app
flutter run

# Build for production
flutter build apk --release
```

## 📊 Project Metrics

- **Architecture**: Clean Architecture ✅
- **State Management**: GetX ✅
- **Dependency Injection**: GetIt ✅
- **Error Handling**: Custom Failure/Result types ✅
- **Testing**: Unit & Widget tests ✅
- **CI/CD**: GitHub Actions ✅
- **Security**: Secure storage ✅
- **Performance**: Lazy loading & caching ✅

This foundation provides a robust, scalable, and maintainable starting point for the complete SRMS application.
