# Implementation Plan: x2excel-enhancements

## Overview

This plan implements the bug fixes of Requirements 17-30 for report 50053 `HISX2Excel` (`src/report/50053.X2Excel.Rep.al`) and the two mapping tables (50017, 50018). The implementation language is AL. Baseline Requirements 1-16 are a regression contract and must not change. Requirements 31+ (new features) are not yet specified and are out of scope.

Most edits touch the same report file, so those tasks run in sequence. Small pure helpers are extracted first so they can be tested without database data. Test sub-tasks use the AL Test Toolkit (`Library - Random`, `Library - Assert`) with a 100-iteration loop per property, tagged `// Feature: x2excel-enhancements, Property N: <title>`.

## Tasks

- [ ] 1. Set up test infrastructure and capture a baseline
  - Locate or create the AL test app/folder for the HISBC28 project (follow the existing project layout and object ID ranges in `.objidconfig`)
  - Create empty test codeunits for the property groups: line view/keys, parsing, import matching, sheet names, run flow
  - Add a helper that runs a mapping export and captures the resulting Excel Buffer content for 2-3 representative existing mappings, and store this baseline before any report change
  - _Requirements: 30.4_

- [ ] 2. Placeholder substitution and key resolution (Requirements 17-19)
  - [ ] 2.1 Add `ResolveLineView` and route all Line_View_Formula evaluations through it
    - Add local procedure `ResolveLineView(ViewFormulaTemplate, Keys: array[7] of Text[250], DateFilterText, PeriodFilterText)` that always passes exactly 9 arguments to `StrSubstNo` (keys 1-7, date %8, period %9)
    - Replace the ad-hoc `StrSubstNo` calls in `InsertMappedField`, `InsertMappedDetails`, `WriteFieldsRelatedToDetail` and the key resolution in `PerformFieldImport`/`AssignKeyValuesToRecRef`
    - Remove the extra empty-text argument in the non-related branches and pass all 7 keys in `WriteFieldsRelatedToDetail`
    - _Requirements: 17.1, 17.2, 17.3, 17.4_

  - [ ] 2.2 Add `ShouldErrorForMissingPlaceholder` and the `%7` period filter check
    - Add a pure predicate returning true when the formula contains the placeholder and the value is empty
    - Use it for the `%1`, `%2`, `%6` checks in `Integer.OnPreDataItem` and add the new `%7` check with an error saying the period filter is missing
    - Keep the existing error wording of the other checks
    - _Requirements: 2.1, 2.2, 2.3, 18.1_

  - [ ] 2.3 Use `GetKeysForRefRec` in `WriteFieldsRelatedToDetail` and remove `GetKeyValuesForDetail`
    - Replace the call to `GetKeyValuesForDetail` with `GetKeysForRefRec`/`FieldNoByIndex` so key 7 reads "Related to Field No. 7"
    - Delete `GetKeyValuesForDetail` once it has no caller
    - _Requirements: 19.1, 19.2, 30.1_

  - [ ] 2.4 Update tooltips for the %-position convention
    - Update ToolTips of "View Formula" in table 50017 (`%1`, `%2`, `%6`, `%7`) and table 50018 (`%1`-`%7` keys, `%8` date, `%9` period) and of the related fields
    - _Requirements: 17.5_

  - [ ]* 2.5 Write property test for line view substitution
    - **Property 1: Line view substitution places keys at %1-%7 and filters at %8-%9**
    - **Validates: Requirements 17.1, 17.2, 17.3, 17.4**

  - [ ]* 2.6 Write property test for missing-placeholder validation
    - **Property 2: Missing-placeholder export validation is consistent across all four placeholders**
    - **Validates: Requirements 2.1, 2.2, 2.3, 18.1**

  - [ ]* 2.7 Write property test for related-field key resolution
    - **Property 3: Related-field key resolution is index-complete for all 7 positions**
    - **Validates: Requirements 19.1, 19.2**

- [ ] 3. Checkpoint - Ensure all tests pass
  - Ensure all tests pass, ask the user if questions arise.

- [ ] 4. Date and decimal parsing (Requirements 20-21)
  - [ ] 4.1 Fix `ConvertDate` year handling
    - Read the year from `YYYY` when present; otherwise from `YY` expanded to 2000 plus the number; otherwise use the year of the reference date
    - Make sure the `YY` result is not overwritten by the current-year fallback
    - _Requirements: 20.1, 20.2, 20.3_

  - [ ] 4.2 Fix `ConvertDec` to honor the `Separator` parameter
    - More than one occurrence: remove as thousands separator; exactly one: replace with the regional decimal separator; none: return unchanged
    - _Requirements: 21.1, 21.2, 21.3, 21.4_

  - [ ]* 4.3 Write property test for date year resolution
    - **Property 4: Date parsing year resolution follows YYYY/YY/neither precedence**
    - **Validates: Requirements 20.1, 20.2, 20.3**

  - [ ]* 4.4 Write property test for decimal separator round trip
    - **Property 5: Decimal separator conversion round-trips**
    - **Validates: Requirements 21.1, 21.2, 21.3, 21.4, 21.5**

- [ ] 5. Import fixes (Requirements 22-26)
  - [ ] 5.1 Add `MatchExactOption` and use it in all import paths
    - Add a pure helper that resets the position to 0, matches the full value against each caption exactly and returns the zero-based position or no match
    - Replace the three `StrPos`-based blocks in `PerformFieldImport`, `PerformFullImport` and `AssignKeyValuesToRecRef`
    - When nothing matches, leave the field unchanged and report row, column and value
    - _Requirements: 23.1, 23.2, 23.3, 23.4_

  - [ ] 5.2 Read GUID and Option values from the computed current value text
    - `PerformFullImport`: evaluate the GUID from `CurrCellValueText`, and raise an error naming row and column when invalid
    - `AssignKeyValuesToRecRef`: match the Option from `CurrValueText`
    - _Requirements: 22.1, 22.2, 22.3_

  - [ ] 5.3 Fix key array bounds, main-key matching and `NextLineNo` reset
    - `AssignKeyValuesToRecRef`: write only when `KeyNo <= 7`, otherwise raise an error naming the Mapping_Header
    - Match Main_Key_Fields on field number and `Source Table No.` = Main_Table
    - Reset `NextLineNo` at the start of each new record in `PerformFullImport`; confirm `GetNextLineNo` returns the step when no record is found
    - _Requirements: 25.1, 25.2, 25.3, 25.4, 25.5_

  - [ ] 5.4 Remove the debug message before `ImpReferenceErr`
    - Delete the diagnostic `Message` in `PerformFieldImport` and make sure the error names the filter and source table
    - _Requirements: 26.1, 26.2_

  - [ ]* 5.5 Write property test for GUID and Option current-value reads
    - **Property 6: GUID and Option import read the computed current value, not incidental buffer state**
    - **Validates: Requirements 22.1, 22.2**

  - [ ]* 5.6 Write property test for exact option matching
    - **Property 7: Option matching is exact and position-correct, with no stale carry-over**
    - **Validates: Requirements 23.1, 23.2, 23.3, 23.4**

  - [ ]* 5.7 Write property tests for key bounds and main-key matching
    - **Property 10: Key array writes never exceed 7 positions**
    - **Property 11: Main-key field matching requires both field number and source table match**
    - **Validates: Requirements 25.1, 25.2, 25.3**

  - [ ]* 5.8 Write property test for next line number
    - **Property 12: Next-line-number computation is reset per record and otherwise increments by its step**
    - **Validates: Requirements 25.4, 25.5**

  - [ ]* 5.9 Write unit tests for import error messages
    - GUID parse error names row and column (22.3); unmatched option message (23.3); ambiguous reference raises one error with no preceding message (26.1, 26.2)
    - _Requirements: 22.3, 23.3, 26.1, 26.2_

- [ ] 6. Checkpoint - Ensure all tests pass
  - Ensure all tests pass, ask the user if questions arise.

- [ ] 7. Sheet names for new tab per record (Requirement 24)
  - [ ] 7.1 Add `SanitizeSheetName` and fix the sheet naming sequence
    - Add a pure helper replacing `: \ / ? * [ ]` with `_` and cutting to 31 characters
    - In `Integer.OnAfterGetRecord`, buffer the key value before switching sheets so a closed sheet gets its own key; name the last sheet with its own key
    - Keep the Mapping_Header description as sheet name when "New Tab per Record" is not set
    - _Requirements: 24.1, 24.2, 24.3, 24.4, 24.5_

  - [ ]* 7.2 Write property test for sheet name grouping
    - **Property 8: Sheet names are grouped by the key of the rows written to them**
    - **Validates: Requirements 24.1, 24.2**

  - [ ]* 7.3 Write property test for sheet name sanitization
    - **Property 9: Sheet name sanitization removes disallowed characters and clamps length**
    - **Validates: Requirements 24.3, 24.4**

- [ ] 8. Run flow: company confirmation and language (Requirements 27, 29)
  - [ ] 8.1 Move the company confirmation before the Pre-Processing Codeunit
    - In `OnPreReport`, ask the confirmation first; when declined, stop without running the codeunit
    - _Requirements: 29.1, 29.2_

  - [ ] 8.2 Save and restore `GlobalLanguage`
    - Capture the original language once before the first switch; restore it in `OnPostReport` and before later language-sensitive sections
    - Keep language 1033 for RecordRef view and key value formatting
    - _Requirements: 27.1, 27.2, 27.3_

  - [ ]* 8.3 Write property test for pre-processing gating
    - **Property 13: Pre-processing codeunit runs exactly when the company confirmation is affirmative**
    - **Validates: Requirements 29.1, 29.2**

  - [ ]* 8.4 Write unit tests for language restore
    - Cover original/1033/1031 language combinations and a forced mid-run error
    - _Requirements: 27.1, 27.2, 27.3_

- [ ] 9. Move hard-coded texts to labels
  - [ ] 9.1 Convert all user-visible texts in report 50053 to `Label` variables
    - Add `Comment` for placeholders and keep the existing text as source text
    - Keep the Header_Block captions (Report Nr., Name, Datum, UserID) as fixed cell values so the import file check still works
    - Build the app and confirm no AL0/AA0 warnings come from these texts
    - _Requirements: 28.1, 28.2, 28.3, 28.4_

- [ ] 10. Code hygiene
  - [ ] 10.1 Clean up the report
    - Remove `GetKeysForRefRecAI` and any other unused procedures
    - Remove commented-out code blocks in `OnAfterGetRecord` and `GetKeysForRefRec`
    - Correct the pragma to `#pragma warning disable` / `#pragma warning restore`
    - _Requirements: 30.1, 30.2, 30.3_

  - [ ]* 10.2 Write characterization test against the baseline
    - Re-run the mappings captured in task 1 and assert identical Excel Buffer output except for cells affected by Requirements 17-29
    - _Requirements: 30.4_

- [ ] 11. Final checkpoint - Ensure all tests pass
  - Ensure all tests pass, ask the user if questions arise.

## Notes

- Tasks marked with `*` are optional and can be skipped for faster MVP
- Each task references specific requirements for traceability
- Property tests validate universal correctness properties; unit tests cover messages and single-scenario behavior
- Requirements 31+ (new features) are not specified yet; add tasks when they are

## Task Dependency Graph

```json
{
  "waves": [
    { "id": 0, "tasks": ["1"] },
    { "id": 1, "tasks": ["2.1"] },
    { "id": 2, "tasks": ["2.2"] },
    { "id": 3, "tasks": ["2.3", "2.4"] },
    { "id": 4, "tasks": ["2.5", "2.6", "2.7"] },
    { "id": 5, "tasks": ["3"] },
    { "id": 6, "tasks": ["4.1"] },
    { "id": 7, "tasks": ["4.2"] },
    { "id": 8, "tasks": ["4.3", "4.4"] },
    { "id": 9, "tasks": ["5.1"] },
    { "id": 10, "tasks": ["5.2"] },
    { "id": 11, "tasks": ["5.3"] },
    { "id": 12, "tasks": ["5.4"] },
    { "id": 13, "tasks": ["5.5", "5.6", "5.7", "5.8", "5.9"] },
    { "id": 14, "tasks": ["6"] },
    { "id": 15, "tasks": ["7.1"] },
    { "id": 16, "tasks": ["7.2", "7.3"] },
    { "id": 17, "tasks": ["8.1"] },
    { "id": 18, "tasks": ["8.2"] },
    { "id": 19, "tasks": ["8.3", "8.4"] },
    { "id": 20, "tasks": ["9.1"] },
    { "id": 21, "tasks": ["10.1"] },
    { "id": 22, "tasks": ["10.2"] },
    { "id": 23, "tasks": ["11"] }
  ]
}
```
