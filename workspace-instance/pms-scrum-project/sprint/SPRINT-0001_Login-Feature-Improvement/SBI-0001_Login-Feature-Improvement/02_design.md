# SBI-0001 Design

## Test Strategy

Testing is at the unit/component level for both the UI layout logic and the
password-reset token handling logic. End-to-end browser testing is out of
scope for this SBI (no E2E harness configured in this sandbox project);
covered instead by direct function-level tests against the reset-token
module and a DOM-structure check for the login form.

## Test Case List

| Test Case | Target Requirement | Input Condition | Expected Result |
|-----------|--------------------|--------------------|-------------------|
| TC-01 | R-01 | Render login form at desktop width | Email/password fields share equal width, consistent vertical spacing |
| TC-02 | R-01 | Render login form at 375px mobile width | No horizontal overflow, fields stack correctly |
| TC-03 | R-02 | Submit with invalid credentials | Error message rendered directly under password field |
| TC-04 | R-02 | Submit with empty required field | Error message rendered directly under the empty field |
| TC-05 | R-03 | Login screen rendered | "Forgot password?" link present and points to reset-request page |
| TC-06 | R-04 | Request reset with known email | Token issued, success response returned |
| TC-07 | R-04 | Request reset with unknown email | Same generic success response (no account existence leak) |
| TC-08 | R-04 | Submit new password with valid unexpired token | Password updated, token invalidated after use |
| TC-09 | R-04 | Submit new password with expired/invalid token | Rejected with clear error, password not changed |

## Design Details

- **Login form (`src/login.html` + inline CSS)**: use a single-column
  flex layout with a shared `.field` class controlling width/spacing so
  R-01 holds at both breakpoints; a `.field-error` element is placed
  immediately after each input to satisfy R-02.
- **Forgot password link**: static anchor in `login.html` pointing to
  `#reset-request` section, satisfying R-03.
- **Password reset module (`src/password_reset.js`)**: exposes
  `requestReset(email)` and `confirmReset(token, newPassword)`.
  - `requestReset` looks up the account internally but always returns the
    same generic success message regardless of whether the account exists
    (R-04, TC-06/TC-07).
  - Tokens are stored with an expiry timestamp; `confirmReset` validates
    expiry and single-use before allowing the password change (R-04,
    TC-08/TC-09).

## Retro-check

- [x] Every requirement (R-XX) maps to a design decision
- [x] Every design decision maps to at least one test case
- [x] Dependencies on other SBI(s) or external systems stated explicitly (none — self-contained sandbox implementation, no external email service integration in this SBI's scope)
