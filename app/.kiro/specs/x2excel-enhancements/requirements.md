# Requirements Document

## Introduction

Report 50053 HISX2Excel (`src/report/50053.X2Excel.Rep.al`) is a configurable export and import engine for Business Central. It is driven by a mapping definition stored in table 50017 "HISExcel Mapping Header" and its lines in table 50018 "HISExcel Mapping". It supports Excel, CSV and XML as file formats.

This spec has three parts:

1. Baseline requirements (Requirements 1 to 16). They document the CURRENT behavior of the report. They are the regression contract. A baseline requirement may only change through an explicit later decision.
2. Bug fix requirements (Requirements 17 to 30). Each one describes the CORRECT behavior and the defect it removes. Each defect was verified against the source code.
3. A placeholder section for new features. These have not been specified yet.

Scope note: this spec describes requirements only. No AL object is changed by creating this document. The CSV handler (codeunit HISX2ExcelCSVHandler) and XML handler (codeunit HISX2ExcelXMLHandler) are documented only at their interface with the report, because their internals were not reviewed.

### Placeholder convention used by the requirements

The code and the field tooltips use two placeholder schemes. They are consistent with each other, and the bug fixes in Requirements 17 and 18 restore them:

- Header View Formula (table 50017): %1 = Parameter Value, %2 = Parameter Value 2, %6 = Date Filter, %7 = Period Filter.
- Line View Formula (table 50018): %1 to %7 = key values of the related record, %8 = Date Filter, %9 = Period Filter.

This convention is an assumption taken from the tooltips. Confirm it during review.

## Glossary

- **X2Excel_Report**: Report 50053 HISX2Excel.
- **Mapping_Header**: A record of table 50017 "HISExcel Mapping Header". It defines one export/import definition, identified by "Nr.".
- **Mapping_Line**: A record of table 50018 "HISExcel Mapping". It defines one column, identified by "Report No." and Position.
- **Main_Table**: The table given by Mapping_Header."Main Table No.".
- **Detail_Table**: The table given by Mapping_Header."Detail Table No.".
- **Main_Key_Fields**: The up to seven fields "Main Field No." and "Main Field 2 No." to "Main Field 7 No." of the Mapping_Header.
- **Header_View_Formula**: The field "View Formula" of the Mapping_Header. It filters the Main_Table on export.
- **Line_View_Formula**: The field "View Formula" of a Mapping_Line. It filters the source table of that line.
- **Parameter_Value**: The text entered on the request page for Parameter Value, or the default from the Mapping_Header.
- **Parameter_Value_2**: The text entered on the request page for Parameter Value 2.
- **Date_Filter_Text**: The date filter text from the request page, defaulting to Mapping_Header."Date Filter".
- **Period_Filter_Text**: The period range computed from Mapping_Header."Period Filter" and WorkDate.
- **Excel_Buffer**: The temporary "Excel Buffer" record that holds all cells for export and import.
- **Field_Type**: The enum HISExcelMappingFieldType on a Mapping_Line. Its values used by the report are Export, Input and Formula.
- **Header_Block**: Rows 1 to 4 of the export, holding Report Nr., Name, Datum and UserID.
- **Record_ID_Column**: The column after the last mapped Position. It holds the RecordId of each exported record.
- **Page_Filter_View**: The filter view string of a RecordRef passed to X2Excel_Report through SetViewFromRecord.
- **Debug_Mode**: Mapping_Header."Debug Mode".
- **Pre_Processing_Codeunit**: The codeunit given by Mapping_Header."Pre-Processing Codeunit".
- **Post_Processing_Codeunit**: The codeunit given by Mapping_Header."Post-Processing Codeunit".
- **CSV_Handler**: Codeunit HISX2ExcelCSVHandler.
- **XML_Handler**: Codeunit HISX2ExcelXMLHandler.
- **Mapping_Name**: A name derived from a mapping, for example a sheet name.
- **Maintainer**: The developer who maintains the HISBC28 app.
- **End_User**: The Business Central user who runs an export or an import.

## Requirements

### Requirement 1: Initialize a run from a mapping

**User Story:** As an End_User, I want to start the report for a defined mapping, so that the right export or import runs.

#### Acceptance Criteria

1. WHEN SetMainTable is called with a Mapping_Header number, THE X2Excel_Report SHALL load the Mapping_Header with that number.
2. WHEN SetMainTable is called, THE X2Excel_Report SHALL take the captions of the parameter fields and of the date filter field from the Mapping_Header.
3. WHEN SetMainTable is called, THE X2Excel_Report SHALL initialize Date_Filter_Text from Mapping_Header."Date Filter".
4. WHILE the run is an import and Mapping_Header."Parameter Field No." is 0, THE X2Excel_Report SHALL skip the request page.
5. WHILE Mapping_Header."Parameter Field No." is not 0, THE X2Excel_Report SHALL show the Parameter Value field on the request page.
6. THE X2Excel_Report SHALL always show the Date Filter Text field on the request page.
7. WHEN the user looks up Parameter Value, THE X2Excel_Report SHALL open the Main_Table page and return the value of the field "Parameter Field No." of the selected record, formatted in language 1033.
8. WHEN the user looks up Parameter Value 2, THE X2Excel_Report SHALL return the value of the field "Parameter Field No. 2" of the selected record, formatted in language 1033.

### Requirement 2: Validate export parameters

**User Story:** As an End_User, I want a clear message when a required parameter is missing, so that I do not export wrong data.

#### Acceptance Criteria

1. IF the Header_View_Formula contains %1 and Parameter_Value is empty, THEN THE X2Excel_Report SHALL stop the export with an error that asks for the parameter value.
2. IF the Header_View_Formula contains %2 and Parameter_Value_2 is empty, THEN THE X2Excel_Report SHALL stop the export with an error that asks for parameter value 2.
3. IF the Header_View_Formula contains %6 and Date_Filter_Text is empty, THEN THE X2Excel_Report SHALL stop the export with an error that asks for a date filter.
4. WHEN an export starts, THE X2Excel_Report SHALL compute Period_Filter_Text from Mapping_Header."Period Filter" and WorkDate.
5. WHILE Mapping_Header."Period Filter" is blank, THE X2Excel_Report SHALL set Period_Filter_Text to an empty text.
6. WHEN Mapping_Header."Period Filter" is Day, Week, Month, Quarter or Year, THE X2Excel_Report SHALL set Period_Filter_Text to the range from period start to period end of the period of that type that contains WorkDate.

### Requirement 3: Export of main table records

**User Story:** As an End_User, I want the Main_Table records written to a sheet, so that I can work with them in Excel.

#### Acceptance Criteria

1. WHEN an export runs, THE X2Excel_Report SHALL open the Main_Table in the company selected by Mapping_Header.Company, or in the current company when Company is blank.
2. WHEN an export runs, THE X2Excel_Report SHALL apply the Header_View_Formula, with %1 replaced by Parameter_Value, %2 by Parameter_Value_2, %6 by Date_Filter_Text and %7 by Period_Filter_Text, as the view of the Main_Table.
3. WHERE Mapping_Header."Key Index" is not 0, THE X2Excel_Report SHALL sort the Main_Table by that key.
4. IF no Main_Table record matches the view, THEN THE X2Excel_Report SHALL stop with an error that names the active filters.
5. WHEN a Main_Table record is exported, THE X2Excel_Report SHALL write one row with the Mapping_Line values in the column given by Position.
6. WHEN a Main_Table record is exported, THE X2Excel_Report SHALL write the RecordId of the record to the Record_ID_Column.
7. WHILE Mapping_Header."No Header Info" is false, THE X2Excel_Report SHALL write the Header_Block and the column headlines, with the first data row at row 7.
8. WHILE Mapping_Header."No Header Info" is true, THE X2Excel_Report SHALL write the column headlines in row 1 and the first data row at row 2.
9. WHEN a Mapping_Line has "Hide Column", "Bold", "Itallic" or "Underline" set, THE X2Excel_Report SHALL carry the formatting flags into the written cells where the flags apply to the cell.
10. WHEN the export finishes for Excel, THE X2Excel_Report SHALL write the sheet with the Mapping_Header description as the sheet name and offer the file for download.

### Requirement 4: Cell value formatting on export

**User Story:** As an End_User, I want values written with the right cell type, so that Excel can calculate with them.

#### Acceptance Criteria

1. WHEN a source field of type Integer is exported, THE X2Excel_Report SHALL write a number cell with format `#0`.
2. WHEN a source field of type Decimal is exported, THE X2Excel_Report SHALL write a number cell with format `#,##0.00`.
3. WHEN a source field of type Code, Text or Option is exported, THE X2Excel_Report SHALL write a text cell.
4. WHEN a source field of type Date or DateTime is exported, THE X2Excel_Report SHALL write a date cell.
5. WHEN a source field of type Boolean is exported, THE X2Excel_Report SHALL write the formatted Boolean value as a text cell.
6. WHEN a source field of type GUID is exported from a main-level line, THE X2Excel_Report SHALL write the formatted GUID as a text cell.
7. WHERE a Mapping_Line has "Change Sign" set, THE X2Excel_Report SHALL multiply exported Integer and Decimal values by -1 and invert exported Boolean values.
8. WHEN the source field is a FlowField, THE X2Excel_Report SHALL calculate the field before export, and for main-level lines SHALL apply Date_Filter_Text as the field filter.
9. WHERE a Mapping_Line has "Count" set, THE X2Excel_Report SHALL write the number of records that match the Line_View_Formula.
10. WHERE a Mapping_Line has "Find last Record" set, THE X2Excel_Report SHALL read the value from the last matching record, and otherwise from the first matching record.
11. WHILE a main-level line exports an Integer or Decimal field and a Detail_Table is defined, THE X2Excel_Report SHALL write the sum of the field over the matching records (FieldRef.CalcSum).
12. WHEN a Mapping_Line has Field_Type Formula, THE X2Excel_Report SHALL write the Formula text as an Excel formula after replacing %1 with the current row number and %2 with the main row number.
13. WHERE a Mapping_Line has "Add Totals" set, THE X2Excel_Report SHALL write a SUM formula over the exported rows of that column in the row below the last data row.

### Requirement 5: Line View Formula and related lines

**User Story:** As a Maintainer, I want lines to be linked to other lines, so that I can read related tables.

#### Acceptance Criteria

1. WHEN a Mapping_Line has "Related to Position" set, THE X2Excel_Report SHALL read the key values from the related line's record using the "Related to Field No." fields 1 to 7.
2. WHEN a Mapping_Line has "Related to Position" set, THE X2Excel_Report SHALL replace %1 to %7 of the Line_View_Formula with those key values.
3. WHEN a Mapping_Line has no "Related to Position", THE X2Excel_Report SHALL replace %1 to %7 of the Line_View_Formula with the key values of the current Main_Table record.
4. WHEN a related line itself has "Related to Position", THE X2Excel_Report SHALL resolve the chain recursively up to the main level.
5. WHEN a key value list is built from the related record, THE X2Excel_Report SHALL fill unused key positions with empty text.
6. WHEN the Line_View_Formula of a line matches no record, THE X2Excel_Report SHALL skip the cell and keep the column position.
7. WHEN a Mapping_Line validates "Source Table No." and the table is the Main_Table, THE Mapping_Line SHALL build the Line_View_Formula from the Main_Key_Fields as `WHERE(<Field>=CONST(%n),...)`.
8. WHEN a Mapping_Line validates "Source Table No." and the table is not the Main_Table, THE Mapping_Line SHALL copy the Line_View_Formula and the "Related to" values from the last other line of the same table.
9. IF a line without "Detail Total", "Find first Record" or "Find last Record" is related to a Detail_Table record and its view matches a number of records other than one, THEN THE X2Excel_Report SHALL stop with an error that names the filter.

### Requirement 6: Detail table export

**User Story:** As an End_User, I want child records listed under each main record, so that I can see the full document.

#### Acceptance Criteria

1. WHILE Mapping_Header."Detail Table No." is not 0 and the format is Excel or CSV, THE X2Excel_Report SHALL write the detail rows below each main row.
2. WHEN detail rows are written, THE X2Excel_Report SHALL write one row for each Detail_Table record and the RecordId of the record in the Record_ID_Column.
3. WHEN detail rows are written, THE X2Excel_Report SHALL write the lines whose "Related to Position" points to the detail line, in the row of the detail record.
4. WHERE a detail Mapping_Line has "Add Totals" set, THE X2Excel_Report SHALL write a SUM formula in the main row over the detail rows of that column.
5. WHERE a Mapping_Line has "Detail Total" set, THE X2Excel_Report SHALL require "Related to Position" and SHALL write the sum of the field over the matching detail records.
6. WHEN Mapping_Header."Detail Table No." is 0 or the format is XML, THE X2Excel_Report SHALL skip the detail section.

### Requirement 7: New tab per record

**User Story:** As an End_User, I want one sheet per main key value, so that each key is easy to find.

#### Acceptance Criteria

1. WHERE Mapping_Header."New Tab per Record" is set, THE X2Excel_Report SHALL start a new sheet when the value of the first Main_Key_Field changes.
2. WHERE Mapping_Header."New Tab per Record" is set, THE X2Excel_Report SHALL write the Header_Block, the headlines and the totals on each sheet.
3. WHERE Mapping_Header."New Tab Main Field Ref." matches one of the Main_Key_Fields, THE X2Excel_Report SHALL take the sheet name value from that field.
4. WHERE Mapping_Header."New Tab Main Field Ref." is 0, THE X2Excel_Report SHALL take the sheet name value from the first Main_Key_Field.
5. WHEN all records are written, THE X2Excel_Report SHALL write the last sheet and download the workbook.

### Requirement 8: CSV and XML formats

**User Story:** As an End_User, I want to export and import CSV and XML with the same mapping, so that I can exchange data with other systems.

#### Acceptance Criteria

1. WHERE Mapping_Header.CSV is set, THE X2Excel_Report SHALL export through CSV_Handler.ExportCSVFromExcelBuffer.
2. WHERE Mapping_Header.XML is set, THE X2Excel_Report SHALL export through XML_Handler.ExportXMLFromExcelBuffer with Parameter_Value and Parameter_Value_2.
3. WHERE Mapping_Header.XML is set, THE X2Excel_Report SHALL skip the Excel cell mapping of the main row.
4. WHEN Mapping_Header.XML is validated, THE Mapping_Header SHALL set "No Header Info", set "First Data Row" to 1 when it is 0, and set "XML Stylesheet URL" to the description without blanks plus `.xsl` when it is empty.
5. WHERE Mapping_Header.CSV is set and the Header_View_Formula is empty, THE X2Excel_Report SHALL import through CSV_Handler.ImportCSVToExcelBuffer.
6. WHERE Mapping_Header.CSV is set and the Header_View_Formula is not empty, THE X2Excel_Report SHALL import through CSV_Handler.ImportCSVWithBlob.
7. WHERE Mapping_Header.XML is set, THE X2Excel_Report SHALL import through XML_Handler.ImportXMLToExcelBuffer.
8. WHERE Mapping_Header.XML is set, "No Header Info" is false and "First Data Row" is 0, THE X2Excel_Report SHALL set "First Data Row" to 1 before the import.
9. WHEN Mapping_Header.ReadXMLDefinitionFromFile is run, THE Mapping_Header SHALL replace all Mapping_Lines with lines created from the attributes and child elements of the first record element of the uploaded XML file.

### Requirement 9: Excel file import into the buffer

**User Story:** As an End_User, I want to select an Excel file and sheet, so that its content can be imported.

#### Acceptance Criteria

1. WHEN an Excel import runs, THE X2Excel_Report SHALL ask the user for an .xlsx file.
2. WHERE Mapping_Header."Import Sheet Name" is not empty, THE X2Excel_Report SHALL read that sheet.
3. WHILE Mapping_Header."Import Sheet Name" is empty, THE X2Excel_Report SHALL let the user select the sheet.
4. IF the workbook cannot be opened, THEN THE X2Excel_Report SHALL stop with the returned error text.
5. WHEN the company on the Mapping_Header is not blank and differs from the current company, THE X2Excel_Report SHALL stop the import with a field error on Company.
6. WHEN Mapping_Header.ReadDefinitionFromFile is run, THE Mapping_Header SHALL require "Header Row No.", replace all Mapping_Lines after confirmation, and create one line for each cell of the header row.

### Requirement 10: Import validation and file check

**User Story:** As an End_User, I want the report to refuse a wrong file, so that data is not imported through the wrong mapping.

#### Acceptance Criteria

1. WHILE "Import Only" is false and "No Header Info" is false, THE X2Excel_Report SHALL read the report number from cell row 1, column 2 and compare it with the Mapping_Header number.
2. IF the report number in the file differs from the Mapping_Header number, THEN THE X2Excel_Report SHALL stop with an error that names both numbers.
3. WHEN the import finishes, THE X2Excel_Report SHALL close the workbook.
4. WHEN the import changed fields, THE X2Excel_Report SHALL show the number of changed values.
5. WHEN the import deleted records, THE X2Excel_Report SHALL show the number of deleted records.

### Requirement 11: Field import into existing records (PerformFieldImport)

**User Story:** As an End_User, I want to update existing records from a file, so that I can change data in bulk.

#### Acceptance Criteria

1. WHILE "Import Only" is false, THE X2Excel_Report SHALL use PerformFieldImport.
2. WHEN "First Data Row" is not 0, THE X2Excel_Report SHALL start at that row.
3. WHILE "First Data Row" is 0, THE X2Excel_Report SHALL start after row 6, or after the row number given by the first character of the Header_View_Formula when that character is a digit.
4. WHEN a Mapping_Line has Field_Type Input, THE X2Excel_Report SHALL identify the target record from the RecordId in the Record_ID_Column when "Import Reference Column No." is 0 and the cell is filled.
5. IF the RecordId in the Record_ID_Column does not exist, THEN THE X2Excel_Report SHALL skip that cell.
6. WHEN the Record_ID_Column is empty, THE X2Excel_Report SHALL find the target record through the Main_Key_Fields read from the row.
7. WHEN the target record is found through the key fields and does not exist for a table that is not the Main_Table, THE X2Excel_Report SHALL insert it using AssignKeyValuesToRecRef and Insert with the "Run Insert Trigger" setting.
8. IF the view of the target matches more than one record, THEN THE X2Excel_Report SHALL stop with an import reference error.
9. WHEN a cell value differs from the current field value, THE X2Excel_Report SHALL write the new value, with Validate when "Validation" is set, and increase the changed-value count.
10. WHERE "Import Deletion" is Record, THE X2Excel_Report SHALL delete the target record and count it as deleted.
11. WHERE "Import Deletion" is "Field Value", THE X2Excel_Report SHALL set the target field to its blank value.
12. WHERE "Change Sign" or "Correction Factor" is set on a numeric line, THE X2Excel_Report SHALL apply the sign change and the factor to the imported value.
13. WHERE Mapping_Header."Decimal separator" is not blank and "Decimal Conversion" is set, THE X2Excel_Report SHALL convert the text with ConvertDec before evaluating it as a Decimal.
14. WHEN a Boolean cell contains JA, YES, TRUE or 1 (case-insensitive), THE X2Excel_Report SHALL set the field to true, and otherwise to false.
15. WHEN a value is imported into a Text or Code field, THE X2Excel_Report SHALL cut the value to the field length.

### Requirement 12: Full import of new records (PerformFullImport)

**User Story:** As an End_User, I want to create new records from a file, so that I can load master or journal data.

#### Acceptance Criteria

1. WHILE "Import Only" is true, THE X2Excel_Report SHALL use PerformFullImport.
2. WHEN PerformFullImport runs, THE X2Excel_Report SHALL create one Main_Table record for each row of the import range.
3. WHEN the Header_View_Formula is not empty, contains no WHERE and the format is not CSV, THE X2Excel_Report SHALL read the range settings from its comma-separated parts: part 1 = number of rows to skip, part 2 = `<` to count only rows with data, part 3 = data column.
4. WHEN "First Data Row" is not 0, THE X2Excel_Report SHALL start at that row and SHALL use "Import Reference Column No." as the row-detection column when it is not 0.
5. WHEN the buffer has no data in the import range, THE X2Excel_Report SHALL show a message and finish.
6. WHEN a new record is created, THE X2Excel_Report SHALL first assign the Main_Key_Fields in "Import Order" through AssignKeyValuesToRecRef.
7. WHILE "Delayed Insert" is false, THE X2Excel_Report SHALL insert the record after the key assignment, and SHALL modify it instead when the insert fails and "Run Insert Trigger" is false.
8. WHILE "Delayed Insert" is true, THE X2Excel_Report SHALL insert the record after all fields are assigned.
9. WHEN a Mapping_Line has Field_Type Export, THE X2Excel_Report SHALL assign a constant from the Formula: %1 = Parameter_Value, %2 = Parameter_Value_2, %6 = Date_Filter_Text (or the Header date filter when empty), otherwise the Formula text.
10. WHEN the Formula of an Export line contains `$`, THE X2Excel_Report SHALL read the value from the referenced buffer cell, with `/` joining several cells.
11. WHERE "Skip Record when empty" is set and the value is empty, THE X2Excel_Report SHALL delete the new record and continue with the next row.
12. WHEN a field of Enum type receives a value, THE X2Excel_Report SHALL match the value against the enum value caption or name.
13. WHEN a Date line has a Formula without `%`, THE X2Excel_Report SHALL read day, month and year from the cell text at the positions of DD, MM, YY or YYYY in the Formula (ConvertDate).
14. WHERE "Import No. Series Code" is set on a key line of a non-Integer field, THE X2Excel_Report SHALL take the next number from that number series with WorkDate.
15. WHEN an Integer key field has an empty Formula, THE X2Excel_Report SHALL use the next line number with step 10000, and a numeric Formula as the step; a Formula starting with `#` SHALL be used as the literal value.

### Requirement 13: Company handling

**User Story:** As an End_User, I want to be warned when data comes from another company, so that I do not export wrong data.

#### Acceptance Criteria

1. WHERE Mapping_Header.Company is not blank and differs from the current company, THE X2Excel_Report SHALL ask for confirmation before it exports.
2. IF the user declines the company confirmation, THEN THE X2Excel_Report SHALL stop the run.
3. WHEN the user confirms, THE X2Excel_Report SHALL read all tables from the selected company.

### Requirement 14: Pre- and post-processing codeunits

**User Story:** As a Maintainer, I want to hook custom logic before and after a run, so that I can adapt the mapping.

#### Acceptance Criteria

1. WHERE Mapping_Header."Pre-Processing Codeunit" is not 0, THE X2Excel_Report SHALL run that codeunit in OnPreReport.
2. WHERE Mapping_Header."Post-Processing Codeunit" is not 0 and the run is an import, THE X2Excel_Report SHALL run that codeunit in OnPostReport.
3. WHEN the run is an export, THE X2Excel_Report SHALL NOT run the Post_Processing_Codeunit.

### Requirement 15: Debug mode

**User Story:** As a Maintainer, I want to review the buffer before a run completes, so that I can find mapping errors.

#### Acceptance Criteria

1. WHILE Debug_Mode is on, THE X2Excel_Report SHALL show the Excel_Buffer in the page HISExcel Buffer Preview before the import writes data.
2. WHILE Debug_Mode is on, THE X2Excel_Report SHALL show the Excel_Buffer before the export file is created.
3. IF the user does not confirm the preview, THEN THE X2Excel_Report SHALL cancel the import or the export without writing data or a file.

### Requirement 16: Page-filter integration (SetViewFromRecord and RunExcelDefinitionWithFilter)

**User Story:** As an End_User, I want to export only the records I filtered on a page, so that the file matches what I see.

#### Acceptance Criteria

1. WHEN SetViewFromRecord is called, THE X2Excel_Report SHALL load the Mapping_Header and keep the view of the passed record as Page_Filter_View.
2. IF the table of the passed record differs from the Main_Table of the mapping, THEN THE X2Excel_Report SHALL stop with an error that names both table numbers.
3. WHERE a Page_Filter_View exists, THE X2Excel_Report SHALL merge it with the evaluated Header_View_Formula at record time, after the request page values are known.
4. WHEN two views are merged, THE X2Excel_Report SHALL keep the SORTING of the static view and combine both WHERE parts with a comma.
5. WHEN RunExcelDefinitionWithFilter is called, THE Mapping_Header SHALL select the Released mappings for the "Page ID".
6. IF no Released mapping exists for the page, THEN THE Mapping_Header SHALL stop with an error that names the page.
7. WHEN exactly one Released mapping has "Use Page Filter" set and a source record is passed, THE Mapping_Header SHALL run the report directly with the page filter.
8. WHEN more than one such mapping exists, THE Mapping_Header SHALL let the user pick one in a lookup list.
9. WHEN no mapping has "Use Page Filter" set, THE Mapping_Header SHALL open the mapping list.

### Requirement 17: Fix - consistent placeholder positions for date and period filter

**User Story:** As a Maintainer, I want one placeholder convention, so that view formulas behave the same everywhere.

Defect: In related branches the report passes keys 1 to 7, then date, then period (%8, %9). InsertMappedField and InsertMappedDetails pass an extra empty text in the non-related branches, so date is %9 and period is %10. WriteFieldsRelatedToDetail passes only five keys, so date is %6 and period is %7.

#### Acceptance Criteria

1. THE X2Excel_Report SHALL substitute Date_Filter_Text for %8 and Period_Filter_Text for %9 in every Line_View_Formula evaluation.
2. THE X2Excel_Report SHALL substitute key values for %1 to %7 in every Line_View_Formula evaluation.
3. WHEN WriteFieldsRelatedToDetail evaluates a Line_View_Formula, THE X2Excel_Report SHALL pass key values 1 to 7.
4. WHEN a Line_View_Formula uses %8 or %9, THE X2Excel_Report SHALL give the same result in related and non-related lines.
5. THE Maintainer-facing tooltips of the Mapping_Header and Mapping_Line SHALL state the %-position convention defined in the Introduction.

### Requirement 18: Fix - validate %7 like the other placeholders

**User Story:** As an End_User, I want an error when the period filter is missing, so that the export does not run unfiltered.

Defect: OnPreDataItem validates %1, %2 and %6 only.

#### Acceptance Criteria

1. IF the Header_View_Formula contains %7 and Period_Filter_Text is empty, THEN THE X2Excel_Report SHALL stop the export with an error that says the period filter is missing.

### Requirement 19: Fix - key 7 of detail records

**User Story:** As a Maintainer, I want all seven relation fields read from the right field, so that detail views are correct.

Defect: GetKeyValuesForDetail assigns pKey7 from RefFieldRef5.

#### Acceptance Criteria

1. WHEN "Related to Field No. 7" is not 0, THE X2Excel_Report SHALL set key 7 to the value of that field.
2. WHEN "Related to Field No. n" is not 0 for n = 2 to 7, THE X2Excel_Report SHALL set key n to the value of the field "Related to Field No. n".

### Requirement 20: Fix - ConvertDate year handling

**User Story:** As an End_User, I want two-digit and four-digit years read correctly, so that imported dates are right.

Defect: When the Formula contains YY but not YYYY, IntYear is replaced by the current year. When the Formula contains YYYY, the earlier YY read is also discarded.

#### Acceptance Criteria

1. WHEN the Formula contains YYYY, THE X2Excel_Report SHALL read the year from the four characters at the position of YYYY.
2. WHEN the Formula contains YY but not YYYY, THE X2Excel_Report SHALL read the two characters at the position of YY and SHALL expand them to the year 2000 plus that number.
3. WHEN the Formula contains neither YY nor YYYY, THE X2Excel_Report SHALL use the year of the current date.

### Requirement 21: Fix - ConvertDec separator

**User Story:** As an End_User, I want the configured decimal separator applied, so that numbers in my file format import correctly.

Defect: ConvertDec ignores its Separator parameter and uses `.`.

#### Acceptance Criteria

1. WHEN ConvertDec is called with a Separator, THE X2Excel_Report SHALL treat that character as the decimal separator of the input text.
2. WHEN the input contains more than one Separator character, THE X2Excel_Report SHALL treat the character as a thousands separator and remove it.
3. WHEN the input contains exactly one Separator character, THE X2Excel_Report SHALL replace it with the decimal separator of the user's regional settings.
4. WHEN the input contains no Separator character, THE X2Excel_Report SHALL return the input unchanged.
5. FOR ALL Decimal values formatted in a given separator style, converting the text with ConvertDec and evaluating it SHALL give the original value (round-trip property).

### Requirement 22: Fix - GUID and Option values use the current field value text

**User Story:** As an End_User, I want each field imported from its own cell, so that values do not mix.

Defect: In PerformFullImport the GUID branch evaluates TempExcelBuf."Cell Value as Text", which is the last cell read and not the value in CurrCellValueText. In AssignKeyValuesToRecRef the Option branch uses the same buffer field instead of CurrValueText.

#### Acceptance Criteria

1. WHEN PerformFullImport imports a GUID field, THE X2Excel_Report SHALL evaluate the GUID from CurrCellValueText.
2. WHEN AssignKeyValuesToRecRef imports an Option field, THE X2Excel_Report SHALL match the option from CurrValueText.
3. WHEN the GUID text is not a valid GUID, THE X2Excel_Report SHALL stop with an error that names the row and column.

### Requirement 23: Fix - exact Option matching and reset of OptionPos

**User Story:** As an End_User, I want the right option selected, so that no wrong value is stored.

Defect: StrPos on the option caption string matches substrings, and OptionPos keeps its value from earlier fields. This affects PerformFieldImport, PerformFullImport and AssignKeyValuesToRecRef.

#### Acceptance Criteria

1. WHEN an Option cell value is imported, THE X2Excel_Report SHALL set OptionPos to 0 before matching.
2. WHEN an Option cell value is imported, THE X2Excel_Report SHALL compare the whole value with each option caption and SHALL accept only an exact match.
3. IF no option caption matches the cell value, THEN THE X2Excel_Report SHALL leave the field unchanged and SHALL report the row, the column and the value to the user.
4. WHEN the option matches, THE X2Excel_Report SHALL set the field to the zero-based position of the match.

### Requirement 24: Fix - sheet names for new tab per record

**User Story:** As an End_User, I want each sheet to carry the name of its own key, so that I can find the data.

Defect: When the key changes, the previous records are written with the sheet name of the current record, and the last sheet gets the mapping description.

#### Acceptance Criteria

1. WHEN a key change closes a sheet, THE X2Excel_Report SHALL name that sheet with the key value of the records written to it.
2. WHEN the last record is written, THE X2Excel_Report SHALL name the last sheet with the key value of its records.
3. WHEN the key value contains characters that Excel does not allow in a sheet name, THE X2Excel_Report SHALL replace each of them with an underscore.
4. WHEN the key value is longer than 31 characters, THE X2Excel_Report SHALL cut the sheet name to 31 characters.
5. WHILE "New Tab per Record" is not set, THE X2Excel_Report SHALL name the sheet with the Mapping_Header description.

### Requirement 25: Fix - key value array bounds and line number state

**User Story:** As a Maintainer, I want the key assignment to be safe and repeatable, so that large mappings do not fail and line numbers are right.

Defect: In AssignKeyValuesToRecRef the index KeyNo only increases and can pass the array size of 7. The matching of Main_Key_Fields compares field numbers only. The global NextLineNo is not reset between records.

#### Acceptance Criteria

1. WHEN AssignKeyValuesToRecRef writes a key value, THE X2Excel_Report SHALL write only when KeyNo is 7 or less.
2. IF KeyNo would exceed 7, THEN THE X2Excel_Report SHALL stop with an error that names the Mapping_Header.
3. WHEN AssignKeyValuesToRecRef matches a line to the Main_Key_Fields, THE X2Excel_Report SHALL also require that the source table of the line is the Main_Table.
4. WHEN a new record in PerformFullImport starts, THE X2Excel_Report SHALL reset NextLineNo.
5. WHEN GetNextLineNo finds no record in the view, THE X2Excel_Report SHALL return the step as the first line number.

### Requirement 26: Fix - remove the debug message before the reference error

**User Story:** As an End_User, I want only one clear error when the import reference is ambiguous.

Defect: PerformFieldImport shows a Message with filters and RecordId before it raises ImpReferenceErr.

#### Acceptance Criteria

1. IF the target view matches more than one record, THEN THE X2Excel_Report SHALL raise the import reference error without a preceding message.
2. WHEN the import reference error is raised, THE X2Excel_Report SHALL name the filter and the source table in the error text.

### Requirement 27: Fix - language handling

**User Story:** As an End_User, I want the report to leave my session language unchanged, so that later actions use my language.

Defect: GlobalLanguage is set to 1033 and 1031 in many places and is not restored if an error occurs. After the report, the language is always 1031, not the original language.

#### Acceptance Criteria

1. WHEN the report switches the global language, THE X2Excel_Report SHALL store the original language first.
2. WHEN the report finishes or stops with an error, THE X2Excel_Report SHALL restore the original language.
3. WHEN formatting values for RecordRef views or key values, THE X2Excel_Report SHALL use language 1033.

### Requirement 28: Fix - texts in labels

**User Story:** As a Maintainer, I want all texts translatable, so that users see them in their language.

Defect: Texts like 'Bitte Parameterwert angeben', 'Daten werden exportiert: ...', '%1 Records deleted.', 'Report Nr.', 'Datum', and the confirmation and error texts are hard-coded.

#### Acceptance Criteria

1. THE X2Excel_Report SHALL define every user-visible text as a Label with a Comment for placeholders.
2. THE X2Excel_Report SHALL keep the Header_Block cell captions (Report Nr., Name, Datum, UserID) as fixed values in the exported file so that the import file check continues to work.
3. WHEN a text changes into a Label, THE X2Excel_Report SHALL keep the existing English text as the source text.
4. THE X2Excel_Report SHALL contain no AL0 or AA0 analyzer warnings from hard-coded texts.

### Requirement 29: Fix - order of pre-processing and company confirmation

**User Story:** As an End_User, I want to decline a foreign company before any custom code changes data.

Defect: OnPreReport runs the Pre_Processing_Codeunit first and asks the company question afterwards.

#### Acceptance Criteria

1. WHEN OnPreReport runs, THE X2Excel_Report SHALL ask the company confirmation before it runs the Pre_Processing_Codeunit.
2. IF the user declines the company confirmation, THEN THE X2Excel_Report SHALL NOT run the Pre_Processing_Codeunit.

### Requirement 30: Fix - code hygiene

**User Story:** As a Maintainer, I want clean code, so that changes are easier and safer.

Defect: GetKeysForRefRecAI is unused and duplicates GetKeysForRefRec. Large commented blocks remain in OnAfterGetRecord and GetKeysForRefRec. The directive `#pragma warning Restore` is written wrongly.

#### Acceptance Criteria

1. THE X2Excel_Report SHALL contain no unused procedures.
2. THE X2Excel_Report SHALL contain no commented-out code blocks.
3. THE X2Excel_Report SHALL use the correct pragma directives `#pragma warning disable` and `#pragma warning restore`.
4. WHEN the cleanup is done, THE X2Excel_Report SHALL produce the same output for the same mapping and data as before the cleanup, except for the corrections in Requirements 17 to 29.

## New Feature Requests (To Be Specified)

This section is reserved. No new feature has been defined yet. Add each new feature as a numbered requirement (Requirement 31 and up) in EARS format when the feature is known.

- Feature request 1: [to be filled in]
- Feature request 2: [to be filled in]
- Feature request 3: [to be filled in]

## Items Needing Confirmation

- Placeholder convention in the Introduction (%6/%7 in the header formula and %8/%9 in line formulas) is inferred from the tooltips.
- Requirement 20.2 (two-digit years expand to 2000 plus the number) is a proposed rule. The current code has no working rule.
- Requirement 24.3 and 24.4 (sheet name cleanup) are proposed rules for Excel limits.
- Requirement 23.3 (report an unmatched option) is a proposed behavior. The current code skips silently.
- The CSV_Handler and XML_Handler internals have not been reviewed. Bugs in them are not covered.
