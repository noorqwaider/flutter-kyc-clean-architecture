# Flutter KYC Clean Architecture

A Flutter-based KYC (Know Your Customer) application built using Clean Architecture principles, BLoC state management, and dependency injection.  
The project demonstrates scalable architecture for authentication, profile management, and secure user onboarding flows.

---

## Features

- User Login
- User Profile Management
- Update Profile Information
- PIN Setup for Security

---

## Architecture

This project follows **Clean Architecture** principles:

- **Presentation Layer**
    - UI Screens
    - BLoC for state management

- **Domain Layer**
    - Business logic
    - Use cases
    - Entities

- **Data Layer**
    - API services
    - Repository implementations
    - Models / DTOs

---

## Tech Stack

- Flutter
- BLoC (`flutter_bloc`)
- Dependency Injection (`get_it`, `injectable`)
- Repository Pattern
- Clean Architecture

---


This application simulates a KYC onboarding flow including authentication, profile setup, and secure PIN verification.