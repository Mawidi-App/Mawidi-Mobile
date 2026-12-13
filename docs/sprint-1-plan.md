# Sprint 1 Plan

## Sprint Information

**Project:** Mawidi | Medical Appointment Booking Platform  
**Team:** Code for Hope  
**Sprint Number:** 1  
**Duration:** 2 weeks  
**Start Date:** 29 November 2026  
**End Date:** 12 December 2026  
**Team Capacity (proposed):** 2 members × 2 weeks × 8 hours per member per week × 0.8 focus factor = 25.6 focused hours. Using the lecture's illustrative conversion of 1.5 hours per point, this is approximately 17 points. Actual availability and velocity must be confirmed by the team.  
**Total Selected:** 17 points (Mobile: 11; Web: 6).

---

## Sprint Goal

Patients can register, securely sign in and recover their passwords. Authorized clinic managers and platform administrators can sign in to their respective web dashboards and sign out securely, using shared Firebase infrastructure and role-based access control.

---

## Selected User Stories

### US01: Patient Registration

**Points:** 5  
**Assigned to:** Sondos Mazen Fatooh  
**Priority:** Must-Have  
**Repository:** Mawidi-Mobile

**Description:**

**As a** new patient  
**I want to** create an account  
**So that** I can access appointment booking services.

**Tasks:**

- [ ] Configure Firebase and patient account data access - Sondos
- [ ] Design registration form and validate inputs - Sondos
- [ ] Implement account creation and confirmation - Sondos
- [ ] Handle invalid and duplicate registration requests - Sondos
- [ ] Write tests and verify registration flow - Sondos

**Acceptance Criteria:**

1. Given I am on the registration page, when I submit valid account details, then my account is created and I receive confirmation.
2. Given I enter an invalid email or a password that fails the configured password policy, when I submit the form, then I see a validation error and no account is created.
3. Given an account already exists for my email, when I attempt registration, then I receive a safe error message and can navigate to sign-in or account recovery.

---

### US02: Secure Login

**Points:** 3  
**Assigned to:** Sondos Mazen Fatooh  
**Priority:** Must-Have  
**Repository:** Mawidi-Mobile

**Description:**

**As a** registered patient  
**I want to** securely sign in to my account  
**So that** I can access my profile and manage my medical appointments.

**Tasks:**

- [ ] Design patient login form - Sondos
- [ ] Implement Firebase sign-in and session handling - Sondos
- [ ] Restrict access to protected clinic data - Sondos
- [ ] Implement logout and safe error messages - Sondos
- [ ] Write tests and verify login/logout - Sondos

**Acceptance Criteria:**

1. Given I have a registered account, when I enter valid credentials, then I should be logged in successfully.
2. Given I enter incorrect credentials, when I attempt to log in, then a safe error message should appear.
3. Given I am logged in, when I choose to log out, then my session should end securely.
4. Given I am signed in as a patient, when I request protected clinic data, then access is denied.

---

### US13: Recover Password

**Points:** 3  
**Assigned to:** Sondos Mazen Fatooh  
**Priority:** Should-Have  
**Repository:** Mawidi-Mobile

**Description:**

**As a** registered patient  
**I want to** reset my forgotten password  
**So that** I can regain access to my account.

**Tasks:**

- [ ] Design password recovery screen - Sondos
- [ ] Implement Firebase password reset request - Sondos
- [ ] Display neutral confirmation and handle errors - Sondos
- [ ] Verify reset flow and sign-in with new password - Sondos
- [ ] Write tests - Sondos

**Acceptance Criteria:**

1. Given I forget my password, when I select Forgot Password, then the recovery screen appears.
2. Given I submit a valid recovery request, when Firebase processes it, then password recovery is initiated without disclosing account existence.
3. Given I reset my password successfully, when I sign in using the new password, then I can access my account.

---

### US20: Platform Admin Login

**Points:** 3  
**Assigned to:** Israa Hamdi Lubbad  
**Priority:** Must-Have  
**Repository:** Mawidi-Web

**Description:**

**As a** platform administrator  
**I want to** securely log in to the admin dashboard  
**So that** I can manage clinic accounts and platform access permissions.

**Tasks:**

- [ ] Design shared web login interface and validation - Israa
- [ ] Configure Firebase Authentication and initial admin account - Israa
- [ ] Implement admin role and active account verification - Israa
- [ ] Implement session guard, dashboard redirection and logout - Israa
- [ ] Enforce access restrictions through security rules - Israa
- [ ] Write and execute tests; request code review - Israa

**Acceptance Criteria:**

1. Given I have an authorized platform admin account, when I enter valid credentials, then I am redirected to the admin dashboard.
2. Given I enter invalid credentials, when I attempt login, then a safe error message appears.
3. Given I am a patient or clinic manager, when I request admin access, then access is denied.
4. Given I am logged in as an admin, when I select Logout, then my session ends securely.

---

### US19: Secure Clinic Login

**Points:** 3  
**Assigned to:** Israa Hamdi Lubbad  
**Priority:** Must-Have  
**Repository:** Mawidi-Web

**Description:**

**As a** clinic manager  
**I want to** securely log in to the web dashboard  
**So that** I can access and manage my clinic's medical services and appointments.

**Tasks:**

- [ ] Prepare authorized test clinic account - Israa
- [ ] Reuse shared login components from US20 - Israa
- [ ] Verify clinic role and active account status - Israa
- [ ] Route to clinic dashboard and implement logout - Israa
- [ ] Enforce clinic-specific security rules - Israa
- [ ] Test valid login and unauthorized access - Israa

**Acceptance Criteria:**

1. Given I have an authorized clinic account, when I enter valid credentials, then I should be logged in to the clinic dashboard successfully.
2. Given I enter incorrect credentials, when I attempt to log in, then an appropriate error message should appear.
3. Given I have a patient account, when I attempt to access the clinic dashboard, then the system should deny access.
4. Given I am logged in, when I select Logout, then my session should end securely.
5. Given I am a clinic manager, when I request another clinic's private booking data, then access is denied.

6. Given I am a clinic manager, when I attempt to access the platform admin dashboard, then access is denied.

---

### Shared Setup and Configuration (included in selected stories; no additional points)

- [ ] Both members: configure repositories, branches, project board and development environments.
- [ ] Both members: coordinate Firebase configuration, roles, data model and security rules.
- [ ] Both members: maintain README setup instructions, CI workflows and tests.

## Definition of Done

- [ ] All tasks completed and acceptance criteria met.
- [ ] Code follows Dart/Flutter standards and static analysis passes.
- [ ] Unit and widget tests written and passing (minimum 70% coverage).
- [ ] Relevant integration and authorization tests pass.
- [ ] Code reviewed by at least one team member and pull request approved.
- [ ] Merged into develop through an approved PR; integrated increment merged to main for delivery under the team workflow.
- [ ] Product Owner manually verifies and accepts the story.
- [ ] No critical bugs; documentation updated as needed.

---

## Sprint Schedule

### Week 1 (29 November – 5 December)

- Sunday: Sprint planning; confirm scope, estimates, tasks and dependencies; update board.
- Monday: Standup; shared environment and Firebase setup; start US01 and US20.
- Wednesday: Standup; continue registration and admin authentication.
- Friday: Standup; test registration and admin login; begin patient login.
- Weekend: Review progress and prepare shared clinic login components.

### Week 2 (6–12 December)

- Sunday/Monday: Continue US02, US13 and US19; Monday standup.
- Wednesday: Standup; integrate authentication, verify role separation and password recovery.
- Friday: Standup; final tests, coverage, code reviews, fixes and documentation.
- Saturday: Sprint Review, followed by Sprint Retrospective; update backlog and prepare next sprint.

This is a proposed planning schedule, not a record of completed work or meetings.

---

## Daily Standup Schedule

**Time:** 7:00 PM 
**Days:** Monday, Wednesday, Friday  
**Duration:** 15 minutes maximum  
**Location:** WhatsApp group or agreed video call

Each member answers:
1. What did I complete since the last standup?
2. What will I work on next?
3. Are there blockers or help needed?

---

## Sprint Review Plan

**Date/Time:** Saturday, 12 December 2026, 6:00 PM (proposed)  
**Attendees:** Team and instructor (subject to availability)

**Agenda:**
1. Review sprint goal — Scrum Master (5 minutes).
2. Demonstrate completed registration, patient login, password recovery, platform admin login and clinic login — developers (30 minutes).
3. Review incomplete work and test results — team (5 minutes).
4. Gather feedback (15 minutes).
5. Discuss next sprint priorities — Product Owner (5 minutes).

---

## Sprint Retrospective Plan

**Date/Time:** Saturday, 12 December 2026, 7:00 PM (proposed)  
**Attendees:** Team only  
**Duration:** 45 minutes

1. What went well?
2. What did not go well?
3. What will we improve?
4. Agree on action items for Sprint 2.

---

## Risks and Mitigation

- **Risk 1: Limited team capacity.** Mitigation: confirm available hours, prioritize must-have authentication stories, and replan optional work if needed.
- **Risk 2: Firebase integration or configuration issues.** Mitigation: coordinate shared configuration and test early on both platforms.
- **Risk 3: Unauthorized access or inconsistent roles.** Mitigation: enforce trusted role assignment, security rules and authorization tests.
- **Risk 4: Team availability or connectivity issues.** Mitigation: document setup and decisions, communicate blockers early and share knowledge.

---

## Communication Plan

**Daily:** Check WhatsApp, update GitHub Issues and project board, and communicate blockers.

**Monday/Wednesday/Friday:** 15-minute standup.

**As Needed:** Technical discussions in GitHub Issues, pair programming and peer code review.

**Sprint Boundaries:** Sprint Planning at the beginning; Sprint Review and Retrospective at the end.

---

## Success Metrics

- [ ] Sprint goal achieved.
- [ ] All selected stories completed (17 planned points).
- [ ] All acceptance criteria met.
- [ ] Working software demonstrated on mobile and web.
- [ ] No major bugs; code analysis and CI checks pass.
- [ ] Code reviews completed and approved.
- [ ] Test coverage ≥ 70%.
- [ ] Team learned and identified improvement actions.
- [ ] Ready to start Sprint 2.

---

## Notes

- This plan uses the updated Product Backlog and two-week Sprint 1 dates. Schedule and capacity assumptions require team confirmation.
- US20 establishes reusable web authentication for US19. A pre-provisioned clinic test account is needed until US21 is delivered in Sprint 2.
- US13 is Should-Have; the Product Owner may defer it if capacity is insufficient.
- Clinic account management (US21) and platform statistics (US22) are outside Sprint 1.
- Track actual completion in GitHub Issues and the project board; do not mark work complete solely because it was planned.
- Mobile repository: https://github.com/Mawidi-App/Mawidi-Mobile
- Web repository: https://github.com/Mawidi-App/Mawidi-Web
- Project board: https://github.com/orgs/Mawidi-App/projects/2/views/1

---
**Prepared by:** Sondos Mazen Fatooh (Scrum Master)

**Date:** 29-11-2026

**Reviewed by Team:** Israa Hamdi Lubbad and Sondos Mazen Fatooh

**Team Commitment:**

We commit to working together, communicating openly,
supporting each other, and delivering our best work
during this sprint.

**Signatures:**

- Israa Hamdi Lubbad — 29-11-2026
- Sondos Mazen Fatooh — 29-11-2026