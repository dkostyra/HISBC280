page 50610 "HISJob Reporting Setup"
{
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
    DeleteAllowed = false;
    InsertAllowed = false;
    SourceTable = "Job Reporting Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Reporting Type"; "Reporting Type")
                {
                }
                field("Order Value (LCY) f. Ext."; "Order Value (LCY) f. Ext.")
                {
                    Editable = "Reporting Type" = "Reporting Type"::"by amount";
                }
            }
            group("Job Account Schedule")
            {
                Caption = 'Job Account Schedule';
                field("Job Acc. Schedule Name"; "Job Acc. Schedule Name")
                {
                }
                field("Job Column Layout Name"; "Job Column Layout Name")
                {
                }
                field("Job Result Acc. Sch. Line No."; "Job Result Acc. Sch. Line No.")
                {
                }
                field("Job Result Col. Lay. Line No."; "Job Result Col. Lay. Line No.")
                {
                }
            }
            group("Alternative Job Account Schedule")
            {
                Caption = 'Alternative Job Account Schedule';
                field("Alt. Job Column Layout Name"; "Alt. Job Column Layout Name")
                {
                }
                field("Alt. Job Acc. Schedule Name"; "Alt. Job Acc. Schedule Name")
                {
                }
                field("Alt. Job Res. Acc.Sch.LineNo."; "Alt. Job Res. Acc.Sch.LineNo.")
                {
                }
                field("Alt. Job Res. Col.Lay. LineNo."; "Alt. Job Res. Col.Lay. LineNo.")
                {
                }
            }
            group("Job Controlling")
            {
                Caption = 'Job Controlling';
                field("Job Control Schedule Usage"; "Job Control Schedule Usage")
                {
                }
                field("Calc Actual Result from Plan"; "Calc Actual Result from Plan")
                {
                }
                field("Surcharge % Material"; "Surcharge % Material")
                {
                }
                field("Surcharge % Foreign Power"; "Surcharge % Foreign Power")
                {
                }
                field("Row No. Prime Costs"; "Row No. Prime Costs")
                {
                }
                field("Row No. Invoiced"; "Row No. Invoiced")
                {
                }
                field("Line No. Actual Value"; "Line No. Actual Value")
                {
                }
            }
            group("Internal Accounting")
            {
                Caption = 'Internal Accounting';
                field("Internal Accounting Debit"; "Internal Accounting Debit")
                {
                }
                field("Internal Accounting Credit"; "Internal Accounting Credit")
                {
                }
            }
        }
        area(factboxes)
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

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Reset;
        if not Get then begin
            Init;
            Insert;
        end;
    end;
}

