# Jarvis 2.0 Module Template

This is a feature module template for **Jarvis 2.0** projects.

## Structure

```
temp/
├── cubit/
│   ├── temp_cubit.dart          # State management (BLoC/Cubit)
│   └── temp_state.dart          # State class with Equatable
├── screen/
│   ├── temp_screen.dart         # Screen with BlocProvider + @RoutePage()
│   └── temp_form.dart           # UI implementation
└── widgets/
    └── .gitkeep                 # Feature-specific widgets go here
```

## Usage with Jarvis CLI

```bash
# Navigate to your Jarvis 2.0 project
cd my_awesome_app

# Generate a new feature module
jarvis module

# Enter module name (e.g., "user_profile")
# Result: features/user_profile/ with all files renamed
```

## How It Works

1. **Jarvis clones** this template
2. **Replaces "temp"** with your module name:
   - `TempCubit` → `UserProfileCubit`
   - `TempState` → `UserProfileState`
   - `TempScreen` → `UserProfileScreen`
   - `TempForm` → `UserProfileForm`
3. **Renames files**:
   - `temp_cubit.dart` → `user_profile_cubit.dart`
   - `temp_state.dart` → `user_profile_state.dart`
   - etc.
4. **Integrates with router**:
   - Adds route to `navigation/lib/src/app_router/app_router.dart`
   - Runs `build_runner` to generate routes

## Included Features

✅ **BLoC/Cubit** pattern with state management
✅ **Screen/Form** separation
✅ **AutoRoute** integration with `@RoutePage()`
✅ **Error handling** and loading states
✅ **Router injection** via constructor
✅ **Equatable** for state comparison
✅ **Clean Architecture** structure

## After Generation

1. Implement your business logic in `*_cubit.dart`
2. Add state fields to `*_state.dart` and update `copyWith()` + `props`
3. Design your UI in `*_form.dart`
4. Add feature-specific widgets in `widgets/` folder
5. Run code generation if needed:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

## Template Conventions

- **Naming**: `temp` is the placeholder (lowercase, snake_case)
- **Classes**: `TempCubit`, `TempState`, `TempScreen`, `TempForm` (PascalCase)
- **Files**: `temp_*.dart` pattern
- **Part files**: State uses `part of 'temp_cubit.dart'`

## License

MIT License - Use freely in your projects