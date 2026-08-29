# Appointment Booking Application - Flutter Group Project

An intuitive, responsive Flutter application designed for booking and managing appointments seamlessly.

---

## 📌 Group Details

* **Group Name:** [Insert Group Name]
* **Selected Theme:** Doctor / Service Appointment Booking

### Team Members & Contributions

| Member Name | Student ID | Role / Primary Deliverable |
| :--- | :--- | :--- |
| Member 1 | [ID] | Project Architecture, Navigation, & Repository Setup |
| Member 2 | [ID] | Authentication (Login, Register, Validations) |
| Member 3 | [ID] | Home Screen, Search & Category Filters |
| Member 4 | [ID] | Service Details & Appointment Booking Flow |
| Member 5 | [ID] | My Appointments Screen (Upcoming, Completed, Cancelled) |

---

## ✨ Features

* **Authentication:** Registration with input validation, Login, and Logout flows.
* **Service Discovery:** Search doctors/services by name and filter by category or rating.
* **Interactive Booking:** Pick dates and available time slots with double-booking prevention.
* **Appointment Management:** View upcoming, completed, and cancelled appointments with cancellation dialogs.
* **Notifications Center:** Local mock notifications for booking status updates.
* **Profile Management:** View and manage user details.

---

## 📁 Architecture Layout

```text
lib/
├── core/
│   ├── constants/
│   ├── routes/
│   └── theme/
├── data/
│   ├── models/
│   ├── repositories/
│   └── services/
└── presentation/
    ├── appointment/
    ├── auth/
    ├── details/
    ├── home/
    ├── notifications/
    ├── onboarding/
    ├── profile/
    └── splash/