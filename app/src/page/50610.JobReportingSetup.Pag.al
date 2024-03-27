page 50610 "HISJob Reporting Setup"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     51           created
    //                         89           Job Evaluation Value-Fields
    //                         539          New Fields:
    //                                      - "Job Result Acc. Sch. Line No."
    //                                      - "Job Result Col. Lay. Line No."
    //                         747          Deleted Job Evaluation Value Fields
    //                         785          New fields for alternative Layout
    //                         1350         Show Fields Internal Accounting Debit/Credit
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS046  2020-01-06  DAKO                 New Field "Project Control Schedule Usage"
    // 002 HIS062  2020-02-12  DAKO                 New Field "Calc Actual Result from Plan"
    // 003 HIS062  2020-02-28  DAKO                 New Fields "Surcharge % Material", "Surcharge % Foreign Power"
    // 004 HIS062  2020-03-02  DAKO                 New Fields "Row No. Prime Costs", "Line No. Actual Value","Row No. Invoiced"

    Caption = 'Job Reporting Setup';
    AdditionalSearchTerms = 'Hörmann', Locked = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    SourceTable = "HISJob Reporting Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Reporting Type"; Rec."Reporting Type") { }
                field("Order Value (LCY) f. Ext."; Rec."Order Value (LCY) f. Ext.")
                {
                    Editable = Rec."Reporting Type" = Rec."Reporting Type"::"By Amount";
                }
            }
            group("Job Account Schedule")
            {
                Caption = 'Job Account Schedule';
                field("Job Acc. Schedule Name"; Rec."Job Acc. Schedule Name") { }
                field("Job Column Layout Name"; Rec."Job Column Layout Name") { }
                field("Job Result Acc. Sch. Line No."; Rec."Job Result Acc. Sch. Line No.") { }
                field("Job Result Col. Lay. Line No."; Rec."Job Result Col. Lay. Line No.") { }
            }
            group("Alternative Job Account Schedule")
            {
                Caption = 'Alternative Job Account Schedule';
                field("Alt. Job Column Layout Name"; Rec."Alt. Job Column Layout Name") { }
                field("Alt. Job Acc. Schedule Name"; Rec."Alt. Job Acc. Schedule Name") { }
                field("Alt. Job Res. Acc.Sch.LineNo."; Rec."Alt. Job Res. Acc.Sch.LineNo.") { }
                field("Alt. Job Res. Col.Lay. LineNo."; Rec."Alt. Job Res. Col.Lay. LineNo.") { }
            }
            group("Job Controlling")
            {
                Caption = 'Job Controlling';
                field("Job Control Schedule Usage"; Rec."Job Control Schedule Usage") { }
                field("Calc Actual Result from Plan"; Rec."Calc Actual Result from Plan") { }
                field("Surcharge % Material"; Rec."Surcharge % Material") { }
                field("Surcharge % Foreign Power"; Rec."Surcharge % Foreign Power") { }
                field("Row No. Prime Costs"; Rec."Row No. Prime Costs") { }
                field("Row No. Invoiced"; Rec."Row No. Invoiced") { }
                field("Line No. Actual Value"; Rec."Line No. Actual Value") { }
            }
            group("Internal Accounting")
            {
                Caption = 'Internal Accounting';
                field("Internal Accounting Debit"; Rec."Internal Accounting Debit") { }
                field("Internal Accounting Credit"; Rec."Internal Accounting Credit") { }
            }
        }
        area(FactBoxes)
        {
            systempart(Control50008; Links)
            {
                Visible = false;
            }
            systempart(Control50009; Notes)
            {
                Visible = false;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}

