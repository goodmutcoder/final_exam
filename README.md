# Smart Vision Journal

Smart Vision Journal is an offline-first Flutter note-taking app that lets users capture or select an image, extract text, summarize content with AI, generate quizzes, organize notes with tags, and review saved notes later.

## Project Overview

This project was developed for **Practical Exam #2: Enterprise Flutter Application Development**. The app follows the **Smart Vision Journal** sample idea from the assignment by allowing users to capture notes from documents, slides, and whiteboards, process them with OCR and AI, and store them for later access.

## Features

- Capture/select an image for note creation
- OCR text extraction
  - Native path uses **Google ML Kit**
  - Web/macOS fallback uses **Gemini Vision**
- AI summarization using **Gemini**
- AI quiz generation using **Gemini**
- Local note storage
- Search and filtering
- Tags for note organization
- Dashboard cards for note statistics
- Dark mode and persisted settings
- PDF export
- Add/edit note form validation
- Basic animations and routed navigation

## Architecture

The app uses a layered structure based on **Clean Architecture** principles:

- **Presentation layer**
  - Flutter UI
  - Riverpod providers/state management
  - Routed pages and widgets
- **Domain layer**
  - Entities
  - Repository contracts
  - Use cases
- **Data layer**
  - Local data source
  - Remote data source
  - Repository implementation
  - JSON-serializable models

## Main Technologies Used

- **Flutter**
- **Riverpod** for state management
- **get_it** for dependency injection
- **dartz** for functional error handling
- **dio** for API networking and interceptors
- **json_serializable** for JSON mapping
- **SharedPreferences** for persisted settings
- **Hive** for AI response caching
- **Drift** local database code path
- **Google ML Kit** for on-device text recognition
- **Gemini API** for:
  - text summarization
  - quiz generation
  - image OCR fallback / vision-based extraction
- **auto_route** for navigation
- **pdf / printing** for export

## How the App Works

1. The user creates a new note.
2. The user selects an image or enters text manually.
3. OCR extracts text from the image.
4. The app can summarize the extracted text with AI.
5. The app can generate quiz questions from the extracted text.
6. The note can be tagged and saved.
7. Saved notes can be searched, filtered, and reopened later.

## Assignment Requirement Mapping

### Architecture and State Management
- Clean architecture / layered structure
- Dependency injection with `get_it`
- Riverpod state management
- Repository pattern
- Functional error handling with `dartz`

### Offline-First and Local Storage
- SharedPreferences for settings persistence
- Hive for caching AI summaries/responses
- Local note persistence implemented for app use and browser-safe demo flow

### Networking and API
- Dio client with interceptor setup
- Remote AI summarization with **Gemini**
- Remote AI quiz generation with **Gemini**
- Remote OCR fallback with **Gemini Vision**
- JSON serialization with `json_serializable`

### AI and Machine Learning
- Google ML Kit integration for native OCR
- Cloud LLM integration through **Gemini**
- AI summary generation
- AI quiz generation

### UI, UX, and Routing
- `auto_route` navigation
- Add/edit note form with validation
- Search and filters
- Dashboard/stat cards
- Animation support

### Testing
- Unit/widget tests included
- Integration test scaffold included

## Running the Project

### 1. Install dependencies

```bash
flutter pub get