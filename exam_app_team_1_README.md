# Exam App

A Flutter app for students to sign in and browse their subjects, built as a three-person team project during the Elevate Flutter bootcamp.

## What works today

- Sign in against the Elevate exam API: form validation, API errors surfaced to the user, and navigation to the home screen on success
- Sign up through the same API, with its own form and validation
- Forgot password, verification code and reset password screens
- The auth token is stored on the device and attached to every request by a Dio interceptor, so the session survives an app restart
- Subjects data layer: models, entities, repository, use cases and a Retrofit client for the subject list and a single subject by id

## In progress

- The home screen currently renders a placeholder. The subject card widget and HomeViewModel exist; the list UI is not wired to the API yet.
- Sign out is defined in the API client but not yet handled in the auth cubit.
- The password recovery screens are built; only sign in and sign up are wired end to end today.

## Architecture

Clean Architecture, one folder per feature. Each feature is split into api (Retrofit client and data source), data (models and repository implementations), domain (entities, repository contracts, use cases) and presentation (Cubit, screens, widgets).

```
lib/
  config/        base response and base state, DI (get_it + injectable), Dio setup, auth interceptor, shared models, routing
  core/          API endpoints, theme, utils
  features/
    auth/        api/ data/ domain/ presentation/
    home/        api/ data/ domain/ presentation/
```

## Stack

- Flutter and Dart
- flutter_bloc (Cubit) for state management
- Dio with Retrofit for networking, plus a request interceptor for the auth token
- get_it and injectable for dependency injection
- freezed and json_serializable for models and API responses
- shared_preferences for the stored token

## API

Base URL: https://exam.elevateegy.com/api/v1/

Endpoints used by the app:

- `POST auth/signup` - create an account
- `POST auth/signin` - sign in and receive a token
- `GET auth/logout` - end the session
- `GET subjects` - list subjects
- `GET subjects/{id}` - one subject with its details

## Running it

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

`build_runner` is required before the first run: the Retrofit clients, freezed models and injectable registrations are generated.

## Team

Built with two other developers. Commit history on this repository: IbrahimMohamed03, IbrahimMohammed02, safaa922.
