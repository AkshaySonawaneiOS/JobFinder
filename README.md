# JobFinder

A simple iOS application for browsing and searching job listings. The app allows users to view available jobs, search by job title or company name, and view detailed information for a selected job.

## Setup Instructions

### Requirements
- Xcode 16+
- iOS 17+
- Swift 6

### Run the Project
1. Clone or download the project.
2. Open `JobFinder.xcodeproj`.
3. Select an iPhone simulator.
4. Build and run the application (`⌘ + R`).

### Run Unit Tests
- Execute all tests using `⌘ + U`.

---

## Architecture

The application follows the **MVVM (Model-View-ViewModel)** architecture pattern.

### Components

**View**
- Responsible for UI rendering and user interaction.
- Communicates with the ViewModel through protocols and delegates.

**ViewModel**
- Contains business logic.
- Handles job fetching, search functionality, and screen state updates.
- Communicates results back to the View using output protocols.

**Service Layer**
- Responsible for data retrieval.
- Currently loads and decodes job data from a local JSON file.
- Designed to be easily replaceable with a remote API implementation.

**Model**
- Represents job-related data structures used throughout the application.

### Additional Practices
- Dependency Injection
- Protocol-Oriented Design
- Async/Await for asynchronous operations
- Unit Testing for business logic

---

## Assumptions

- Job data is loaded from a local JSON file for demonstration purposes.
- Search functionality supports both job title and company name.
- Company logos are loaded from provided image URLs.
- Loading and empty-state screens are included to improve user experience.
- Network layer abstraction is retained even though the current data source is local.

---

## Design Notes

- The application logo was created by me using Canva specifically for this assignment.
- UI inspiration was gathered from Dribbble and publicly available mobile job-search interfaces, while keeping the final implementation simple and suitable for the assignment scope.

---

## Testing

Unit tests are included for core business logic, including:
- Job fetching
- Search functionality
- Success and failure scenarios

The focus of test coverage is on the ViewModel and Service layer.
