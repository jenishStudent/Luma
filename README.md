# Luma

A modern social venue discovery iOS application built with SwiftUI, combining Instagram-style social interactions with location-based venue exploration. Luma helps users discover, share, and connect over the best places in their city.

## Submission Note

**Delayed Submission:** Please note that this submission is delayed as I was out the whole day Sunday. This was communicated and discussed via LinkedIn as mentioned in our conversation.

## Overview

Luma is a native iOS app that reimagines how people discover and share venues. Users can browse a curated feed of posts from friends, explore nearby venues on an interactive map, search for new places, and maintain their social profiles with photos and interests. The app features Instagram-inspired interactions including stories, likes, comments, and follow functionality.

## Features

### Core Functionality
- **Social Feed**: Instagram-style feed with posts, videos, and venue check-ins
- **Venue Discovery**: Browse and explore restaurants, bars, cafes, clubs, parks, museums, and more
- **Interactive Map**: Location-based venue exploration with MapKit integration
- **User Profiles**: Customizable profiles with photo galleries, interests, and followers
- **Search**: Discover new venues, users, and trending spots
- **Stories**: Ephemeral content sharing similar to Instagram Stories
- **Engagement**: Like, comment, and share posts with haptic feedback

### Social Features
- Follow/unfollow users
- Interest-based recommendations
- Venue interest tracking ("I'm interested" feature)
- User suggestions based on shared interests
- Notifications for likes, comments, follows, and venue interests

### UX Enhancements
- Smooth animations and transitions
- Haptic feedback for interactions
- Skeleton loading states
- Empty state views
- Pull-to-refresh functionality
- Custom video player with Instagram-style controls
- Photo gallery viewer with pinch-to-zoom

## Screenshots & Architecture Diagrams

### Application Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                         Luma App                             │
│                     (SwiftUI + MVVM)                         │
└─────────────────────────────────────────────────────────────┘
                              │
                ┌─────────────┼─────────────┐
                │             │             │
          ┌─────▼────┐  ┌────▼────┐  ┌────▼─────┐
          │  Views   │  │ ViewM's │  │  Models  │
          └─────┬────┘  └────┬────┘  └────┬─────┘
                │            │            │
    ┌───────────┼────────────┼────────────┼───────────┐
    │           │            │            │           │
┌───▼───┐ ┌────▼────┐ ┌─────▼─────┐ ┌───▼────┐ ┌───▼────┐
│ Feed  │ │ Venues  │ │  Search   │ │Profile │ │ Onb.   │
│ View  │ │  View   │ │   View    │ │ View   │ │ View   │
└───────┘ └─────────┘ └───────────┘ └────────┘ └────────┘
```

### MVVM Architecture Pattern

```
┌──────────────────────────────────────────────────────────────┐
│                         VIEW LAYER                            │
│  ┌────────────┐  ┌──────────────┐  ┌──────────────┐         │
│  │  FeedView  │  │  VenuesView  │  │ ProfileView  │         │
│  └─────┬──────┘  └──────┬───────┘  └──────┬───────┘         │
└────────┼─────────────────┼──────────────────┼────────────────┘
         │                 │                  │
         │ @StateObject    │ @StateObject     │ @StateObject
         │                 │                  │
┌────────▼─────────────────▼──────────────────▼────────────────┐
│                     VIEW MODEL LAYER                          │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐       │
│  │ FeedViewModel│  │VenueViewModel│  │ProfileViewModel│      │
│  │              │  │              │  │                │      │
│  │ @Published   │  │ @Published   │  │  @Published    │      │
│  │   - posts    │  │   - venues   │  │    - user      │      │
│  │   - stories  │  │   - region   │  │    - posts     │      │
│  └──────┬───────┘  └──────┬───────┘  └──────┬─────────┘      │
└─────────┼──────────────────┼──────────────────┼───────────────┘
          │                  │                  │
          └──────────────────┼──────────────────┘
                             │
┌────────────────────────────▼──────────────────────────────────┐
│                       MODEL LAYER                              │
│  ┌──────────────────────────────────────────────────────┐     │
│  │              MockDataService (Singleton)              │     │
│  │  - currentUser                                        │     │
│  │  - posts                                              │     │
│  │  - venues                                             │     │
│  │  - stories                                            │     │
│  │  - suggestedUsers                                     │     │
│  │  - notifications                                      │     │
│  └──────────────────────────────────────────────────────┘     │
│                                                                │
│  ┌────────┐  ┌────────┐  ┌────────┐  ┌────────┐             │
│  │  Post  │  │ Venue  │  │  User  │  │ Story  │             │
│  └────────┘  └────────┘  └────────┘  └────────┘             │
└───────────────────────────────────────────────────────────────┘
```

### View Hierarchy

```
LumaApp
    └── ContentView
            ├── OnboardingView (conditional)
            │       ├── Interest Selection
            │       └── Welcome Screen
            │
            └── MainTabView
                    ├── Tab 0: FeedView
                    │       ├── Stories Carousel
                    │       ├── Posts Feed
                    │       │   └── PostCard
                    │       │       ├── User Info
                    │       │       ├── Media (Image/Video)
                    │       │       ├── Venue Tag
                    │       │       └── Interactions
                    │       └── CommentsView (modal)
                    │
                    ├── Tab 1: VenuesView
                    │       ├── Map View
                    │       └── VenueDetailView
                    │           ├── Photo Gallery
                    │           ├── Venue Info
                    │           └── Interested Users
                    │
                    ├── Tab 2: SearchView
                    │       ├── Search Bar
                    │       ├── Trending Venues
                    │       └── Suggested Users
                    │
                    └── Tab 3: ProfileView
                            ├── User Stats
                            ├── Photo Grid
                            ├── Edit Profile
                            └── Settings
```

### Data Flow

```
User Action → View → ViewModel → Model/Service → State Update → View Refresh
    │                    │            │              │              │
    └────────────────────┴────────────┴──────────────┴──────────────┘
                       SwiftUI Reactive Chain
                     (@Published, @State, @Binding)
```

## Prerequisites

Before running this project, ensure you have the following installed:

- **macOS**: Sonoma 14.0 or later (recommended)
- **Xcode**: 15.0 or later
- **iOS Deployment Target**: iOS 16.0 or later
- **Swift**: 5.9 or later
- **Git**: For version control

### System Requirements
- Mac with Apple Silicon or Intel processor
- At least 8GB RAM (16GB recommended)
- Minimum 20GB of free disk space

## Setup Instructions

### 1. Clone the Repository

```bash
git clone <repository-url>
cd Luma
```

### 2. Open the Project

```bash
cd Luma
open Luma.xcodeproj
```

Alternatively, double-click `Luma.xcodeproj` in Finder.

### 3. Configure the Project

1. In Xcode, select the `Luma` target
2. Go to "Signing & Capabilities"
3. Select your development team
4. Ensure a valid bundle identifier is set

### 4. Build and Run

1. Select a simulator or connected device from the scheme selector
2. Press `Cmd + R` or click the Run button
3. The app will build and launch automatically

### Recommended Simulators
- iPhone 15 Pro (iOS 17.0+)
- iPhone 14 Pro (iOS 16.0+)
- iPad Pro 12.9" (for testing larger screens)

## Dependencies

This project uses **only native iOS frameworks** and has zero external dependencies, making it lightweight and easy to maintain.

### Native Frameworks Used

| Framework | Purpose |
|-----------|---------|
| **SwiftUI** | Modern declarative UI framework |
| **MapKit** | Interactive map views and location services |
| **CoreLocation** | Geographic coordinate handling |
| **AVKit** | Video playback functionality |
| **Foundation** | Core data types and utilities |
| **Combine** | Reactive programming (implicit via @Published) |

### Why No Third-Party Dependencies?

This architectural decision was made to:
- Minimize app size and build times
- Reduce potential security vulnerabilities
- Eliminate dependency management overhead
- Maximize performance with native APIs
- Simplify onboarding for new developers

## Project Structure

```
Luma/
├── Luma/
│   ├── LumaApp.swift              # App entry point
│   ├── ContentView.swift          # Root view with onboarding logic
│   │
│   ├── Models/                    # Data models
│   │   ├── User.swift             # User profile model
│   │   ├── Post.swift             # Post and media models
│   │   ├── Venue.swift            # Venue and category models
│   │   ├── Story.swift            # Story model
│   │   ├── Comment.swift          # Comment model
│   │   ├── Notification.swift     # Notification model
│   │   └── RemoteImage.swift      # Async image loading
│   │
│   ├── ViewModels/                # MVVM view models
│   │   ├── FeedViewModel.swift    # Feed state management
│   │   ├── VenueViewModel.swift   # Venue state management
│   │   └── ProfileViewModel.swift # Profile state management
│   │
│   ├── Views/                     # SwiftUI views
│   │   ├── MainTabView.swift      # Tab bar navigation
│   │   ├── FeedView.swift         # Social feed
│   │   ├── VenuesView.swift       # Venue discovery
│   │   ├── VenueDetailView.swift  # Venue details
│   │   ├── SearchView.swift       # Search interface
│   │   ├── ProfileView.swift      # User profile
│   │   ├── EditProfileView.swift  # Profile editing
│   │   ├── SettingsView.swift     # App settings
│   │   ├── OnboardingView.swift   # First-run experience
│   │   ├── InterestSelectionView.swift
│   │   ├── InviteFriendsView.swift
│   │   ├── NotificationsView.swift
│   │   ├── CommentsView.swift     # Comment sheet
│   │   ├── MapView.swift          # Map interface
│   │   │
│   │   └── Components/            # Reusable components
│   │       ├── PostCard.swift     # Post cell
│   │       ├── StoryView.swift    # Story viewer
│   │       ├── VideoPlayerView.swift
│   │       ├── PhotoGalleryView.swift
│   │       ├── ShareSheet.swift   # Native share
│   │       ├── SkeletonView.swift # Loading state
│   │       └── EmptyStateView.swift
│   │
│   ├── Services/                  # Business logic
│   │   ├── MockDataService.swift  # Mock data provider
│   │   └── HapticManager.swift    # Haptic feedback
│   │
│   └── Assets.xcassets/           # Images and colors
│
├── LumaTests/                     # Unit tests
└── LumaUITests/                   # UI tests
```

## Architecture Choices

### MVVM (Model-View-ViewModel) Pattern

**Why MVVM?**
- **Separation of Concerns**: Clear boundaries between UI, business logic, and data
- **Testability**: ViewModels can be unit tested independently
- **SwiftUI Integration**: Native support via `@Published`, `@StateObject`, and `@ObservedObject`
- **Scalability**: Easy to add new features without breaking existing code
- **Maintainability**: Code is organized and predictable

**Implementation Example:**
```swift
// ViewModel
class FeedViewModel: ObservableObject {
    @Published var posts: [Post] = []
    @Published var stories: [Story] = []

    func loadData() {
        posts = MockDataService.shared.posts
        stories = MockDataService.shared.stories
    }
}

// View
struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()

    var body: some View {
        ScrollView {
            ForEach(viewModel.posts) { post in
                PostCard(post: post)
            }
        }
        .onAppear { viewModel.loadData() }
    }
}
```

### SwiftUI over UIKit

**Rationale:**
- Modern, declarative syntax reduces boilerplate
- Built-in state management with property wrappers
- Live preview for rapid iteration
- Better performance with automatic optimization
- Future-proof (Apple's recommended UI framework)

### Singleton Pattern for Services

Services like `MockDataService` and `HapticManager` use the singleton pattern:
```swift
class MockDataService {
    static let shared = MockDataService()
    private init() {}
}
```

**Benefits:**
- Single source of truth for data
- Easy access throughout the app
- Memory efficient
- Simplified state management

### Mock Data Architecture

Currently using `MockDataService` for development and prototyping:
```swift
class MockDataService {
    static let shared = MockDataService()

    lazy var currentUser: User = { ... }()
    lazy var posts: [Post] = [ ... ]
    lazy var venues: [Venue] = [ ... ]
}
```

**Migration Path:**
- Replace with actual API service implementing same interface
- Implement repository pattern for data abstraction
- Add caching layer (URLCache, Core Data)
- Use dependency injection for testability

## Design Decisions

### 1. Instagram-Inspired UX

**Decision**: Implement familiar social media interaction patterns

**Reasoning:**
- Reduces learning curve for users
- Proven engagement patterns
- Modern, polished aesthetic
- Industry-standard interactions

**Implementation:**
- Double-tap to like with animation
- Story circles at top of feed
- Swipe gestures for navigation
- Custom video player with tap controls
- Bottom sheet modals for comments

### 2. Haptic Feedback

**Decision**: Add haptic feedback for all major interactions

**Reasoning:**
- Enhanced user engagement
- Tactile confirmation of actions
- Premium app feel
- Accessibility benefit

**Implementation:**
```swift
class HapticManager {
    static let shared = HapticManager()

    func impact(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }

    func notification(type: UINotificationFeedbackGenerator.FeedbackType) {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(type)
    }

    func selection() {
        let generator = UISelectionFeedbackGenerator()
        generator.selectionChanged()
    }
}
```

### 3. Skeleton Loading States

**Decision**: Implement skeleton screens instead of spinners

**Reasoning:**
- Better perceived performance
- Reduces user anxiety during loading
- Modern UX pattern (used by Facebook, LinkedIn)
- Communicates content structure before data arrives

**Example:**
```swift
struct SkeletonView: View {
    @State private var isAnimating = false

    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(Color.gray.opacity(0.3))
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .fill(
                        LinearGradient(...)
                    )
                    .offset(x: isAnimating ? 400 : -400)
            )
    }
}
```

### 4. Onboarding Flow

**Decision**: Interest selection before entering the app

**Reasoning:**
- Personalization from day one
- Collect user preferences early
- Better initial content recommendations
- Smooth first-time user experience
- Demonstrates app value immediately

**Flow:**
1. Welcome screen with app overview
2. Interest selection (Food, Music, Art, etc.)
3. Direct entry to personalized feed

### 5. Custom Components

**Decision**: Build custom reusable components instead of using libraries

**Reasoning:**
- Consistent design language across the app
- Full control over behavior and performance
- No dependency bloat or version conflicts
- Optimized for specific use cases
- Easier to maintain and modify

**Examples:**
- `PostCard`: Reusable post component
- `VideoPlayerView`: Instagram-style video player
- `PhotoGalleryView`: Image gallery with zoom
- `SkeletonView`: Loading placeholder

### 6. Offline-First Approach (Future)

**Decision**: Design data models for eventual offline support

**Reasoning:**
- Better user experience in poor network conditions
- Reduced API calls and server load
- Foundation for sync architecture
- Data models are already `Codable` for easy serialization

**Preparation:**
```swift
struct Post: Identifiable, Codable, Hashable {
    let id: UUID
    // All properties are Codable-compatible
}
```

## Third-Party Resources Utilized

### Image Resources

| Resource | Usage | License |
|----------|-------|---------|
| **Unsplash API** | Mock venue and post images | Free for commercial use |
| **SF Symbols** | App icons and UI elements | Apple (free with Xcode) |

**Unsplash URLs in Mock Data:**
```swift
"https://images.unsplash.com/photo-{id}?w=800&h=600&fit=crop"
```

**Attribution:**
- Unsplash provides high-quality, royalty-free images
- No attribution required but appreciated
- Used for prototyping and demonstration purposes

### Video Resources

| Resource | Usage | Source |
|----------|-------|--------|
| **Google Test Videos** | Sample video content | Public domain |
| BigBuckBunny.mp4 | Video post demo | Creative Commons |
| ForBiggerBlazes.mp4 | Video post demo | Creative Commons |
| ElephantsDream.mp4 | Video post demo | Creative Commons |

**URLs:**
```
https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/
```

### Design Inspiration

- **Instagram**: Social interaction patterns, stories UI, feed layout
- **Airbnb**: Venue discovery and map interface
- **Yelp**: Venue categories and rating system
- **Apple Maps**: MapKit integration patterns
- **Human Interface Guidelines**: iOS design standards and best practices

### Learning Resources

The following resources were referenced during development:

- [Apple SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [WWDC Sessions](https://developer.apple.com/videos/): SwiftUI best practices
- [Hacking with Swift](https://www.hackingwithswift.com): SwiftUI tutorials
- [SwiftUI Lab](https://swiftui-lab.com): Advanced SwiftUI techniques
- [Apple MapKit Documentation](https://developer.apple.com/documentation/mapkit)

## Development Timeline

### Version History

- **v1.0** - Initial release with core features
  - Social feed with posts and stories
  - Venue discovery and map view
  - User profiles and search
  - Basic onboarding

- **v1.1** - UX Enhancements
  - Instagram-style interactions
  - Haptic feedback system
  - Interest-based onboarding
  - Story viewer improvements

- **v1.2** - Media Features
  - Custom video player
  - Photo gallery with zoom
  - Enhanced venue details
  - Follow/unfollow functionality

- **v1.3** - Polish and Optimization
  - Skeleton loading states
  - Empty state views
  - Performance improvements
  - Code refactoring

## Future Enhancements

### Planned Features
- [ ] Backend integration (Firebase/custom API)
- [ ] Real-time messaging
- [ ] Push notifications
- [ ] Core Data persistence
- [ ] User authentication (Sign in with Apple, Google, Email)
- [ ] Advanced search filters
- [ ] Venue ratings and reviews system
- [ ] Friends activity feed
- [ ] Dark mode optimization
- [ ] Accessibility improvements (VoiceOver, Dynamic Type)
- [ ] Localization support (Spanish, French, etc.)
- [ ] Share to external platforms (Twitter, Facebook)

### Technical Improvements
- [ ] Unit test coverage (target: 80%+)
- [ ] UI test automation
- [ ] Performance monitoring (Instruments)
- [ ] Analytics integration (Firebase Analytics)
- [ ] Error logging and crash reporting (Crashlytics)
- [ ] API layer abstraction with protocols
- [ ] Image caching optimization
- [ ] Offline mode support with sync
- [ ] CI/CD pipeline setup
- [ ] SwiftLint integration for code quality

## Testing

### Running Tests

**Unit Tests:**
```bash
# Command line
xcodebuild test -scheme Luma -destination 'platform=iOS Simulator,name=iPhone 15 Pro'

# Or in Xcode
Cmd + U
```

**UI Tests:**
```bash
# Command line
xcodebuild test -scheme LumaUITests -destination 'platform=iOS Simulator,name=iPhone 15 Pro'
```

### Test Coverage

Current test coverage is minimal. Priority areas for testing:

1. **ViewModels**: Business logic and state management
2. **Models**: Data validation and transformations
3. **Services**: Mock data service and haptic manager
4. **Views**: UI component rendering and interactions

## Performance Considerations

### Optimizations Implemented

1. **Lazy Loading**: Use of `lazy var` for expensive data initialization
2. **Image Optimization**: AsyncImage with automatic caching
3. **List Performance**: Using `ForEach` with identifiable items
4. **Memory Management**: Proper use of `@StateObject` vs `@ObservedObject`

### Best Practices

- Avoid massive view hierarchies
- Use `@ViewBuilder` for complex views
- Implement efficient filtering and sorting
- Profile with Instruments regularly

## Contributing

Contributions are welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style
- Follow [Swift API Design Guidelines](https://swift.org/documentation/api-design-guidelines/)
- Use SwiftUI best practices
- Maintain MVVM architecture
- Add comments for complex logic
- Write descriptive commit messages
- Ensure code passes SwiftLint (if configured)

### Pull Request Process

1. Update README.md with details of changes if needed
2. Update the version number following semantic versioning
3. Ensure all tests pass
4. Request review from maintainers

## Troubleshooting

### Common Issues

**Build Errors:**
- Clean build folder: `Shift + Cmd + K`
- Reset package caches: `File > Packages > Reset Package Caches`
- Restart Xcode

**Simulator Issues:**
- Reset simulator: `Device > Erase All Content and Settings`
- Boot fresh simulator

**Signing Issues:**
- Verify team selection in Signing & Capabilities
- Check bundle identifier is unique

## License

This project is available for educational and portfolio purposes. Please contact the author for commercial use inquiries.

## Contact

**Jenish Kanani**
- GitHub: [@jenishkanani](https://github.com/jenishkanani)
- Email: [your-email@example.com]
- LinkedIn: [your-linkedin-profile]
- Project Link: [Luma Repository](https://github.com/jenishkanani/luma)

## Acknowledgments

- **Apple**: SwiftUI framework and excellent development tools
- **Unsplash**: High-quality royalty-free images for prototyping
- **iOS Development Community**: Inspiration, best practices, and support
- **Design Inspiration**: Instagram, Airbnb, and other leading apps

---

**Built with SwiftUI** | **iOS 16.0+** | **Made with ❤️**
