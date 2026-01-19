```
lib/
├── core/                   # Code yang dipakai ulang (Base classes, error handling, utils)
│   ├── error/              # Failure classes
│   ├── usecases/           # Base UseCase interface
│   ├── utils/              # Constants, DateFormatter
│   └── network/            # Network checker
├── features/               # Fitur dipisah per modul
│   ├── auth/
│   ├── home/
│   ├── booking/
│   │   ├── data/
│   │   │   ├── datasources/   # RemoteDataSource (Firebase call), LocalDataSource
│   │   │   ├── models/        # BookingModel (extends Entity, ada fromJson/toJson)
│   │   │   └── repositories/  # BookingRepositoryImpl
│   │   ├── domain/
│   │   │   ├── entities/      # Booking (Plain Dart Object)
│   │   │   ├── repositories/  # BookingRepository (Abstract class)
│   │   │   └── usecases/      # CreateBooking, GetBookingHistory
│   │   └── presentation/
│   │       ├── bloc/          # BookingBloc, BookingEvent, BookingState
│   │       ├── pages/         # BookingScreen
│   │       └── widgets/       # DatePickerWidget, etc.
│   └── pet_profile/
├── injection_container.dart # Dependency Injection (GetIt)
└── main.dart
```