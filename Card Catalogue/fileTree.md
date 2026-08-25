TodoCatalogue/
├── App/
│   ├── TodoCatalogueApp.swift                // Main application entry point
│   ├── AppContainer.swift                    // Dependency injection container
│   ├── AppEnvironment.swift                  // Shared global app state
│   └── Navigation/
│       ├── AppRouter.swift                   // Navigation/state routing
│       └── NavigationDestination.swift       // Navigation enums/types
│
├── Models/
│   ├── TodoItem.swift                        // Core todo model
│   ├── TodoCategory.swift                    // Recursive category model
│   ├── FilterPreset.swift                    // Saved filter configuration
│   ├── TodoHistoryEvent.swift                // Audit/history tracking
│   ├── TodoPriority.swift                    // Priority enum
│   └── TodoSortOption.swift                  // Sorting enum definitions
│
├── Persistence/
│   ├── PersistenceController.swift           // SwiftData container setup
│   ├── ModelConfiguration.swift              // Database configuration
│   └── Migration/
│       ├── MigrationPlan.swift               // Database migration definitions
│       └── MigrationStages.swift             // Migration stage implementations
│
├── Repositories/
│   ├── TodoRepository.swift                  // Todo CRUD operations
│   ├── CategoryRepository.swift              // Category data operations
│   ├── FilterRepository.swift                // Filter persistence logic
│   └── Protocols/
│       ├── TodoRepositoryProtocol.swift      // Todo repository interface
│       ├── CategoryRepositoryProtocol.swift  // Category repository interface
│       └── FilterRepositoryProtocol.swift    // Filter repository interface
│
├── Services/
│   ├── TodoTreeService.swift                 // Recursive todo hierarchy logic
│   ├── SearchService.swift                   // Search/filter engine
│   ├── FilterEngine.swift                    // Query/filter evaluation
│   ├── DateService.swift                     // Date/time formatting utilities
│   ├── HistoryService.swift                  // Change history management
│   ├── Sync/
│   │   ├── SyncService.swift                 // Cloud sync abstraction
│   │   ├── CloudKitSyncProvider.swift        // CloudKit implementation
│   │   └── ConflictResolver.swift            // Sync conflict handling
│   └── Widgets/
│       ├── WidgetSyncService.swift           // Widget timeline syncing
│       └── WidgetDataProvider.swift          // Widget shared storage provider
│
├── ViewModels/
│   ├── Sidebar/
│   │   └── SidebarViewModel.swift            // Sidebar/category state
│   │
│   ├── TodoList/
│   │   ├── TodoListViewModel.swift           // Todo list state
│   │   ├── TodoRowViewModel.swift            // Single todo row state
│   │   └── TodoSectionViewModel.swift        // Section/grouping logic
│   │
│   ├── Editor/
│   │   ├── TodoEditorViewModel.swift         // Todo editing state
│   │   └── CategoryEditorViewModel.swift     // Category editing state
│   │
│   └── Search/
│       └── SearchViewModel.swift             // Search UI state
│
├── Views/
│   ├── Root/
│   │   ├── RootView.swift                    // Main split-view layout
│   │   ├── SidebarView.swift                 // Sidebar navigation UI
│   │   └── ContentView.swift                 // Main content container
│   │
│   ├── TodoList/
│   │   ├── TodoListView.swift                // Todo list display
│   │   ├── TodoRowView.swift                 // Single todo row
│   │   ├── TodoSectionView.swift             // Sectioned todo groups
│   │   ├── EmptyStateView.swift              // Empty list placeholder
│   │   └── TodoToolbarView.swift             // Toolbar actions
│   │
│   ├── Editor/
│   │   ├── TodoEditorView.swift              // Todo editor panel
│   │   ├── CategoryEditorView.swift          // Category editor
│   │   └── MetadataEditorView.swift          // Due dates/tags/priority
│   │
│   ├── Search/
│   │   └── SearchBarView.swift               // Search input UI
│   │
│   ├── Components/
│   │   ├── CategoryBadgeView.swift           // Category label component
│   │   ├── CompletionToggleView.swift        // Checkbox UI
│   │   ├── PriorityIndicatorView.swift       // Priority indicator
│   │   ├── RecursiveCategoryView.swift       // Recursive tree renderer
│   │   └── TodoStatusView.swift              // Todo status indicator
│   │
│   └── Settings/
│       ├── SettingsView.swift                // Application settings
│       └── AppearanceSettingsView.swift      // Theme/UI preferences
│
├── Widgets/
│   ├── TodoWidgetsBundle.swift               // Widget bundle entry point
│   ├── TodoQuickViewWidget.swift             // Quick-view widget
│   ├── TodoProgressWidget.swift              // Progress tracking widget
│   └── Shared/
│       └── SharedWidgetModels.swift          // Shared widget data models
│
├── Utilities/
│   ├── Extensions/
│   │   ├── Date+Extensions.swift             // Date helper extensions
│   │   ├── Array+Extensions.swift            // Array helper extensions
│   │   └── View+Extensions.swift             // SwiftUI helper extensions
│   │
│   ├── Constants/
│   │   ├── AppConstants.swift                // Global constants
│   │   └── DefaultFilters.swift              // Built-in filter presets
│   │
│   └── Helpers/
│       ├── Logger.swift                      // Logging utilities
│       ├── UUIDGenerator.swift               // UUID helper abstraction
│       └── PreviewData.swift                 // SwiftUI preview sample data
│
├── Resources/
│   ├── Assets.xcassets                       // Images/colors/icons
│   ├── Localizable.strings                   // Localization strings
│   └── Preview Content/
│       └── PreviewAssets.xcassets            // Preview-only assets
│
└── Tests/
    ├── UnitTests/
    │   ├── TodoRepositoryTests.swift         // Repository tests
    │   ├── FilterEngineTests.swift           // Filter logic tests
    │   ├── TodoTreeServiceTests.swift        // Hierarchy tests
    │   └── SearchServiceTests.swift          // Search tests
    │
    └── UITests/
        ├── TodoCatalogueUITests.swift        // UI automation tests
        └── TodoCatalogueLaunchTests.swift    // Launch performance tests
