# {{ITEM_TYPE}} Open

## Steps

1. Refer to `{{ITEM_STATUS_PATH}}` and confirm the next {{ITEM_ID_FORMAT}}.
2. ⚠️ **Confirmation required**: Summarize the item to open, then ask:
   "Shall we open {{ITEM_ID_FORMAT}}?" — wait for approval before proceeding.
3. Update `{{ITEM_STATUS_PATH}}`: set status to **In Progress**, and record the Work Folder path.
4. Create the {{ITEM_TYPE}} folder: `{{ITEM_FOLDER_PATH}}/<ID>_<title>/`
5. Create the work folder for this item: `work/{{WORK_FOLDER_PATH}}/<ID>_<title>/`
6. Create `{{ITEM_FOLDER_PATH}}/<ID>_<title>/{{CHILD_STATUS_FILE}}`
   using `prompts/templates/{{CHILD_STATUS_TEMPLATE}}` as the base.
7. Update cross-references in related STATUS files:
   - In the **referred-by STATUS file**: add this item's ID to the `Refers To` column of the referring item.
   - In **this item's own STATUS file** (`{{ITEM_STATUS_PATH}}`): record the referring item's ID in the `Referred By` column.

## Initial State

Open with the first state of the lifecycle: `{{LIFECYCLE_STATES}}`

## Notes

- Steps 3, 5, and 7 are mandatory — do not skip even if the item appears simple.
