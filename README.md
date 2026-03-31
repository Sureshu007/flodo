# task_manager_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Task Manager App (Flutter)

## 📌 Overview

This is a Task Management application built using Flutter as part of the Flodo AI Take-Home Assignment.
The app allows users to create, manage, and track tasks with dependencies.

---

## 🚀 Features

### ✅ Core Features

* Create Task
* View Task List
* Update (Edit) Task
* Delete Task
* Task Status (To-Do, In Progress, Done)
* Due Date Selection
* Blocked Tasks (dependency logic)
* Search Tasks by Title
* Filter Tasks by Status
* Draft Saving (form data persists when navigating back)
* 2-second loading delay on save with disabled button

---

## 🔗 Task Dependency Logic

* A task can be blocked by another task
* If the blocking task is not marked as **Done**, the dependent task:

  * Appears greyed out
  * Is visually marked as blocked

---

## 🛠 Tech Stack

* Flutter (Dart)
* Stateful Widgets (for state management)
* In-memory data storage

---

## ⚠️ Note on Persistence

Currently, the app uses in-memory storage.
Data will reset on app refresh/restart.
This can be extended using Hive or SQLite for persistence.

---

## 🎯 Track Chosen

Track B – Mobile Specialist

---

## 🤖 AI Usage

AI tools like ChatGPT were used to:

* Generate initial boilerplate code
* Debug Flutter setup issues
* Improve UI and logic implementation

Manual verification and modifications were done to ensure correctness.

---

## ▶️ How to Run

1. Install Flutter SDK
2. Clone this repository
3. Run the following commands:

```bash
flutter pub get
flutter run
```

---

## 🎥 Demo

A demo video showcasing the app functionality is included in the submission.

---

## 🙌 Summary

This project demonstrates:

* Clean UI implementation
* Functional state management
* Logical handling of task dependencies
* Complete CRUD operations

---
# Suresh-B
