# SBI-0001 Requirements

## R-01: Login form layout consistency

The login form fields (email, password) must be aligned and consistently
spaced on both desktop and mobile viewports, matching the product's design
system.

**Acceptance Criteria**
- [ ] Email and password fields share the same width and vertical spacing
- [ ] Layout does not break or overflow at a 375px mobile viewport width

---

## R-02: Inline error message display

Validation and authentication errors must be shown clearly next to the
relevant field rather than in a generic banner.

**Acceptance Criteria**
- [ ] An invalid-credentials error appears directly under the password field
- [ ] A required-field error appears directly under the empty field

---

## R-03: Forgot password entry point

A "Forgot password?" link must be available on the login screen and must
initiate the password reset request flow.

**Acceptance Criteria**
- [ ] "Forgot password?" link is visible on the login screen
- [ ] Clicking it navigates to a page where the user can submit their email
      to request a reset

---

## R-04: Password reset token issuance and validation

Submitting a valid email on the reset-request page issues a reset token;
using that token lets the user set a new password; invalid/expired tokens
are rejected.

**Acceptance Criteria**
- [ ] Submitting a known email returns a success response and issues a token
- [ ] Submitting an unknown email does not reveal whether the account exists
- [ ] A valid, unexpired token allows setting a new password
- [ ] An expired or invalid token is rejected with a clear error message
