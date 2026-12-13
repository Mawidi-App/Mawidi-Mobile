# Product Backlog: Mawidi

**Team:** Code for Hope  
**Product Owner:** Israa Hamdi Lubbad  
**Scrum Master:** Sondos Mazen Fatooh

## User Types

- **Patient (Primary):** Finds doctors, books appointments remotely, manages bookings and receives updates.
- **Clinic Staff (Primary):** Manages doctors, availability, bookings and daily queues.

- **Platform Admin (Secondary):** Manages clinic accounts and access permissions, and views aggregate platform statistics.

## Backlog Summary

- Total User Stories: 22
- Must-Have: 15
- Should-Have: 4
- Nice-to-Have: 3
- Total Estimated Points: 101
- Mobile: 11 stories / 54 points
- Web: 11 stories / 47 points

## Must-Have Stories (Priority 1)

### Authentication & User Management

### User Story #1: Patient Registration

**As a** new patient  
**I want to** create an account  
**So that** I can access appointment booking services.

**Priority:** Must-Have  
**Estimated Points:** 5  
**Sprint:** 1  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given I am on the registration page, when I submit valid account details, then my account is created and I receive confirmation.
2. Given I enter an invalid email or a password that fails the configured password policy, when I submit the form, then I see a validation error and no account is created.
3. Given an account already exists for my email, when I attempt registration, then I receive a safe error message and can navigate to sign-in or account recovery.

**Dependencies:** Firebase project configuration.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #2: Secure Login

**As a** registered patient  
**I want to** securely sign in to my account  
**So that** I can access my profile and manage my medical appointments.

**Priority:** Must-Have  
**Estimated Points:** 3  
**Sprint:** 1  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given I have a registered account, when I enter valid credentials, then I should be logged in successfully.
2. Given I enter incorrect credentials, when I attempt to log in, then a safe error message should appear.
3. Given I am logged in, when I choose to log out, then my session should end securely.
4. Given I am signed in as a patient, when I request protected clinic data, then access is denied.

**Dependencies:** US01.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #19: Secure Clinic Login

**As a** clinic manager  
**I want to** securely log in to the web dashboard  
**So that** I can access and manage my clinic's medical services and appointments.

**Priority:** Must-Have  
**Estimated Points:** 3  
**Sprint:** 1  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given I have an authorized clinic account, when I enter valid credentials, then I should be logged in to the clinic dashboard successfully.
2. Given I enter incorrect credentials, when I attempt to log in, then an appropriate error message should appear.
3. Given I have a patient account, when I attempt to access the clinic dashboard, then the system should deny access.
4. Given I am logged in, when I select Logout, then my session should end securely.
5. Given I am a clinic manager, when I request another clinic's private booking data, then access is denied.

6. Given I am a clinic manager, when I attempt to access the platform admin dashboard, then access is denied.

**Technical Notes:** Use Flutter Web, Firebase Authentication and role-based access control. Share authentication components with US20 and route users according to verified roles. Enforce access server-side.

**Dependencies:** Firebase configuration, shared authentication components with US20, and an authorized test clinic account for Sprint 1.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #20: Platform Admin Login

**As a** platform administrator  
**I want to** securely log in to the admin dashboard  
**So that** I can manage clinic accounts and platform access permissions.

**Priority:** Must-Have  
**Estimated Points:** 3  
**Sprint:** 1  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given I have an authorized platform admin account, when I enter valid credentials, then I am redirected to the admin dashboard.
2. Given I enter invalid credentials, when I attempt login, then a safe error message appears.
3. Given I am a patient or clinic manager, when I request admin access, then access is denied.
4. Given I am logged in as an admin, when I select Logout, then my session ends securely.

**Technical Notes:** Use Flutter Web, Firebase Authentication, shared authentication components with US19, trusted role verification and Firebase Security Rules.

**Dependencies:** Firebase configuration and secure initial admin account setup; shared authentication components with US19.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #3: Manage Clinic Profile

**As a** clinic manager  
**I want to** view and update my own clinic profile  
**So that** patients can access accurate clinic details and medical services.

**Priority:** Must-Have  
**Estimated Points:** 5  
**Sprint:** 2  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given I am logged in to the clinic dashboard, when I open the clinic profile page, then I should be able to view my clinic information.
2. Given I enter valid clinic information, when I save the changes, then the updated information should be stored successfully.
3. Given I update the clinic location, contact information or services, when I save the changes, then the updated information should be available to patients.
4. Given I enter invalid or incomplete information, when I submit the form, then an appropriate validation message should appear.

5. Given I am a clinic manager, when I attempt to modify another clinic profile or account permissions, then access is denied.

**Technical Notes:** Restrict updates to the manager’s own clinic profile; only platform admins may create clinic accounts or change access permissions.

**Dependencies:** US19, US21, Firebase project configuration.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #21: Create and Manage Clinic Accounts

**As a** platform administrator  
**I want to** create, view, update, activate and deactivate clinic accounts  
**So that** only authorized clinics can use Mawidi.

**Priority:** Must-Have  
**Estimated Points:** 5  
**Sprint:** 2  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given I am an authorized admin, when I open clinic management, then registered clinics and account statuses appear.
2. Given I enter valid clinic and manager information, when I submit the form, then the clinic and authorized manager account are created.
3. Given a clinic exists, when I update its account information, then changes are saved.
4. Given a clinic is active, when I deactivate it, then protected clinic access is denied.
5. Given a clinic is inactive, when I reactivate it, then authorized access is restored.
6. Given invalid or duplicate information, when I submit it, then creation is rejected with an appropriate message.
7. Given an unauthorized user requests account management, when the request is processed, then access is denied.

**Technical Notes:** Use Flutter Web, Firestore, Firebase Authentication, Cloud Functions and Firebase Admin SDK for privileged operations. Preserve existing bookings on deactivation.

**Dependencies:** US20; Firebase Authentication, Firestore and Cloud Functions configuration.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### Core Functionality

### User Story #4: Manage Doctor Profiles

**As a** clinic staff member  
**I want to** manage doctor profiles, specialties and consultation fees  
**So that** patients can see accurate information.

**Priority:** Must-Have  
**Estimated Points:** 5  
**Sprint:** 2  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given I am logged in to the clinic dashboard, when I enter valid doctor information, then a new profile is created.
2. Given a profile exists, when I update its information, then the changes are saved and displayed to patients.
3. Given a doctor is unavailable, when I deactivate the profile, then new bookings are prevented.
4. Given information is invalid or incomplete, when I submit the form, then a validation message appears.

**Dependencies:** US03.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #5: Manage Appointment Availability

**As a** clinic staff member  
**I want to** define available appointment slots and working hours  
**So that** patients can book suitable times without overcrowding the clinic.

**Priority:** Must-Have  
**Estimated Points:** 5  
**Sprint:** 2  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given I manage a doctor in my clinic, when I save valid working hours and slots, then the new availability becomes visible to patients.
2. Given a proposed slot overlaps an existing slot for that doctor, when I try to save it, then the system rejects the conflict.
3. Given a slot has an active booking, when I try to remove it, then the system requires the booking to be resolved before removal.
4. Given a day is marked unavailable, when patients search for appointments on that day, then no new bookable slots appear.

**Dependencies:** US03, US04.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #6: Search for Doctors

**As a** patient  
**I want to** search for doctors by name or specialty  
**So that** I can find suitable medical care without repeated calls.

**Priority:** Must-Have  
**Estimated Points:** 3  
**Sprint:** 3  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given doctors are listed, when I select a specialty, then matching doctors are displayed.
2. Given I enter a doctor's name, when I search, then matching results are shown.
3. Given I open a doctor profile, when the information loads, then I can view the clinic location, consultation fee and available appointments.
4. Given no doctors match my search, when the search completes, then an empty-state message is displayed.

**Dependencies:** US04, US05.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #7: Book an Appointment

**As a** patient  
**I want to** reserve an available appointment slot remotely  
**So that** I can avoid unnecessary travel and long waiting queues.

**Priority:** Must-Have  
**Estimated Points:** 8  
**Sprint:** 3  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given I am signed in and a future slot is available, when I submit a booking request, then one reservation is created and its status is displayed.
2. Given a slot is no longer available, when I attempt to book it, then the request is rejected and I can choose another slot.
3. Given two patients request the same doctor and slot concurrently, when both requests are processed, then at most one active reservation is created.
4. Given the clinic requires manual approval, when my request succeeds, then its status is Pending; if automatic confirmation is configured, its status is Confirmed.
5. Given the booking request fails, when the system reports the failure, then no duplicate reservation is created by retrying the same request.

**Technical Notes:** Use server-side validation and Firestore transactions for concurrency control.

**Dependencies:** US02, US05, US06.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #8: Confirm or Reject Booking Requests

**As a** clinic staff member  
**I want to** confirm or reject pending bookings  
**So that** my clinic can maintain an accurate appointment schedule.

**Priority:** Must-Have  
**Estimated Points:** 3  
**Sprint:** 4  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given booking requests exist, when I open the requests page, then pending requests are displayed.
2. Given a valid pending request exists, when I confirm it, then its status changes to Confirmed.
3. Given I reject a pending request, when the change is saved, then its status changes to Rejected and the reserved slot is released.
4. Given a request has already been processed, when I attempt to process it again, then duplicate processing is prevented.
5. Given a booking status changes, when the patient views the appointment, then the updated status appears.

**Dependencies:** US03, US05, US07.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #9: Manage My Appointments

**As a** patient  
**I want to** view, cancel or request changes to my bookings  
**So that** I can manage my appointments when my plans change.

**Priority:** Must-Have  
**Estimated Points:** 5  
**Sprint:** 4  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given I am signed in, when I open My Appointments, then I see only my own bookings and their statuses.
2. Given cancellation is permitted by clinic policy, when I cancel a booking, then the status changes to Cancelled and the eligible future slot is released.
3. Given I request a different appointment time, when the requested change is approved, then the new slot is reserved without a booking conflict and the previous slot is released.
4. Given cancellation or rescheduling is not permitted by clinic policy, when I attempt the action, then the system explains the restriction without changing my booking.

**Dependencies:** US07, US08.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #10: Update Daily Queue Status

**As a** clinic staff member  
**I want to** update appointment and queue statuses  
**So that** I can organize patient flow and reduce unnecessary waiting.

**Priority:** Must-Have  
**Estimated Points:** 5  
**Sprint:** 4  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given confirmed appointments exist, when I open the daily queue, then patients are displayed in appointment order.
2. Given a patient arrives, when I update the status, then it changes to Checked In.
3. Given an appointment is completed, when I update its status, then it is marked Completed.
4. Given a doctor is running late, when I record a delay, then affected appointment statuses are updated.
5. Given queue status changes, when the mobile app receives the update, then the patient sees the latest status.

**Dependencies:** US08, US14.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #11: Receive Delay and Booking Updates

**As a** patient  
**I want to** receive updates when my appointment is delayed or its status changes  
**So that** I can adjust my arrival plans.

**Priority:** Must-Have  
**Estimated Points:** 5  
**Sprint:** 4  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given I submit a booking request, when the clinic confirms or rejects it, then I receive a notification if notifications are enabled.
2. Given I have an upcoming appointment, when a delay is reported, then I receive an update if notifications are enabled.
3. Given I receive a notification, when I open it, then I can view the related appointment details.

**Dependencies:** US07, US08, US10.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #12: Receive Appointment Reminders

**As a** patient  
**I want to** receive reminders before and at my appointment time  
**So that** I do not forget my appointment.

**Priority:** Must-Have  
**Estimated Points:** 8  
**Sprint:** 4  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given I have a confirmed future appointment and notifications are enabled, when the scheduled reminder times occur, then the system attempts to send reminders one day before, two hours before and at appointment time, for times still in the future when scheduled.
2. Given my appointment is cancelled, when a pending reminder becomes due, then the reminder is not sent.
3. Given my appointment is rescheduled, when its new time is confirmed, then future reminders are updated to match the new time.
4. Given notification permission is denied, when I view my appointments, then I can still see the correct appointment details.

**Technical Notes:** Test scheduling and dispatch with Firebase services and mocks; device delivery depends on permissions and connectivity.

**Dependencies:** US07, US08, US11.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

---

## Should-Have Stories (Priority 2)

### User Story #13: Recover Password

**As a** registered patient  
**I want to** reset my forgotten password  
**So that** I can regain access to my account.

**Priority:** Should-Have  
**Estimated Points:** 3  
**Sprint:** 1  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given I forget my password, when I select Forgot Password, then the recovery screen appears.
2. Given I submit a valid recovery request, when Firebase processes it, then password recovery is initiated without disclosing account existence.
3. Given I reset my password successfully, when I sign in using the new password, then I can access my account.

**Dependencies:** US01, US02.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #14: View Daily Appointment List

**As a** clinic staff member  
**I want to** filter the daily appointment list by doctor and status  
**So that** I can find relevant bookings quickly.

**Priority:** Should-Have  
**Estimated Points:** 3  
**Sprint:** 3  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given I am logged in to the clinic dashboard, when I select a day, then appointments for that day in my clinic are displayed.
2. Given multiple doctors have appointments, when I filter by doctor or status, then matching records appear.
3. Given appointments exist, when I view the list, then patient name, doctor, time and status are displayed.
4. Given no appointments match, when the list loads, then an empty-state message appears.

**Dependencies:** US03, US04, US05, US07.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #15: View Current Appointment Status

**As a** patient  
**I want to** view the latest status of my upcoming appointment  
**So that** I can stay informed even when push notifications are unavailable.

**Priority:** Should-Have  
**Estimated Points:** 3  
**Sprint:** 4  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given I have an appointment, when I open its details, then its latest status appears.
2. Given the clinic updates my appointment, when the app receives the update, then the displayed status changes.
3. Given my appointment is cancelled or completed, when I view it, then the correct final status appears.

**Dependencies:** US07, US08, US10.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.


### User Story #22: View Platform Dashboard

**As a** platform administrator  
**I want to** view aggregate platform statistics  
**So that** I can monitor platform activity and overall performance.

**Priority:** Should-Have  
**Estimated Points:** 5  
**Sprint:** 5  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given I am an authorized admin, when I open the dashboard, then clinic, doctor, patient and appointment totals appear.
2. Given clinics have different statuses, when I view statistics, then active and inactive counts appear.
3. Given appointment records exist, when I view statistics, then confirmed, completed, cancelled and rejected counts appear.
4. Given records change, when statistics refresh, then current totals appear.
5. Given no records exist, when I open the dashboard, then zero values or empty states appear.
6. Given an unauthorized user requests statistics, when the request is processed, then access is denied.

**Technical Notes:** Use Flutter Web and aggregate Firestore queries or trusted Cloud Functions. Show summary cards and charts without unnecessary personal or medical data.

**Dependencies:** US20, US21, US01, US04, US07, US08, US10.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

---

## Nice-to-Have Stories (Priority 3)

### User Story #16: Estimated Waiting Time

**As a** patient  
**I want to** see an estimated waiting time when reliable information is available  
**So that** I can plan my arrival more effectively.

**Priority:** Nice-to-Have  
**Estimated Points:** 8  
**Sprint:** 5 (if time permits)  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given I have an active appointment and reliable queue data exists, when I view its details, then an estimated waiting time appears.
2. Given the clinic updates the queue, when the estimate is recalculated, then the updated estimate appears.
3. Given queue data is unavailable, when I view the appointment, then the app indicates that an estimate is unavailable.

**Dependencies:** US10, US15.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #17: Booking Reports

**As a** clinic manager  
**I want to** view daily booking and cancellation statistics  
**So that** I can understand appointment activity in my clinic.

**Priority:** Nice-to-Have  
**Estimated Points:** 5  
**Sprint:** 5 (if time permits)  
**Repository:** Mawidi-Web

**Acceptance Criteria:**

1. Given appointment records exist, when I open reports, then booking statistics appear.
2. Given I select a date range, when I generate a report, then only my clinic's matching appointments are included.
3. Given different appointment statuses exist, when I view the report, then totals for confirmed, completed, cancelled and rejected appointments appear.
4. Given no records match, when I generate a report, then an appropriate message appears.

**Dependencies:** US07, US08, US10.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

### User Story #18: Map Directions

**As a** patient  
**I want to** open the clinic location in a map application  
**So that** I can find the clinic easily.

**Priority:** Nice-to-Have  
**Estimated Points:** 3  
**Sprint:** 5 (if time permits)  
**Repository:** Mawidi-Mobile

**Acceptance Criteria:**

1. Given I view a clinic or doctor profile, when I select its location, then the clinic location is displayed.
2. Given valid coordinates exist, when I select Get Directions, then a map app or website opens with the destination.
3. Given location data is unavailable, when I select the location option, then an appropriate message appears.

**Dependencies:** US03, US04, US06.

**Testing Notes:** Follow TDD and the AAA pattern; test normal cases, edge cases and error conditions; use mocks for external dependencies when needed.

---

## Sprint Schedule

| Sprint | Dates | Goal | Mobile Points | Web Points |
|---|---|---|---:|---:|
| 1 | 29 Nov – 12 Dec 2026 | Authentication & Account Setup (all roles) | 11 | 6 |
| 2 | 13–26 Dec 2026 | Clinic & Doctor Management | 0 | 20 |
| 3 | 27 Dec 2026 – 9 Jan 2027 | Doctor Search & Booking | 11 | 3 |
| 4 | 10–23 Jan 2027 | Booking & Queue Management | 21 | 8 |
| 5 | 24 Jan – 6 Feb 2027 | Advanced Features & Reports | 11 | 10 |
| 6 | 7–20 Feb 2027 | Final Integration & Release | — | — |
| **Total** | | | **54** | **47** |

Each sprint lasts two weeks. Testing takes place during every sprint. Sprint 6 focuses on final integration, regression testing, bug fixes, documentation and release preparation; no new user stories are assigned to it.

## GitHub Issues

- [Mawidi-Mobile Issues](https://github.com/Mawidi-App/Mawidi-Mobile/issues)
- [Mawidi-Web Issues](https://github.com/Mawidi-App/Mawidi-Web/issues)

## Icebox (Future Considerations)

- Clinic subscription management and billing.
- Advanced queue analytics.
- Additional medical specialties after initial validation.

## Definition of Done

- [ ] All story acceptance criteria verified.
- [ ] Relevant automated tests written and passing.
- [ ] Integration and security checks completed where applicable.
- [ ] Code reviewed and merged into the main branch.
- [ ] Documentation updated where needed.
- [ ] Product Owner acceptance.
