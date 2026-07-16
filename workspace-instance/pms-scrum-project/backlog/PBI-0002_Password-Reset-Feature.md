# PBI-0002: Password-Reset-Feature

## Status: Done

---

## Background

Users currently have no self-service way to recover their account if they
forget their password, resulting in support tickets and account lockouts.

---

## Purpose

Provide a password reset flow so users can regain access to their account
without contacting support.

---

## Acceptance Criteria

- [x] User can request a password reset via a "Forgot password?" link on the login screen
- [x] User receives a reset link/token via email
- [x] User can set a new password using a valid, unexpired token
- [x] Expired or invalid tokens are rejected with a clear error message

---

## Completion Checklist

- [x] Acceptance criteria met
- [x] Delivered as part of a Sprint Increment (see `Referred By` in
      `PBI-STATUS.md` for the delivering SBI)

---

## Notes

Delivered via SBI-0001 (SPRINT-0001). Sprint Review completed 2026-07-01;
Increment confirmed and merged into `work/master_increment/`.

Note: actual email delivery is out of scope for this SBI's implementation
(sandbox/in-memory token store only) — see `02_design.md` dependency note.
