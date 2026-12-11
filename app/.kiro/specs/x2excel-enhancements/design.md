# Design Document

## Overview

Report 50053 `HISX2Excel` is a single generic export/import engine driven entirely by data in two tables: `HISExcel Mapping Header` (table 50017, one row per mapping definition) and `HISExcel Mapping` (table 50018, one row per mapped column/field). The report has no mapping-specific AL code; every export or import run is a data-driven interpretation of the mapping tables against a `RecordRef`/`FieldRef` model of the target table(s).

This design covers:

- The **baseline architecture** (Requirements 1-16): how the report is structured today, so the bug fixes in Requirements 17-30 can be described as precise, localized changes against a known structure.
- The **bug fixes** (Requirements 17-30): each one is traced to the exact procedure(s) it touches, the nature of the defect, and the corrected behavior.
- **No new feature requirements exist yet** (the requirements document's "New Feature Requests" section is a placeholder). This design therefore does not introduce new mapping fields, new file formats, or new public procedures beyond what is needed to fix the documented defects. If features are added later, this design will be revised.

This design does not propose changing any AL object directly — it describes the target structure and behavior that a later implementation task will produce. Scope is limited to report 50053 and the two mapping tables; the CSV and XML handler codeunits are treated as black boxes at their existing interface, per the requirements document's stated scope limit.

### Design goals

1. Preserve 100% of the baseline behavior described in Requirements 1-16, except where a bug-fix requirement (17-30) explicitly changes it.
2. Fix each defect with the smallest change that satisfies its acceptance criteria, favoring extraction of small, pure, independently testable helper procedures over large rewrites.
3. Make the previously inconsistent "placeholder substitution" logic (date filter / period filter / key values passed into `Line_View_Formula`) a single shared routine so the %1-%9 convention cannot drift again between call sites.
4. Keep every change localized to report 50053 (and, where a defect lives in table logic reused by the report, to the owning table) so the fix set stays auditable against the bug list.

## Architecture

### Current structure (baseline)

The report has exactly one data item, `Integer` (filtered to `Number = 1`), used only to get a single execution of `OnPreDataItem` / `OnAfterGetRecord` / nothing-else. All real iteration happens manually inside these triggers using `RecordRef`/`FieldRef` and explicit `repeat..until` loops over `HISExcel Mapping` lines and target table records. This is a common AL pattern for "processing-only" reports that need full control over iteration order and do not map 1:1 to a single table.

```mermaid
flowchart TD
    A[SetMainTable / SetViewFromRecord] --> B[OnPreReport]
    B --> C{Company differs?}
    C -->|Yes, declined| Z[CurrReport.Break]
    C -->|No / confirmed| D[Run Pre-Processing Codeunit]
    D --> E[Integer.OnPreDataItem]
    E -->|Import| F[Load file: Excel/CSV/XML into Excel Buffer]
    E -->|Export| G[Resolve View Formula, validate %1/%2/%6/%7]
    F --> H{Debug Mode?}
    G --> I[Integer.OnAfterGetRecord]
    H -->|confirmed| J[PerformFieldImport or PerformFullImport]
    H -->|cancelled| Z
    I --> K[Open Main_Table with merged view]
    K --> L[Write Header Block + Headlines]
    L --> M[For each Main_Table record: write row, detail rows, related lines]
    M --> N[Write totals, close book]
    J --> O[OnPostReport: run Post-Processing Codeunit]
    N --> P[OnPostReport: Excel/CSV/XML export + download]
```

### Key runtime concepts (unchanged by this design)

- **Mapping resolution**: every column is one `HISExcel Mapping` row keyed by (`Report No.`, `Position`). `Field Type` (`Export`, `Input`, `Formula`) decides whether the report reads from a source table, writes a value coming from the import file, or writes a computed Excel formula.
- **View Formula substitution**: both `Mapping_Header."View Formula"` (main table filter) and each `Mapping_Line."View Formula"` (related/detail table filter) are `StrSubstNo` templates with `%1`..`%9` placeholders. The header formula's convention (`%1`/`%2` = parameters, `%6` = date filter, `%7` = period filter) is already consistent today. The **line formula's** convention (`%1`-`%7` = up to 7 key values, `%8` = date filter, `%9` = period filter) is the one broken by Requirement 17 — different call sites build the `StrSubstNo` argument list with a different number and order of arguments.
- **RecordRef/FieldRef indirection**: because the main table, detail table, and any number of related tables are configuration, not compile-time types, the report can only address fields through `RecordRef.Field(FieldNo)` / `FieldRef.Value`. This is why type-specific `case FieldType of 'Date', 'Integer', ...` blocks are repeated in several procedures (export cell writing, import field writing, key value formatting) — each operates on a different `RecordRef`/`FieldRef` pair and cannot share a generic typed helper without first centralizing on `Variant`.
- **Excel Buffer as the universal intermediate format**: for every format (Excel, CSV, XML), the report reads/writes through the temporary `Excel Buffer` record keyed by (`Row No.`, `Column No.`). CSV and XML handlers only translate between their file format and this buffer; the report's own row/column logic is format-agnostic except for the few `if ExMapHeader.XML then` / `if ExMapHeader.CSV then` branches already present.

### Fix architecture: a single placeholder-substitution helper

Requirement 17 is the structural center of the bug-fix set: four different procedures (`InsertMappedField`, `InsertMappedDetails`, `WriteFieldsRelatedToDetail`, and the import-side key resolution in `PerformFieldImport`/`AssignKeyValuesToRecRef`) each build their own `StrSubstNo(..., key1..key7, dateFilter, periodFilter)` call with a different number of arguments. The design introduces one local procedure:

```al
local procedure ResolveLineView(ViewFormulaTemplate: Text; Keys: array[7] of Text[250]; DateFilterText: Text; PeriodFilterText: Text): Text
```

that always supplies exactly 9 arguments (`Keys[1..7]`, `DateFilterText`, `PeriodFilterText`) to `StrSubstNo`, used as the *only* place in the report that resolves a `Mapping_Line."View Formula"`. Every call site in Requirements 17.1-17.4 and 19.1-19.2 is changed to call this helper instead of constructing its own `StrSubstNo` argument list. This turns four previously-divergent code paths into one tested routine plus thin call-site wiring, which is the basis for the Correctness Properties below and keeps the fix auditable (one routine, covered by one property, used everywhere).

Similarly, `GetKeysForRefRec` (which already loops `for i := 1 to 7`) becomes the single place that reads `Related to Field No.` 1-7 into the `Keys` array, fixing Requirement 19 (today `GetKeyValuesForDetail`, a second and separate procedure, hardcodes `pKey7 := Format(RefFieldRef5.Value)`). Rather than fixing `GetKeyValuesForDetail`'s local copy of the same logic, the design has `WriteFieldsRelatedToDetail` call `GetKeysForRefRec`/`FieldNoByIndex` (already correct and already used elsewhere) instead of `GetKeyValuesForDetail`, and `GetKeyValuesForDetail` is removed as dead code once its only caller is migrated. This also serves Requirement 30.1 (no unused procedures) and Requirement 17.3 at the same time.

## Components and Interfaces

The report keeps its existing public interface unchanged (no signature changes, per the baseline requirements being a regression contract):

| Procedure | Role | Requirements |
|---|---|---|
| `SetMainTable(TableNo, FieldNo, ReportNo, Import, Param, ParamCaption, Param2, ParamCaption2)` | Initializes a run from a `Mapping_Header` | 1 |
| `SetViewFromRecord(ReportNo, var RecRef)` | Captures a calling page's filter for merging into the header view | 16 |
| `OnPreReport` / `OnPostReport` | Pre/post-processing codeunit hooks, company confirmation | 13, 14, 29 |
| `Integer.OnPreDataItem` | Parameter validation, file load (import) or header/headline setup (export) | 2, 8, 9, 18 |
| `Integer.OnAfterGetRecord` | Main export loop: row writing, detail rows, new-tab-per-record | 3, 4, 6, 7 |

New or changed **local** procedures (internal, not part of the report's public surface):

| Procedure | Change | Requirements |
|---|---|---|
| `ResolveLineView` (new) | Single %1-%9 substitution point for all `Mapping_Line."View Formula"` evaluations | 17 |
| `ShouldErrorForMissingPlaceholder` (new, pure) | Generalizes the %1/%2/%6/%7-present-but-value-empty check used 4 times in `OnPreDataItem` | 2, 18 |
| `GetKeysForRefRec` (reused, now the only key-resolution path) | `WriteFieldsRelatedToDetail` now calls this instead of `GetKeyValuesForDetail` | 19 |
| `GetKeyValuesForDetail` (removed) | Dead after the above change | 19, 30.1 |
| `GetKeysForRefRecAI` (removed) | Unused duplicate of `GetKeysForRefRec` | 30.1 |
| `ConvertDate` | Year parsing corrected (YYYY vs YY vs neither) | 20 |
| `ConvertDec` | Honors the `Separator` parameter; thousands vs decimal disambiguation by occurrence count | 21 |
| `AssignKeyValuesToRecRef` | GUID/Option read from the computed `CurrValueText`; `KeyNo` bounds-checked; main-key matching also checks `Source Table No.` | 22.2, 23, 25.1-25.3 |
| `PerformFullImport` | GUID read from `CurrCellValueText`; `NextLineNo` reset per record; Option matching uses exact-match helper | 22.1, 23, 25.4 |
| `PerformFieldImport` | Option matching uses exact-match helper; debug `Message` before `ImpReferenceErr` removed | 23, 26 |
| `MatchExactOption` (new, pure) | Single exact-match-by-full-caption helper replacing three ad-hoc `StrPos`-based blocks | 23 |
| `SanitizeSheetName` (new, pure) | Replaces disallowed Excel sheet-name characters and clamps to 31 characters | 24.3, 24.4 |
| New-tab-per-record sheet naming (in `OnAfterGetRecord`) | Buffers the key value *before* switching sheets so the sheet just closed is named with the group's own key, not the next group's | 24.1, 24.2, 24.5 |
| `GetNextLineNo` | Returns `step` when no record exists in view (already correct; kept, validated by the merged property) | 25.5 |
| Language save/restore (wraps `GlobalLanguage` switches) | Original language captured once at report start, restored in `OnPostReport` and on error | 27 |
| Hard-coded texts → `Label` | All user-visible strings | 28 |
| `OnPreReport` ordering | Company confirmation moved before `Pre-Processing Codeunit` run | 29 |

### Component interaction (bug-fix call graph)

```mermaid
flowchart LR
    subgraph Export path
        A1[InsertMappedField] --> R[ResolveLineView]
        A2[InsertMappedDetails] --> R
        A3[WriteFieldsRelatedToDetail] --> R
        R --> K[GetKeysForRefRec]
        A4[OnAfterGetRecord new-tab logic] --> SN[SanitizeSheetName]
    end
    subgraph Import path
        B1[PerformFieldImport] --> R
        B1 --> MO[MatchExactOption]
        B2[PerformFullImport] --> MO
        B2 --> CD[ConvertDate]
        B2 --> CV[ConvertDec]
        B3[AssignKeyValuesToRecRef] --> MO
    end
    subgraph Shared
        PE[ShouldErrorForMissingPlaceholder] --- OnPreDataItem
    end
```

## Data Models

No table or field changes are introduced. The data model section documents the existing shapes the design operates on, because the bug fixes are expressed in terms of them.

### HISExcel Mapping Header (table 50017) — fields relevant to this design

| Field | Type | Role in design |
|---|---|---|
| `Main Table No.` | Integer | Target of the header view formula |
| `Main Field No.` .. `Main Field 7 No.` | Integer | `Main_Key_Fields`; used by `AssignKeyValuesToRecRef`'s corrected matching (Req. 25.3) |
| `View Formula` | Text[250] | Header-level `%1/%2/%6/%7` template; validated by `ShouldErrorForMissingPlaceholder` (Req. 2, 18) |
| `New Tab per Record`, `New Tab Main Field Ref.` | Boolean, Integer | Drive the corrected sheet-naming sequence (Req. 24) |
| `Decimal separator` | Text[1] | Input to the corrected `ConvertDec` (Req. 21) |

### HISExcel Mapping (table 50018) — fields relevant to this design

| Field | Type | Role in design |
|---|---|---|
| `View Formula` | Text[250] | Line-level `%1`-`%9` template; the single substitution point is `ResolveLineView` (Req. 17) |
| `Related to Position`, `Related to Field No.` .. `Related to Field No. 7` | Integer ×8 | Input to `GetKeysForRefRec` / `ResolveLineView`'s `Keys` array (Req. 17, 19) |
| `Field Type` (enum `HISExcelMappingFieldType`: `Export`, `Input`, `Formula`) | Enum | Branch selector, unchanged |
| `Import Deletion` (enum `HISExcelMappingDeleteOption`: `" "`, `Record`, `Field Value`) | Enum | Unchanged; referenced by Req. 11.10-11.11 baseline behavior |
| `Correction Factor`, `Change Sign` | Decimal, Boolean | Unchanged numeric transforms |
| `Import No. Series Code` | Code[20] | Unchanged key-generation source |

### Internal working types (new, local to the report — not persisted)

These are procedure-local variable shapes, introduced only to make the fix's logic unambiguous; they are not new AL types/objects.

```
Keys: array[7] of Text[250]          " key values passed into ResolveLineView, index 1..7 = %1..%7
PlaceholderCheck:
  Placeholder: Text[2]               " '%1', '%2', '%6', or '%7'
  Value: Text                         " ParameterValue / ParameterValue2 / DateFilterText / PeriodFilterText
```

## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system-essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

The prework above classified each bug-fix acceptance criterion. Several criteria describing the same underlying pure routine were merged into one property to avoid redundant, logically-implied tests (e.g., 17.1-17.4 collapse into the single substitution-position property; 19.1-19.2 become one index-parameterized property; 20.1-20.3 become one year-resolution property; 21.1-21.5 become the single round-trip property the requirements document itself already states; 23.1-23.4 become one exact-match property; 24.3-24.4 become one sanitize-and-clamp property; 25.5 is folded into the increment property).

### Property 1: Line view substitution places keys at %1-%7 and filters at %8-%9

*For any* array of seven key text values (each independently empty or non-empty) and *any* date filter text and period filter text, resolving a line view template of `"%1|%2|%3|%4|%5|%6|%7|%8|%9"` through `ResolveLineView` SHALL yield a string whose 9 pipe-separated segments equal, in order, the seven key values followed by the date filter text and the period filter text.

**Validates: Requirements 17.1, 17.2, 17.3, 17.4**

### Property 2: Missing-placeholder export validation is consistent across all four placeholders

*For any* header view formula text, *any* placeholder in the set `{%1, %2, %6, %7}`, and *any* corresponding value text, `ShouldErrorForMissingPlaceholder(formula, placeholder, value)` SHALL return true if and only if the formula contains the placeholder substring and the value is empty.

**Validates: Requirements 2.1, 2.2, 2.3, 18.1**

### Property 3: Related-field key resolution is index-complete for all 7 positions

*For any* `HISExcel Mapping` line and *any* assignment of its `Related to Field No.` through `Related to Field No. 7` fields (each independently zero or a valid field number), resolving its keys via `GetKeysForRefRec`/`FieldNoByIndex` SHALL set key position *n* (for *n* = 1 to 7) to the formatted value of the field referenced by `Related to Field No. n` when that field number is non-zero, and to an empty text otherwise.

**Validates: Requirements 19.1, 19.2**

### Property 4: Date parsing year resolution follows YYYY/YY/neither precedence

*For any* formula text and *any* input text:
- if the formula contains `YYYY` at some position, the parsed year SHALL equal the integer value of the 4 characters of the input text at that position;
- otherwise, if the formula contains `YY` at some position, the parsed year SHALL equal `2000 +` the integer value of the 2 characters of the input text at that position;
- otherwise, the parsed year SHALL equal the year component of the reference date passed to the parser.

**Validates: Requirements 20.1, 20.2, 20.3**

### Property 5: Decimal separator conversion round-trips

*For any* decimal value and *any* chosen separator character, formatting the value as text using that character as either a thousands separator (multiple occurrences) or a decimal separator (single occurrence), then passing the text through `ConvertDec` with that separator and evaluating the result as a Decimal, SHALL yield a value equal to the original decimal value. *For any* text containing no occurrence of the given separator character, `ConvertDec` SHALL return the text unchanged.

**Validates: Requirements 21.1, 21.2, 21.3, 21.4, 21.5**

### Property 6: GUID and Option import read the computed current value, not incidental buffer state

*For any* valid GUID text assigned to `CurrCellValueText` (in `PerformFullImport`) while the Excel buffer's last-read cell holds a different, unrelated GUID-shaped text, the field SHALL be set to the GUID parsed from `CurrCellValueText`. *For any* option caption list and *any* value assigned to `CurrValueText` (in `AssignKeyValuesToRecRef`) while the Excel buffer's last-read cell holds a different, unrelated caption, the matched/assigned option SHALL be the one matching `CurrValueText`.

**Validates: Requirements 22.1, 22.2**

### Property 7: Option matching is exact and position-correct, with no stale carry-over

*For any* comma-separated list of option captions and *any* probe text:
- if the probe text equals one of the captions exactly, the match SHALL select that caption's zero-based position in the list;
- if the probe text is a strict substring of a caption but not equal to any caption, no match SHALL be accepted (the field SHALL remain unchanged);
- the computed match position for a given (caption list, probe) pair SHALL be independent of whatever match position was computed for a prior, unrelated (caption list, probe) pair in the same import run.

**Validates: Requirements 23.1, 23.2, 23.3, 23.4**

### Property 8: Sheet names are grouped by the key of the rows written to them

*For any* sequence of main-key text values (possibly with repeated runs representing "same sheet" groups), running the new-tab-per-record grouping logic and recording, for each emitted sheet, the key value used as its name alongside the set of input rows actually written to it, SHALL yield a name for every sheet equal to the single key value shared by all rows written to that sheet.

**Validates: Requirements 24.1, 24.2**

### Property 9: Sheet name sanitization removes disallowed characters and clamps length

*For any* input text, the sanitized sheet name produced by `SanitizeSheetName` SHALL:
- contain none of the characters `: \ / ? * [ ]`, each having been replaced by `_` at the same position;
- have length at most 31;
- equal the character-substituted input exactly when that substituted input's length is at most 31, and equal its first 31 characters otherwise.

**Validates: Requirements 24.3, 24.4**

### Property 10: Key array writes never exceed 7 positions

*For any* sequence of N candidate key-field assignments (N >= 0) presented to the key-writing logic, the logic SHALL write to at most 7 key positions, and SHALL raise an error (rather than write past position 7) if and only if N > 7 key-eligible fields were presented.

**Validates: Requirements 25.1, 25.2**

### Property 11: Main-key field matching requires both field number and source table match

*For any* `HISExcel Mapping` line whose `Source Field No.` numerically equals one of the `Main_Key_Fields`, the line SHALL be treated as a main-key line if and only if its `Source Table No.` also equals the `Main_Table` number; a matching field number on a different table SHALL NOT be treated as a main-key line.

**Validates: Requirements 25.3**

### Property 12: Next-line-number computation is reset per record and otherwise increments by its step

*For any* two independent "find next line number" invocations with potentially different existing-record states and the same or different step values, SHALL return `step` when no matching record exists in the view, and SHALL return `last existing line number + step` when one exists; the result for one invocation SHALL NOT depend on the result computed for a prior invocation (no residual state carried between records).

**Validates: Requirements 25.4, 25.5**

### Property 13: Pre-processing codeunit runs exactly when the company confirmation is affirmative

*For any* combination of (`Mapping_Header.Company` blank-or-not, company matches current company or not, user confirms or declines when asked), the Pre-Processing Codeunit SHALL be invoked if and only if no confirmation was required, or a confirmation was required and the user confirmed.

**Validates: Requirements 29.1, 29.2**

### Properties not applicable / covered by non-PBT testing

The following bug-fix requirements are not expressed as correctness properties because they describe static code structure, UI/text content, or single-scenario state transitions rather than a universal input/output relationship (see prework for the per-criterion reasoning):

- **17.5** (tooltip text content) — verified by reading the field `ToolTip` properties; no executable property.
- **22.3** (GUID parse failure error content) — example/edge-case test asserting one error is raised naming row and column.
- **23.3** (unmatched-option user message content) — example test for message content; the "leave unchanged" behavior itself is covered by Property 7.
- **24.5** (static sheet name when the per-record feature is off) — example test, single configuration branch.
- **26.1-26.2** (remove debug `Message`, error content) — example/integration test: trigger an ambiguous reference and assert exactly one error with no preceding message.
- **27.1-27.3** (language save/restore) — the save/restore helper's pure logic is covered by an example test over a small set of language ID pairs (BC has a small, fixed set of installed languages, so exhaustive example coverage is more appropriate than generated input); the end-to-end "restored even after mid-run error" behavior requires an integration test that forces a report error and inspects `GlobalLanguage()` afterward.
- **28.1-28.4** (labels, no analyzer warnings) — verified by the AL compiler and the existing `.CodeAnalysis\kvscodingguide.ruleset.json` analyzers, not by test input generation.
- **30.1-30.4** (no unused procedures, no commented code, correct pragmas, same output after cleanup) — 30.1-30.3 are static/compiler checks; 30.4 is a characterization/snapshot requirement run against a handful of representative existing mappings, not a generated-input property.

## Error Handling

Baseline error handling (Requirements 2, 4.10 implicitly, 9.4-9.5, 10.1-10.2, 11.8, 16.2, 16.6) already raises `Error()` with descriptive text at well-defined points; this design keeps every existing error trigger point and error condition, and adds or adjusts the following:

| Condition | Requirement | Handling |
|---|---|---|
| Header view formula references `%7` but `Period_Filter_Text` is empty | 18.1 | New `Error()` call in `OnPreDataItem`, parallel to the existing `%1`/`%2`/`%6` checks, built from the shared `ShouldErrorForMissingPlaceholder` predicate |
| GUID text in `PerformFullImport` is not a valid GUID | 22.3 | `Evaluate` failure wrapped so the raised error names the current row and column (today an unguarded `Evaluate` would raise BC's generic evaluate error without row/column context) |
| No option caption matches the cell value | 23.3 | A warning-level `Error()`/message naming row, column and value is raised instead of silently skipping (this is an adopted, previously-open behavior change; see Items Needing Confirmation in requirements.md) |
| `KeyNo` would exceed 7 in `AssignKeyValuesToRecRef` | 25.2 | New `Error()` naming the `Mapping_Header` number, raised before any out-of-bounds array write |
| Ambiguous import reference (view matches >1 record) | 26.1 | Existing `ImpReferenceErr` kept; the preceding diagnostic `Message()` call is removed so only one error reaches the user |
| Report ends (normally or via `Error()`) after switching `GlobalLanguage` | 27.2 | Original language is captured once before any switch and restored both in `OnPostReport` and via the natural unwind on `Error()` — AL rolls back global state changes made after the last commit on an unhandled error only for database changes, not for `GlobalLanguage`, so the restore must happen in an explicit "always runs" path; where BC has no `finally`, this is achieved by performing the restore at the start of every subsequent language-sensitive section and at the single exit point in `OnPostReport`, plus documenting that a mid-run crash before `OnPostReport` is the one case that cannot self-heal without a session-level safeguard (noted as a residual limitation, not silently ignored) |
| Table mismatch in `SetViewFromRecord` | 16.2 (baseline, unchanged) | Existing `TableMismatchErr` kept as-is |

All new error texts are added as `Label` variables per Requirement 28, with the existing English wording preserved as the source text where an equivalent message already exists informally in the code (e.g., the `%1`/`%2`/`%6` validation messages already use hard-coded German text today; Requirement 28 converts them to labels without changing the shown text).

## Testing Strategy

### Why property-based testing applies here

Report 50053 is unusually well suited to PBT for a UI-triggered BC report: most of its defects live in small, extractable, pure (or easily mockable) helper routines — string substitution, string sanitization, date/decimal text parsing, exact-match lookup, bounds-checked array writes — that take structured input and return a value or raise an error, independent of the database. The design deliberately extracts these as named local procedures (`ResolveLineView`, `ShouldErrorForMissingPlaceholder`, `ConvertDate`, `ConvertDec`, `MatchExactOption`, `SanitizeSheetName`, `GetNextLineNo`) specifically so each can be driven with 100+ generated inputs without needing a live BC company, table data, or file I/O.

The parts of the report that are NOT good PBT candidates — RecordRef/company/session interactions, file format round-trips through the CSV/XML handlers, UI confirmation dialogs, analyzer/compiler checks — are covered by integration, example-based, and static-analysis testing instead, per the "Properties not applicable" list above.

### Property-based testing

- **Library**: AL has no first-party property-based testing framework. The design uses **AL Test Toolkit's standard `Library - Random` / `Library - Assert`** combined with a hand-rolled bounded-iteration loop (`for i := 1 to 100`) inside a single test method per property, generating inputs via `LibraryRandom` (random text, random decimals, random GUIDs, random integers for lengths/positions) and `LibraryUtility` for random text generation. This is the closest BC-native equivalent to a property-based testing library and avoids introducing an external, unsupported dependency into an AL app. Each property test method is tagged in its doc comment with the design property it verifies and runs a minimum of 100 iterations per the testing strategy requirements.
- **Tag format**: every property test method includes a comment: `// Feature: x2excel-enhancements, Property {number}: {property title}`.
- **Isolation**: properties that would otherwise require a `RecordRef` to a real table (Properties 3, 6, 10, 11, 12, 13) are tested against a small temporary helper table or temporary records created in the test codeunit, so iteration count stays cheap and no shared company data is mutated.
- **Properties 1, 2, 4, 5, 7, 9** are pure string/number functions and are tested directly with generated text/decimal inputs, no BC objects required.

| Property | Test subject | Generated inputs |
|---|---|---|
| 1 | `ResolveLineView` | Random text for each of 7 keys (including empty), random date/period filter text |
| 2 | `ShouldErrorForMissingPlaceholder` | Random formula text with/without each placeholder substring; random empty/non-empty value |
| 3 | `GetKeysForRefRec` / `FieldNoByIndex` | Random zero/non-zero `Related to Field No.` 1-7 on a temporary mapping line |
| 4 | `ConvertDate` | Random formula strings with YYYY, YY-only, or neither; random digit substrings |
| 5 | `ConvertDec` | Random `Decimal` values, random separator character, random grouping |
| 6 | GUID/Option read paths | Random GUID/caption pairs with a deliberately mismatched buffer "last cell" |
| 7 | `MatchExactOption` | Random caption lists, random probe strings (exact / substring / unrelated) |
| 8 | New-tab grouping logic | Random grouped key sequences |
| 9 | `SanitizeSheetName` | Random strings mixing allowed and disallowed characters, random lengths |
| 10 | Key-writing bounds check | Random N in [0, 15] candidate key fields |
| 11 | Main-key matching | Random (table, field) pairs, some colliding by field number across tables |
| 12 | `GetNextLineNo` | Random existing/absent last record, random step values |
| 13 | Pre-processing gating | Random (blank/non-blank company, match/mismatch, confirm/decline) combinations |

### Unit and integration testing

- **Unit tests** (example-based, 1-3 cases each) cover: the specific error message content for Requirements 18.1, 22.3, 23.3, 26.1-26.2; the static-configuration branch of Requirement 24.5; the language save/restore helper over BC's installed language set (27.1-27.3); the `GetNextLineNo` base case explicitly (25.5, as a concrete example alongside its Property 12 coverage).
- **Integration tests** cover: a full export run against a representative mapping with detail lines and related lines (exercises Properties 1, 3, 8 end-to-end against real `RecordRef` data); a full import run (`PerformFieldImport` and `PerformFullImport`) against representative Excel buffers (exercises Properties 6, 7, 10, 11, 12 end-to-end); the company-confirmation-then-pre-processing sequence against a second company (Requirement 29, end-to-end version of Property 13); forcing a mid-run error and asserting `GlobalLanguage()` is restored (Requirement 27, end-to-end).
- **Characterization/snapshot tests** (Requirement 30.4): before the code-hygiene cleanup, capture the exported `Excel Buffer` content (or downloaded file bytes) for 2-3 representative existing mappings; after the cleanup, re-run the same mappings and assert identical output except for the specific cells affected by Requirements 17-29's intentional corrections.
- **Static checks** (Requirements 17.5, 28, 30.1-30.3): AL compiler build, the existing `AppSourceCop.json` / `.CodeAnalysis\kvscodingguide.ruleset.json` analyzers, and a manual/tooling check that `ToolTip` text on the affected fields states the %-position convention.
