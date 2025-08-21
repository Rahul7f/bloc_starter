lib/
├── main.dart                          # App entry point
├── app/                               # App configuration
│   ├── app.dart                       # Main app widget & providers
│   └── router/                        # Navigation & routing
│       └── app_router.dart            # Route definitions
├── core/                              # Shared utilities
│   ├── constants/                     # App-wide constants
│   │   └── api_constants.dart         # API URLs & keys
│   ├── error/                         # Error handling
│   │   ├── exceptions.dart            # Custom exceptions
│   │   └── failures.dart              # Failure classes
│   ├── network/                       # Network utilities
│   │   └── network_info.dart          # Internet connection check
│   ├── usecases/                      # Base use case classes
│   │   └── usecase.dart               # Abstract use case template
│   └── utils/                         # Utility functions
│       └── injection_container.dart   # Dependency injection setup
└── features/                          # Feature modules
└── user/                          # User feature example
├── data/                      # Data layer
│   ├── datasources/           # Data sources
│   │   ├── user_local_data_source.dart    # Local storage (cache)
│   │   └── user_remote_data_source.dart   # API calls
│   ├── models/                # Data models
│   │   └── user_model.dart    # JSON serialization
│   └── repositories/          # Repository implementation
│       └── user_repository_impl.dart # Data logic
├── domain/                    # Business logic layer
│   ├── entities/              # Business objects
│   │   └── user.dart          # Pure business model
│   ├── repositories/          # Repository contracts
│   │   └── user_repository.dart # Interface definition
│   └── usecases/              # Business use cases
│       ├── get_users.dart     # Fetch users logic
│       └── create_user.dart   # Create user logic
└── presentation/              # UI layer
├── bloc/                  # State management
│   ├── user_bloc.dart     # Business logic controller
│   ├── user_event.dart    # User actions/events
│   └── user_state.dart    # UI states
├── pages/                 # Screen/page widgets
│   └── user_page.dart     # Main user screen
└── widgets/               # Reusable UI components
└── user_list_item.dart # User list item widget