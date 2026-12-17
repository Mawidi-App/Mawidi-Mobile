# Sprint 2 Planning

## 1. Sprint Information

**Project:** Mawidi – Medical Appointment Booking Platform  
**Team:** Code for Hope  
**Sprint Number:** 2  
**Duration:** Two weeks  
**Planning Meeting Date:** December 15, 2026  
**Attendees:** Israa Hamdi Lubbad, Sondos Mazen Fatooh  
**Start Date:** December 13, 2026  
**End Date:** December 26, 2026  
**Team Size:** Two members  
**Total Selected Story Points:** 20 points (20 Web, 0 Mobile).

**Sprint Planning Decisions:**

During the meeting, Israa and Sondos reviewed the Product Backlog, discussed User Story priorities and dependencies, estimated the required effort, and agreed on the Sprint 2 Goal and the distribution of tasks and responsibilities.

---

## 2. Sprint Goal

Enable clinic management through the web dashboard, including creating and managing clinic accounts, updating clinic profiles, managing doctor profiles, and setting appointment availability using Firebase services.

---

## 3. Selected User Stories

### User Story 21: Create and Manage Clinic Accounts

**Estimated Points:** 5 points  
**Assigned To:** Israa Hamdi Lubbad  
**Priority:** Must-Have  
**Repository:** Mawidi-Web

**Description:**

As a platform administrator,  
I want to create, view, update, activate, and deactivate clinic accounts,  
So that I can ensure that only authorized clinics can use the Mawidi platform.

**Tasks:**

- [ ] Design the clinic management dashboard.
- [ ] Display registered clinics and their account statuses.
- [ ] Implement clinic account creation and updating.
- [ ] Implement account activation and deactivation.
- [ ] Connect the system to Firebase Authentication and Firestore.
- [ ] Implement secure administrative operations using Cloud Functions.
- [ ] Test access permissions and account management.

**Acceptance Criteria:**

1. An authorized platform administrator can view registered clinics and their account statuses.
2. The administrator can create clinic records and accounts for authorized clinic managers.
3. The administrator can update clinic account information.
4. Deactivated clinics cannot access protected services.
5. Inactive clinic accounts can be reactivated.
6. Invalid or duplicate information is rejected.
7. Unauthorized users cannot manage clinic accounts.

**Dependencies:** User Story US20.

---

### User Story 03: Manage Clinic Profile

**Estimated Points:** 5 points  
**Assigned To:** Israa Hamdi Lubbad  
**Priority:** Must-Have  
**Repository:** Mawidi-Web

**Description:**

As a clinic manager,  
I want to view and update my clinic profile,  
So that patients can access accurate information about the clinic and its medical services.

**Tasks:**

- [ ] Design the clinic profile page.
- [ ] Display clinic information.
- [ ] Implement editing and updating clinic information.
- [ ] Add validation for clinic information.
- [ ] Save updated information in Firestore.
- [ ] Restrict access so that each manager can manage only their own clinic.
- [ ] Test profile updates and access permissions.

**Acceptance Criteria:**

1. A clinic manager can view their clinic information.
2. Valid changes are saved successfully.
3. Updated location, contact details, and service information become available to patients.
4. Validation messages are displayed when invalid or incomplete information is entered.
5. A clinic manager cannot modify another clinic's data or account permissions.

**Dependencies:** US19, US21, and Firebase setup.

---

### User Story 04: Manage Doctor Profiles

**Estimated Points:** 5 points  
**Assigned To:** Sondos Mazen Fatooh  
**Priority:** Must-Have  
**Repository:** Mawidi-Web

**Description:**

As a clinic staff member,  
I want to manage doctor profiles, specialties, and consultation fees,  
So that patients can view accurate information about doctors.

**Tasks:**

- [ ] Design the doctor management interface.
- [ ] Implement adding new doctor profiles.
- [ ] Implement editing doctor information.
- [ ] Add doctor specialties and consultation fees.
- [ ] Implement activation and deactivation of doctor profiles.
- [ ] Connect doctor data to the Firestore database.
- [ ] Add validation for entered data.
- [ ] Test doctor profile management.

**Acceptance Criteria:**

1. Clinic staff can create new doctor profiles.
2. Existing doctor profile information can be updated.
3. Updated information is displayed to patients.
4. Patients cannot book new appointments with doctors whose profiles have been deactivated.
5. Validation messages are displayed when invalid or incomplete information is entered.

**Dependencies:** US03.

---

### User Story 05: Manage Appointment Availability

**Estimated Points:** 5 points  
**Assigned To:** Sondos Mazen Fatooh  
**Priority:** Must-Have  
**Repository:** Mawidi-Web

**Description:**

As a clinic staff member,  
I want to set working hours and available appointment time slots,  
So that patients can choose suitable appointment times without causing congestion at the clinic.

**Tasks:**

- [ ] Design the appointment availability management interface.
- [ ] Implement setting doctors' working hours.
- [ ] Add available appointment time slots.
- [ ] Save appointment availability information in Firestore.
- [ ] Prevent overlapping appointment time slots for the same doctor.
- [ ] Prevent deletion of time slots containing active bookings before the booking is handled.
- [ ] Handle non-working days.
- [ ] Test appointment availability and data validation.

**Acceptance Criteria:**

1. Correct working hours and time slots are displayed to patients after they are saved.
2. The system rejects overlapping time slots for the same doctor.
3. A time slot containing an active booking cannot be deleted until the booking is handled.
4. Bookable time slots are not displayed on days marked as unavailable.

**Dependencies:** US03 and US04.

---

## 4. Definition of Done

A User Story is considered complete when the following conditions are met:

- [ ] All required tasks are completed.
- [ ] All acceptance criteria are satisfied.
- [ ] Flutter and Dart coding standards are followed.
- [ ] Unit and Widget Tests are written and pass.
- [ ] Test coverage is at least 70%.
- [ ] Integration and security tests pass.
- [ ] Code is reviewed by at least one team member.
- [ ] The Pull Request is approved.
- [ ] Changes are merged into the develop branch through an approved Pull Request.
- [ ] The User Story is manually tested and accepted by the Product Owner.
- [ ] No critical bugs remain.
- [ ] Documentation is updated when necessary.

---

## 5. Sprint Schedule

### Week 1 (December 13–19, 2026)

**Sunday, December 13:**
- Start Sprint 2.
- Review the selected User Stories and their dependencies.

**Tuesday, December 15:**
- Hold the Sprint Planning Meeting.
- Attendees: Israa Hamdi Lubbad and Sondos Mazen Fatooh.
- Agree on the Sprint Goal and selected User Stories.
- Confirm task assignments and priorities.

**Wednesday, December 16:**
- Start User Story US21: Manage Clinic Accounts.
- Set up the required Firebase services.
- Begin designing the clinic management dashboard.

**Friday, December 18:**
- Continue implementing US21.
- Test clinic account creation and access permissions.
- Start User Story US03: Manage Clinic Profile.

**Saturday, December 19:**
- Continue implementing clinic profile management.
- Review progress and address blockers.

### Week 2 (December 20–26, 2026)

**Sunday, December 20:**
- Continue implementing US03.
- Test clinic profile updates and access restrictions.

**Monday, December 21:**
- Start User Story US04: Manage Doctor Profiles.
- Implement doctor profiles and specialties.

**Wednesday, December 23:**
- Continue implementing US04.
- Start User Story US05: Manage Appointment Availability.
- Connect doctor data to available appointments.

**Friday, December 25:**
- Complete the remaining development tasks.
- Perform integration testing and fix bugs.
- Review acceptance criteria.

**Saturday, December 26:**
- Perform final testing and code review.
- Prepare for the Sprint Review.
- Hold the Sprint Review meeting.
- Hold the Sprint Retrospective meeting.
- Identify priorities for Sprint 3.

---

## 6. Daily Standup Schedule

**Time:** 7:00 PM.  
**Days:** Monday, Wednesday, and Friday.  
**Duration:** 15 minutes maximum.  
**Location:** WhatsApp group or an online meeting.

Each team member answers the following questions:

1. What tasks have I completed since the last meeting?
2. What tasks will I work on next?
3. Are there any blockers or do I need assistance?

---

## 7. Sprint Review Plan

**Date and Time:** Saturday, December 26, 2026.  
**Attendees:** Israa, Sondos

**Meeting Agenda:**

1. Review the Sprint Goal – Scrum Master (5 minutes).
2. Demonstrate completed features – Developers (30 minutes):
   - US21: Manage Clinic Accounts.
   - US03: Manage Clinic Profile.
   - US04: Manage Doctor Profiles.
   - US05: Manage Appointment Availability.
3. Review incomplete tasks and test results (5 minutes).
4. Receive the instructor's feedback (15 minutes).
5. Discuss priorities for the next Sprint (5 minutes).

---

## 8. Sprint Retrospective Plan

**Date and Time:** After the Sprint Review meeting on December 26, 2026.  
**Attendees:** Team members only.  
**Duration:** 45 minutes.

**Discussion Topics:**

1. What went well?
2. What did not go well?
3. What should be improved?
4. Identify improvement actions for Sprint 3.

---

## 9. Risks and Mitigation

**Risk 1: Firebase integration issues.**

Mitigation:
- Test Firebase configuration early and verify the database connection.

**Risk 2: Unauthorized access to clinic data.**

Mitigation:
- Apply Role-Based Access Control (RBAC) and test Firestore security rules.

**Risk 3: Dependencies between User Stories.**

Mitigation:
- Complete the basic clinic account and clinic profile management before moving to doctor management and appointment availability.

**Risk 4: Medical appointment conflicts.**

Mitigation:
- Validate that time slots do not overlap and protect active bookings.

**Risk 5: Limited team time.**

Mitigation:
- Prioritize Must-Have User Stories, monitor progress, and report blockers early.

---

## 10. Communication Plan

**Daily:**
- Follow up through the WhatsApp group.
- Update GitHub tasks and the project board.
- Share progress and blockers.

**Monday, Wednesday, and Friday:**
- Hold short standup meetings (15 minutes).

**When Needed:**
- Discuss technical issues through GitHub Issues.
- Use Pair Programming.
- Conduct Code Reviews.

**At the Beginning and End of the Sprint:**
- Hold the Sprint Planning meeting at the beginning.
- Hold the Sprint Review and Sprint Retrospective meetings at the end.

---

## 11. Success Metrics

Sprint 2 is considered successful when the following conditions are met:

- [ ] The Sprint Goal is achieved.
- [ ] The four selected User Stories are completed (20 planned points).
- [ ] All acceptance criteria are satisfied.
- [ ] Clinic accounts can be managed securely.
- [ ] Clinic managers can update only their own clinic profiles.
- [ ] Doctor profiles can be managed.
- [ ] Appointment availability can be configured.
- [ ] No major software bugs remain.
- [ ] Automated tests pass with at least 70% coverage.
- [ ] Code review and integration testing are completed.
- [ ] The implemented web features are successfully demonstrated.
- [ ] The team is ready to start Sprint 3.

---

## 12. Notes

- Sprint 2 focuses on Web Development.
- This Sprint does not include mobile application development tasks.
- US21 depends on US20 (Platform Administrator Login).
- US03 depends on US19 (Clinic Manager Login) and US21.
- US04 depends on US03.
- US05 depends on US03 and US04.
- All selected User Stories have Must-Have priority.
- Actual task progress should be tracked through GitHub Issues and the project board.
- Sprint 3 will focus on Doctor Search and Appointment Booking.

**Repositories:**

- Mobile Application: https://github.com/Mawidi-App/Mawidi-Mobile
- Web Application: https://github.com/Mawidi-App/Mawidi-Web

**Prepared by:** Sondos Mazen Fatooh (Scrum Master).  
**Team Review:** Israa Hamdi Lubbad and Sondos Mazen Fatooh.

---

## 13. Team Commitment

We commit to working together, communicating clearly, supporting each other, and making our best effort to achieve the Sprint 2 goals and deliver the required tasks according to the agreed quality standards.

**Signatures:**

- Israa Hamdi Lubbad : israa
- Sondos Mazen Fatooh: sondos

**Date: December 15, 2026**
