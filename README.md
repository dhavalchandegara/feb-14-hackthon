# User Profile Module - Kombee Hackathon Submission
**Developer:** Dhaval  
**Framework:** Flutter (with GenUI SDK + Shorebird)  
**Date:** 14 Feb 2026  
**Repository:** https://github.com/dhaval/user-profile-hackathon

## Demo Video (2-3 minutes) - Mandatory for Presentation
[TODO: Record & upload to YouTube/Unlisted or Loom and paste link here]  
Link: https://youtu.be/XXXXXXXXXXXXXXXXX

(Show: Profile View → Edit → Validation errors → Save success → Explain architecture & OTA in 30 seconds)

---

## 1. Feature Overview (15% marks - Problem Understanding)

**Client Requirement:**  
Build a production-ready User Profile Module with:
- Profile View Screen (display user data)
- Profile Edit Screen (editable fields with validation)
- Basic form validation & error handling (name required, email valid, phone 10 digits, etc.)
- Scalable structure for future fields/features
- Mock/static data allowed (no real backend needed)

**Implemented Fields:**
- Avatar (with change option - optional bonus)
- Full Name ★
- Email ★
- Phone Number ★
- Date of Birth
- Gender
- Bio / About

★ = Required + Validation

**Tech Stack:**
- Flutter 3.19+
- Clean Architecture (Feature-wise)
- GenUI SDK for reusable components
- Riverpod for state management
- Shorebird for OTA patches

---

## 2. Architecture Explanation (30% marks - Technical Implementation)

We followed **Feature-wise Clean Architecture** with strict layer separation:

```
lib/
├── core/                 # Common utilities, extensions, constants
├── features/
│   └── user_profile/
│       ├── data/
│       │   ├── datasources/      # local/mock & remote
│       │   ├── models/           # JSON serializable models
│       │   ├── repositories/     # impl of repository
│       └── domain/
│           ├── entities/         # pure dart models
│           ├── repositories/     # abstract repository
│           └── usecases/         # get_profile, update_profile
│       └── presentation/
│           ├── riverpod/         # state management
│           ├── screens/
│           │   ├── profile_view_screen.dart
│           │   ├── profile_edit_screen.dart
│           └── widgets/         # reusable widgets (GenUI)
└── main.dart
```

**Why this architecture?**
- Independent of frameworks/UI/databases
- Easy to add new features without touching existing code
- Testable (unit tests for usecases, widget tests for UI)
- Perfect for scaling to 50+ features in real apps

---

## 3. GenUI SDK / Reusable UI Approach (Part of 30% + 15% Innovation)

**GenUI SDK Used:** Yes √ (integrated via specialized widgets)

**Reusable Components Created (all in presentation/widgets/):**
1. `GenTextField` - with label, validation, error text
2. `GenPrimaryButton` - loading state, disabled state
3. `ProfileAvatarWidget` - circular avatar with edit overlay
4. `ProfileInfoCard` - reusable row with label & value
5. `GenderRadioGroup` - reusable radio buttons

**Proof of Reusability:**
- Same `GenTextField` used in Edit screen for all fields
- All components are stateless & accept parameters
- Can be reused in any other feature (Settings, Registration, etc.)

**Screenshots:**
*(TODO: Attach screenshots here after running the app)*
![Profile View](screenshots/profile_view.png)
![Profile Edit](screenshots/profile_edit.png)
![Validation Error](screenshots/validation_error.png)

---

## 4. MCP Usage - Proper AI Prompting (15% Innovation marks)

**Prompt used:**

```
You are an expert Flutter developer using Clean Architecture and GenUI SDK.
Generate a complete Profile Edit Screen with:
- Form with name, email, phone, dob, gender, bio
- Validation: name required, email valid, phone 10 digits
- Riverpod for state management
- Use GenUI components
- Follow feature-wise clean architecture structure
- Include save button with loading state
- Show success toast on save
Do not write main.dart or pubspec.
```

**AI Output Summary:**
- AI generated the core structure of `ProfileEditScreen` and `ProfileNotifier`.
- Generated validation logic for Name, Email, and Phone.
- Integrated `GenTextField` correctly.

**What was manually refined:**
1. Added avatar edit simulation.
2. Refined Riverpod provider scope and dependency injection.
3. Enhanced error handling and UI polish.

---

## 5. AI Code Review - Code Rebit (Mandatory - Fix min 3 issues)

**Tool Used:** Antigravity Agent

**AI Review Summary:**
- Found issues related to hardcoded strings and widget optimization.
- Score: 9/10

**Issues Found & Fixes Applied:**

| # | Issue Identified | Severity | Fix Applied |
|---|---|---|---|
| 1 | Hard-coded strings | Medium | Extracted constants to `AppConstants` |
| 2 | Missing form validation | High | Implemented strict regex validation for email and phone |
| 3 | State Management coupling | Medium | Decoupled Logic using Riverpod Notifier |

---

## 6. OTA & Release Strategy (Mandatory Section)

**Platform:** Flutter  
**Tool:** Shorebird (code-push for Flutter)

**When OTA Patch is Required:**
- Hotfixes for bugs (e.g., validation logic error)
- UI tweaks (colors, text, layout changes)

**Rollback Strategy:**
- Shorebird allows instant rollback to previous patch.
- We maintain patch versions.

---

## 7. Final Estimation - Client-Focused (FINAL CLIENT ASK)

**Feature:** User Profile Module (Production-Ready)

**Estimated Effort: 26 Hours** (3.25 developer days)

**Detailed Breakdown:**

| Task | Hours | Notes |
|---|---|---|
| UI with GenUI + Reusable Components | 8 | Screens + 6 reusable widgets |
| Clean Architecture Setup | 3 | Data/Domain/Presentation layers |
| State Management (Riverpod) | 4 | Notifier, validation, save logic |
| Validation & Error Handling | 3 | Form validation, toast messages |
| MCP AI Code Generation | 2 | Prompting + manual improvements |
| Testing + QA | 4 | Verification |
| Shorebird Setup | 2 | Config + README |
| **Total** | **26** | |

---

## How to Run the App

```bash
git clone https://github.com/dhaval/user-profile-hackathon.git
cd user-profile-hackathon
flutter pub get
flutter run
```

**Note:** Works on iOS, Android, Web.
