[exam_app_team_1-README-2aadd22a.md](https://github.com/user-attachments/files/36990708/exam_app_team_1-README-2aadd22a.md)[Uploading exam_app_tea# Exam App

A Flutter app for students: sign in, browse subjects, sit timed exams, and review your answers afterwards. Built as a team project during the Elevate Flutter bootcamp, with a Clean Architecture setup, Cubit for state, Retrofit for the API, and Hive for storing results on the device.

## Features

### Authentication
- Splash screen that checks the saved session and sends you to Home or Login
- Login with email and password validation (email format, password of 8+ characters with at least one capital letter and one digit)
- Register with username, first name, last name, email, password + confirmation, and an Egyptian mobile number
- "Remember me": the token is written to secure storage only when it is checked, otherwise it lives in memory for the session
- Forgot password flow in three steps: email, verification code, new password
- A Dio interceptor attaches the saved token to every request
- Logout from the profile screen clears the stored token

### Subjects
- Home screen lists subjects from the API, 10 per page, with load more
- Search field that filters the loaded subjects by name

### Exams
- Subject screen lists the exams of the selected subject
- Start exam screen with the exam title, the number of questions and a start button
- One question per screen, single choice and multiple choice answers
- Countdown timer per exam, with automatic submission when it reaches zero
- Progress bar, next and back navigation, and a confirmation dialog before leaving an exam
- Answers are submitted to the API for checking; if that call fails the score is calculated on the device from the questions already loaded

### Score
- Score ring with the percentage, plus correct and incorrect counts
- "Show results" opens the full answer review for that attempt
- "Start again" restarts the same exam

### Results
- Every finished exam is saved locally with Hive, in a box per user
- Results list grouped by subject and sorted newest first
- Answers screen shows each question with the options, the answer you picked, the correct answer, and a flag on questions you skipped

### Profile
- View and edit your profile (username, first name, last name, email, phone), with the save button enabled only when something changed
- Change password screen
- Logout

## Tech stack

| Purpose | Package |
|---|---|
| State management | `flutter_bloc`, `bloc`, `equatable` |
| Dependency injection | `get_it`, `injectable` |
| Networking | `dio`, `retrofit`, `pretty_dio_logger` |
| Models and code generation | `freezed`, `json_annotation`, `build_runner` |
| Local storage | `hive_ce`, `hive_ce_flutter` |
| Secure storage | `flutter_secure_storage` |
| Routing | `go_router` |
| UI extras | `shimmer`, `cupertino_icons` |
| Logging | `logger` |

## Architecture

Clean Architecture, one folder per feature. Each feature is split into `api` (Retrofit client and data source), `data` (models and repository implementations), `domain` (entities, repository contracts, use cases) and `presentation` (Cubit, screens, widgets).

```
lib/
  config/
    base_response/    BaseResponse with success and error variants
    base_state/       shared loading / data / error state
    di/               get_it + injectable setup
    dio/              Dio module and the auth interceptor
    entities/         shared entities
    models/           shared models
    regex/            form validation rules
    routing/          go_router routes and typed route arguments
  core/
    constants/        endpoints, colors, UI strings, image paths
    nav_bar/          bottom navigation shell
    storage/          token storage
    theme/            app theme
    utils/            safeCall helper
  features/
    auth/             api / data / domain / presentation
    home/
      subject/        subjects list
      subject_exams/  exams of one subject
      start_exam/     instructions screen
      questions/      exam questions, exam cubit, score screen
      Results/        results and answers
    profile/
    profile/change_password/
```

## What I built on this team

This repo has three contributors. My part, by commit:

- Project skeleton and shared setup: folder structure, UI strings, image paths, API endpoint constants, and the Retrofit, get_it and injectable wiring
- Auth models and domain layer (user and auth response models, repository contract, use cases), plus the login and register validation rules in `config/regex`
- "Remember me" and token handling: secure storage, the Dio auth interceptor that attaches the token to requests, and the register to login navigation
- `core/utils/safe_call.dart`, a single try/catch wrapper that returns a `BaseResponse`, adopted by the auth and home data sources
- Exam questions feature: data and domain layers, `ExamCubit` (timer, answer selection, scoring, restart), the exam screen UI, the timeout dialog, the score screen and the restart flow
- Results feature: domain layer, data layer with Hive CE local storage in a per-user box, the results and answers screens with their cubit and routing, and highlighting skipped questions in the answer review
- Resolving merge conflicts in the router and pubspec at integration points

## Getting started

Requirements: Dart 3.13 or newer (the SDK constraint in `pubspec.yaml`), and an account on the exam API.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

`build_runner` is required: freezed, json_serializable, retrofit, injectable and hive all generate code, and the generated files are part of the build.

The app talks to `https://exam.elevateegy.com/api/v1/`, set in `lib/core/constants/app_endpoints.dart`.

## API endpoints used

| Method | Endpoint | Used for |
|---|---|---|
| POST | `auth/signup` | Create an account |
| POST | `auth/signin` | Sign in and receive a token |
| POST | `auth/forgotPassword` | Request a reset code |
| POST | `auth/verifyResetCode` | Verify the reset code |
| PUT | `auth/resetPassword` | Set a new password |
| GET | `auth/profileData` | Load the signed-in user |
| PUT | `auth/editProfile` | Update profile data |
| PATCH | `auth/changePassword` | Change password |
| GET | `auth/logout` | End the session |
| GET | `subjects` | List subjects (query: `page`, `limit`) |
| GET | `exams` | List the exams of a subject (query: `subject`) |
| GET | `questions` | Load the questions of an exam |
| POST | `questions/check` | Submit answers and get the score |

## Screenshots

> Add your screenshots here. Suggested set, one image each:

- Login
- Register
- Forgot password and verification code
- Home, subjects list
- Subject exams
- Start exam, instructions
- Exam question with timer
- Time out dialog
- Score
- Results list
- Answers review
- Profile and change password

## Notes

- The four instruction lines on the start exam screen are placeholder text ("Lorem ipsum dolor sit amet consectetur.") in `start_exam_screen.dart`. The screen shows the exam title and question count, but not the exam duration.
- The results tab reads from local storage only. A remote history endpoint (`questions/history`) exists in the data layer, but the results screen does not call it.
- The exam score falls back to a local calculation when the check-answers request fails, so an attempt is never lost.
m_1-README-2aadd22a.md…]()
