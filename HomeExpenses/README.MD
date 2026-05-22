# 💰 HomeExpenses — iOS Financial Tracker

A SwiftUI-based iOS application designed to manage personal finances with a strong focus on **clean architecture, data analysis, and accessibility-first UX**.

***

## 🚀 Why this project matters

This application goes beyond a simple CRUD tool.

It demonstrates the ability to:

*   Design and implement a **data-driven financial dashboard**
*   Apply **clean architecture principles in a mobile environment**
*   Build **accessible, user-friendly UI for real-world scenarios**
*   Translate business concepts (income, expenses, balance) into a **scalable domain model**

***

## ✨ Key Features

*   Track **income and expenses**
*   Monthly financial grouping
*   Real-time **balance calculation**
*   Financial summary dashboard
*   Category-based ranking analysis
*   Lightweight data visualization (monthly chart)
*   Reusable UI component system

***

## 📊 Product Perspective

The application is structured around three core user needs:

1.  **Understand financial status (Summary)**
2.  **Inspect detailed transactions (List)**
3.  **Identify spending patterns (Ranking)**

This reflects real-world financial product design principles rather than technical-first development.

***

## 🧱 Architecture

The project follows a **Clean Architecture-inspired structure**:

    HomeExpenses
    ├── Domain        → Business rules & entities
    ├── Data          → CoreData + Repositories + Mappers
    └── Presentation  → SwiftUI Views + ViewModels

### Key architectural decisions

*   Single Source of Truth via shared ViewModel
*   Repository Pattern for persistence abstraction
*   Domain layer independent from UI and storage
*   Explicit mapping from CoreData → Domain models
*   MVVM for UI separation and scalability

***

## 🖥️ Tech Stack

*   SwiftUI (Declarative UI)
*   CoreData (Persistence layer)
*   Combine (State management)
*   iOS Native APIs

***

## 🎨 UI / UX Strategy

This project emphasizes **consistency, clarity, and accessibility**.

### Design System Elements

*   Custom reusable components:
    *   `CardView` → layout consistency
    *   `BalanceBadgeView` → visual emphasis
*   Tab-based navigation (Summary / List / Ranking)
*   Floating Action Button for primary action
*   Consistent spacing and content hierarchy

### Accessibility Considerations

*   Semantic color usage (green = positive, red = negative)
*   Readable typography hierarchy
*   Screen-reader support via `accessibilityLabel`
*   Clear visual grouping using cards

***

## 📱 Screens Overview

### 🟢 Summary

*   Primary dashboard
*   Balance as key metric
*   Income vs expenses breakdown
*   Monthly trend visualization

### 🔵 List

*   Transactions grouped by month
*   Card-based structure for readability

### 🟣 Ranking

*   Category analysis
*   Highlights highest-impact spending

***

## 🧩 Reusable Components

*   `CardView`
*   `BalanceBadgeView`
*   `ExpenseRow`

These components define a minimal **design system** ensuring visual consistency across screens.

***

## 🔮 Future Improvements

*   Dark mode refinement
*   Full Dynamic Type support (accessibility)
*   Interactive charts
*   Persistent filters
*   Data export functionality
*   Unit and UI testing coverage

***

## 👨‍💻 Author

Marcelo de Carvalho Santana  
Solution Consultant III — Capgemini

***

## 📌 Key Takeaways

This project demonstrates:

*   Practical application of software architecture concepts in iOS
*   Strong attention to **user experience and accessibility**
*   Ability to evolve a simple app into a **product-oriented solution**
*   Clean, maintainable, and scalable code structure
