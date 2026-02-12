# Mobile Complaint Application

This is a Flutter application for registering and tracking complaints.

## Getting Started

### Prerequisites
- Flutter SDK installed and added to PATH.

### Installation

1.  Navigate to the project directory:
    ```bash
    cd mobile_app
    ```

2.  Initialize the project platform folders (Android, iOS, etc.) if missing:
    ```bash
    flutter create .
    ```

3.  Install dependencies:
    ```bash
    flutter pub get
    ```

4.  Run the application:
    ```bash
    flutter run
    ```

## Project Structure

- `lib/main.dart`: Entry point of the application.
- `lib/models/`: Data models (Complaint, User).
- `lib/services/`: Services for API and Database interactions (currently mocked).
- `lib/screens/`: UI screens for Login, Dashboard, Complaint Submission, Details, and Profile.

## Features implemented (Stubs)

- **Login**: Mock authentication flow.
- **Dashboard**: Lists complaints from a mocked API service.
- **Create Complaint**: Form to submit new complaints.
- **Details**: View complaint details.
- **Profile**: User profile placeholder.
