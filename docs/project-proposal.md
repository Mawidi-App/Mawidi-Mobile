# Project Proposal: Mawidi | Medical Appointment Booking Platform

## 1. Project Overview

Mawidi is a digital platform designed to reduce long waiting queues and overcrowding in private clinics and medical centers through electronic appointment booking and management. Patients can search for doctors, view consultation fees and available appointments, book remotely, and receive reminders and delay updates. A web dashboard helps clinic staff organize appointments and queues, with a separate administration section for managing clinic accounts and permissions.

## 2. Problem Statement

Patients may need to call or visit several private clinics to learn consultation fees and available times. Manual booking through calls, messages, or paper schedules can cause repeated inquiries, scheduling conflicts, and long waits. Patients may spend several hours waiting in crowded clinic waiting rooms before seeing a doctor, without knowing when their turn will come. This wastes time, causes physical fatigue and frustration, and disrupts their daily commitments. Clinic staff need a shared, up-to-date schedule to manage appointments and cancellations. Mawidi aims to reduce these difficulties; the extent of the problem will be validated with patients and clinic staff.

## 3. Target Users

**Primary User Type 1:** Patients
- Description: People who want to book appointments at clinics and medical centers or inquire about doctors, medical services, and available appointments.
- Goals: Find a doctor, compare fees, book a suitable appointment, and receive updates.
- Pain Points: Repeated calls, unclear availability, and long waiting times.

**Primary User Type 2:** Clinic Staff
- Description: Receptionists and clinic managers.
- Goals: Manage doctors, schedules, bookings, and daily queues in one place.
- Pain Points: Manual records, repeated inquiries, and booking conflicts.

**Secondary User Type 3:** Platform Admin
- Description: Authorized platform administrator.
- Goals: Manage clinic accounts and access permissions.

## 4. Core Features (Must-Have for MVP)

1. **Account and Access**
   - Description: Patients register and sign in; clinic staff and platform admins access role-specific dashboards.
   - User Benefit: Secure, role-based access.
2. **Doctor Discovery**
   - Description: Search by specialty or doctor and view clinic location, fees, and available slots.
   - User Benefit: Find suitable care without repeated calls.
3. **Appointment Booking**
   - Description: Choose an available slot, submit a booking request, and receive confirmation.
   - User Benefit: Book remotely and avoid duplicate reservations.
4. **Clinic Scheduling**
   - Description: Staff manage doctors, fees, working hours, holidays, booking requests, and daily queue status.
   - User Benefit: Keep availability current and organize daily work.
5. **Appointment Management**
   - Description: Patients view, cancel, or request changes to bookings; staff manage changes and notify patients of delays.
   - User Benefit: Keep both parties informed and reduce unnecessary waiting.
6. **Notifications and Reminders**
   - Description: Notify patients of booking status and remind them one day before, two hours before, and at appointment time.
   - User Benefit: Reduce forgotten appointments.

## 5. Additional Features (Nice-to-Have)

1. **Estimated Waiting Time** - Show an estimated waiting time if reliable scheduling data is available.
2. **Booking Reports** - Show simple daily booking and cancellation statistics.
3. **Map Directions** - Open the clinic location in a map application.

These features will be implemented if time permits.

## 6. Technical Stack

**Frontend:**
- Framework: Flutter / Dart for the patient mobile app; Flutter Web for the clinic and admin dashboards.
- Styling: Flutter widgets and responsive layouts.
- Additional Libraries: FlutterFire packages for Firebase integration.

**Backend:**
- Framework: Firebase Cloud Functions.
- API: Firebase SDKs and Cloud Functions API.
- Authentication: Firebase Authentication with role-based authorization and Firestore Security Rules.

**Database:**
- DBMS: Cloud Firestore.
- ORM: Not applicable; Firestore SDK for document-based data access.

**Development Tools:**
- Version Control: Git/GitHub (Mawidi-Mobile and Mawidi-Web repositories).
- Project Management: GitHub Projects (one shared board).
- Testing: flutter_test, integration_test, Firebase Emulator Suite; TDD and mocks.
- CI/CD: GitHub Actions.

## 7. System Architecture

```text
Patients -> Flutter Mobile (Mawidi-Mobile) ----+
                                             |
Clinic Staff / Admin -> Flutter Web ---------+
                       (Mawidi-Web)           |
                                             v
                      Firebase SDK / Cloud Functions API
                                             |
                                             v
                              Shared Firebase Project
                      Authentication / Cloud Firestore
                                             |
                              Cloud Scheduler / FCM
```

Both applications use one Firebase project. Server-side authorization, Firestore Security Rules, and atomic transactions protect data and prevent double booking. Staff update appointment and queue status, and patients receive updated schedules and alerts. Cloud Scheduler and Firebase Cloud Messaging support reminders, subject to service cost verification. Only essential contact and appointment data are stored; medical records and online payments are outside the MVP.

GitHub organization: https://github.com/Mawidi-App/

Mobile repository: https://github.com/Mawidi-App/Mawidi-Mobile

Web repository: https://github.com/Mawidi-App/Mawidi-Web

## 8. Project Timeline

**Sprint 1 (Week 3-4):** Set up both repositories, shared project board, wireframes, data model, authentication and roles; test sign-in.

**Sprint 2 (Week 5-6):** Build clinic and basic admin dashboards, doctor profiles, specialties, fees and working hours; test permissions.

**Sprint 3 (Week 7-8):** Build patient search, availability, booking requests and conflict prevention; test simultaneous bookings.

**Sprint 4 (Week 9-10):** Build confirmation, cancellation, rescheduling, queue status, delay alerts and reminders; test status transitions.

**Sprint 5 (Week 11-12):** Integrate and test workflows; add optional waiting estimates, reports or maps if time permits.

**Sprint 6 (Week 13-14):** Final regression and security testing, bug fixes, documentation, demo and presentation.

## 9. Success Criteria

The project will be considered successful if:
- [ ] All core features are implemented and working
- [ ] Users can complete primary workflows without errors
- [ ] Code is well-documented and maintainable
- [ ] Test coverage is at least 70%
- [ ] Application is responsive and user-friendly
- [ ] Security best practices are followed
- [ ] Concurrent requests cannot reserve the same doctor and time slot twice
- [ ] Patients can book, receive confirmation and manage appointments; reminders are tested

## 10. Risks and Mitigation

**Risk 1:** Clinic staff fail to update availability.

**Mitigation:** Validate workflows with staff and make schedule updates simple.

**Risk 2:** Duplicate or conflicting bookings.

**Mitigation:** Use atomic transactions and concurrency tests.

**Risk 3:** Limited team time or skill gaps.

**Mitigation:** Divide sprint tasks, review code, cross-train team members, and defer optional features.

**Risk 4:** Privacy or notification failures.

**Mitigation:** Restrict access, minimize data, and test security rules and reminder delivery.

## 11. Team Roles and Responsibilities

**Israa Hamdi Lubbad - Product Owner:**
- Manages product backlog.
- Defines priorities.
- Accepts completed work.

**Sondos Mazen Fatooh - Scrum Master:**
- Facilitates Scrum ceremonies.
- Removes blockers.
- Tracks progress.

**Sondos Mazen Fatooh - Mobile Developer:**
- Develops the Flutter mobile application.
- Integrates Firebase services.
- Contributes to web development and writes tests.

**Israa Hamdi Lubbad - Web Developer:**
- Develops the clinic and admin dashboards using Flutter Web.
- Integrates Firebase services.
- Contributes to mobile development and writes tests.

Note: All members contribute to all areas; these are primary focuses. Both members collaborate on Firebase integration, database management, authentication, security rules, notifications, testing, and code reviews throughout all sprints.

## 12. Deliverables

- Working patient mobile application and clinic/admin web dashboards
- Source code on GitHub
- Documentation (README, API docs, user guide)
- Test suite and test results
- Presentation slides
- Demo video

---

**Approved by Team:** Code for Hope
- Israa Hamdi Lubbad - 26-11-2026
- Sondos Mazen Fatooh - 26-11-2026

**Instructor Approval:** ________________ Date: _______
