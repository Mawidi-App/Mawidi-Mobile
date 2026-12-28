# Sprint 3 Planning

## 1. Sprint Information

**Project:** Mawidi – Medical Appointment Booking Platform  
**Team:** Code for Hope  
**Sprint Number:** 3  
**Duration:** Two weeks  
**Planning Meeting Date:** December 27, 2026  
**Attendees:** Israa Hamdi Lubbad, Sondos Mazen Fatooh  
**Start Date:** December 27, 2026  
**End Date:** January 9, 2027  
**Team Size:** Two members  
**Total Selected Story Points:** 14 points (11 Mobile, 3 Web).

**Sprint Planning Decisions:**

During the meeting, Israa and Sondos reviewed the Product Backlog, discussed User Story priorities and dependencies, estimated the required effort, and agreed on the Sprint 3 Goal and the distribution of tasks and responsibilities.

---

## 2. Sprint Goal

Enable patients to search for doctors and book medical appointments through the Mawidi mobile application. Patients will be able to search by doctor name or specialty, view doctor profiles and available appointment slots, and submit booking requests. The web dashboard will also provide clinic staff with a daily appointment list and filtering options.

---

## 3. Selected User Stories

### User Story 6: Search for Doctors

**Estimated Points:** 3 points  
**Assigned To:** Sondos Mazen Fatooh  
**Priority:** Must-Have  
**Repository:** Mawidi-Mobile

**Description:**

As a patient,  
I want to search for doctors by name or specialty,  
So that I can find suitable medical care without repeated calls.

**Tasks:**

- [ ] Design the doctor search interface.
- [ ] Implement search by medical specialty.
- [ ] Implement search by doctor name.
- [ ] Display doctors matching the search criteria.
- [ ] Design the doctor profile page.
- [ ] Display the clinic location, consultation fee, and available appointments.
- [ ] Display an appropriate empty-state message when no results are found.
- [ ] Connect doctor data to Firebase.
- [ ] Test search functionality and displayed results.

**Acceptance Criteria:**

1. Given doctors are listed, when the patient selects a specialty, then matching doctors are displayed.
2. Given the patient enters a doctor's name, when the patient searches, then matching results are displayed.
3. Given the patient opens a doctor's profile, when the information loads, then the clinic location, consultation fee, and available appointments are displayed.
4. Given no doctors match the search, when the search completes, then an appropriate empty-state message is displayed.

**Dependencies:** US04 and US05.

---

### User Story 7: Book an Appointment

**Estimated Points:** 8 points  
**Assigned To:** Sondos Mazen Fatooh  
**Priority:** Must-Have  
**Repository:** Mawidi-Mobile

**Description:**

As a patient,  
I want to reserve an available appointment slot remotely,  
So that I can avoid unnecessary travel and long waiting queues.

**Tasks:**

- [ ] Design the appointment booking interface.
- [ ] Display available appointment slots for the selected doctor.
- [ ] Allow the patient to select a suitable appointment slot.
- [ ] Implement appointment booking requests.
- [ ] Save booking information in Firestore.
- [ ] Display the booking request status to the patient.
- [ ] Support the Pending status when clinic approval is required.
- [ ] Support the Confirmed status when automatic confirmation is enabled.
- [ ] Prevent more than one patient from booking the same appointment slot.
- [ ] Validate appointment availability on the server side.
- [ ] Use Firestore Transactions to prevent booking conflicts.
- [ ] Test successful and failed booking scenarios.

**Acceptance Criteria:**

1. Given the patient is signed in and a future slot is available, when the patient submits a booking request, then one reservation is created and its status is displayed.
2. Given a slot is no longer available, when the patient attempts to book it, then the request is rejected and the patient can choose another slot.
3. Given two patients request the same doctor and slot concurrently, when both requests are processed, then at most one active reservation is created.
4. Given the clinic requires manual approval, when the booking request succeeds, then its status is Pending. If automatic confirmation is enabled, its status is Confirmed.
5. Given a booking request fails, when the patient retries the request, then the system prevents the creation of duplicate reservations.

**Technical Notes:**

Use server-side validation and Firestore Transactions to ensure that the same appointment slot cannot be booked by more than one patient.

**Dependencies:** US02, US05, and US06.

---

### User Story 14: View Daily Appointment List

**Estimated Points:** 3 points  
**Assigned To:** Israa Hamdi Lubbad  
**Priority:** Should-Have  
**Repository:** Mawidi-Web

**Description:**

As a clinic staff member,  
I want to filter the daily appointment list by doctor and booking status,  
So that I can find relevant bookings quickly.

**Tasks:**

- [ ] Design the daily appointment list interface.
- [ ] Display clinic appointments for the selected day.
- [ ] Implement filtering by doctor.
- [ ] Implement filtering by booking status.
- [ ] Display the patient name, doctor name, appointment time, and booking status.
- [ ] Connect the appointment list to Firestore.
- [ ] Restrict access to appointments belonging to the staff member's clinic.
- [ ] Display an appropriate empty-state message when no appointments are found.
- [ ] Test appointment display and filtering functionality.

**Acceptance Criteria:**

1. Given the clinic staff member is logged in to the clinic dashboard, when a day is selected, then appointments for that day in the staff member's clinic are displayed.
2. Given multiple doctors have appointments, when the staff member filters by doctor or status, then matching records are displayed.
3. Given appointments exist, when the list is displayed, then the patient name, doctor name, appointment time, and booking status are shown.
4. Given no appointments match the selected filters, when the list loads, then an appropriate empty-state message is displayed.

**Dependencies:** US03, US04, US05, and US07.

---

## 4. Definition of Done

A User Story is considered complete when the following conditions are met:

- [ ] All required tasks are completed.
- [ ] All acceptance criteria are satisfied.
- [ ] Flutter and Dart coding standards are followed.
- [ ] Unit and Widget Tests are written and pass.
- [ ] Test coverage is at least 70%.
- [ ] Integration and security checks pass.
- [ ] Code is reviewed by at least one team member.
- [ ] The Pull Request is approved.
- [ ] Changes are merged into the develop branch through an approved Pull Request.
- [ ] The User Story is manually tested and accepted by the Product Owner.
- [ ] No critical bugs remain.
- [ ] Documentation is updated when necessary.

---

## 5. Sprint Schedule

### Week 1 (December 27, 2026 – January 2, 2027)

**Sunday, December 27:**
- Start Sprint 3.
- Review the selected User Stories and their dependencies.
- Prepare the development environment and required files.

**Monday, December 28:**
- Start US06: Search for Doctors.
- Design the search interface.
- Implement search by specialty and doctor name.

**Tuesday, December 29:**
- Continue implementing the search functionality.
- Display search results.
- Start the doctor profile page.

**Wednesday, December 30:**
- Continue US06.
- Connect doctor data to Firebase.
- Test search and results display.

**Thursday, December 31:**
- Start US07: Book an Appointment.
- Design the appointment selection interface.

**Friday, January 1:**
- Implement appointment selection and booking requests.
- Connect booking data to Firestore.

**Saturday, January 2:**
- Review progress.
- Test the implemented features.
- Address initial issues.

### Week 2 (January 3–9, 2027)

**Sunday, January 3:**
- Continue US07.
- Implement booking status display.

**Monday, January 4:**
- Implement appointment availability validation.
- Prevent booking conflicts.

**Tuesday, January 5:**
- Continue booking tests.
- Test concurrent booking attempts.

**Wednesday, January 6:**
- Start US14: View Daily Appointment List.
- Design the daily appointment list interface.

**Thursday, January 7:**
- Implement filtering by doctor and booking status.
- Connect the list to Firestore.

**Friday, January 8:**
- Test mobile and web functionality.
- Perform integration testing and fix bugs.
- Review acceptance criteria.

**Saturday, January 9:**
- Perform final testing and code review.
- Prepare the Sprint Review.
- Hold the Sprint Review meeting.
- Hold the Sprint Retrospective meeting.
- Identify priorities for Sprint 4.

---

## 6. Daily Standup Schedule

**Time:** 7:00 PM.  
**Days:** Monday, Wednesday, and Friday.  
**Duration:** 15 minutes maximum.  
**Location:** WhatsApp group or an online meeting.

Each team member answers the following questions:

1. What tasks have I completed since the last meeting?
2. What tasks will I work on next?
3. Are there any blockers or issues that require help?

---

## 7. Sprint Review Plan

**Date:** Saturday, January 9, 2027.  
**Attendees:** Israa, Sondos, and the instructor (subject to availability).

**Meeting Agenda:**

1. Review the Sprint Goal – 5 minutes.
2. Demonstrate completed features – 30 minutes:
   - US06: Search for Doctors.
   - US07: Book an Appointment.
   - US14: View Daily Appointment List.
3. Review incomplete tasks and test results – 5 minutes.
4. Receive feedback and comments – 15 minutes.
5. Discuss priorities for the next Sprint – 5 minutes.

---

## 8. Sprint Retrospective Plan

**Date:** Saturday, January 9, 2027, after the Sprint Review meeting.  
**Attendees:** Team members only.  
**Duration:** 45 minutes.

**Discussion Topics:**

1. What went well?
2. What did not go well?
3. What can be improved?
4. Identify improvement actions for Sprint 4.

---

## 9. Risks and Mitigation

**Risk 1: Booking conflicts for the same appointment slot.**

Mitigation:
- Use Firestore Transactions and server-side validation to prevent duplicate active bookings.

**Risk 2: Missing doctor or appointment availability data.**

Mitigation:
- Ensure that US04 and US05 are completed and their data is available before implementing search and booking.

**Risk 3: Failed or duplicated booking requests.**

Mitigation:
- Implement error handling and prevent duplicate reservations when a request is retried.

**Risk 4: Delays in mobile and web development.**

Mitigation:
- Divide tasks clearly, monitor progress regularly, and prioritize essential functionality.

**Risk 5: Integration issues between the mobile application and web dashboard.**

Mitigation:
- Use a consistent Firebase data structure and test integration continuously.

---

## 10. Communication Plan

**Daily:**
- Follow up through the WhatsApp group.
- Update tasks in GitHub Issues and the project board.
- Share progress and blockers.

**Monday, Wednesday, and Friday:**
- Hold short standup meetings (15 minutes).

**When Needed:**
- Discuss technical issues through GitHub Issues.
- Use Pair Programming.
- Conduct Code Reviews.

**At the Beginning and End of the Sprint:**
- Hold the Sprint Planning meeting at the beginning.
- Hold the Sprint Review and Sprint Retrospective at the end.

---

## 11. Success Metrics

Sprint 3 is considered successful when the following conditions are met:

- [ ] The Sprint Goal is achieved.
- [ ] The three selected User Stories are completed.
- [ ] The planned 11 Mobile points and 3 Web points are completed.
- [ ] Doctors can be searched by name and specialty.
- [ ] Doctor profiles and their information are displayed.
- [ ] Patients can submit appointment booking requests.
- [ ] Booking conflicts are prevented.
- [ ] Booking status is displayed to patients.
- [ ] The clinic's daily appointment list is displayed.
- [ ] Appointments can be filtered by doctor and status.
- [ ] Required tests pass.
- [ ] Test coverage is at least 70%.
- [ ] No critical bugs remain.
- [ ] Code review and integration testing are completed.
- [ ] The implemented features are successfully demonstrated.

---

## 12. Notes

- Sprint 3 focuses on Doctor Search and Booking.
- This Sprint includes both the mobile application and the web dashboard.
- US06 and US07 are assigned to Mawidi-Mobile.
- US14 is assigned to Mawidi-Web.
- US06 depends on US04 and US05.
- US07 depends on US02, US05, and US06.
- US14 depends on US03, US04, US05, and US07.
- Must-Have User Stories should be prioritized before the Should-Have User Story.
- Actual task progress should be tracked through GitHub Issues and the project board.
- Sprint 4 will focus on Booking and Queue Management.

**Repositories:**

- Mobile Application: https://github.com/Mawidi-App/Mawidi-Mobile
- Web Application: https://github.com/Mawidi-App/Mawidi-Web

**Prepared by:** Sondos Mazen Fatooh (Scrum Master).  
**Team Review:** Israa Hamdi Lubbad and Sondos Mazen Fatooh.

---

## 13. Team Commitment

We commit to working together, communicating clearly, supporting each other, and making our best effort to achieve the Sprint 3 goals and deliver the required tasks according to the agreed quality standards.

**Signatures:**

- Israa Hamdi Lubbad: israa
- Sondos Mazen Fatooh: sondos

**Date: December 27, 2026**
