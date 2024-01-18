page 50600 "HISJob Forecast Detail Subform"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     50           Forecast Budget Ebene
    //                         652          Field added: "Work Type Code"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS021  2019-10-08  DAKO    100046521:943 Field "Usg.Total Cost wo. Oh. (LCY)" added
    // 002 HIS021  2019-12-16  DAKO                  Field Usg.Total Cost wo. Oh. (LCY) removed, call function instead and store value in variable.

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Job Forecast Detail Line";

    layout
    {
        area(content)
        {
            repeater(Control50060)
            {
                IndentationControls = Description;
                ShowCaption = false;
                field("Job No."; "Job No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Type; Type)
                {
                }
                field("No."; "No.")
                {
                }
                field("Effort Type Code"; "Effort Type Code")
                {
                }
                field("To-Do No."; "To-Do No.")
                {
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Work Package Code"; "Work Package Code")
                {
                    Visible = false;
                }
                field("Phase Code"; "Phase Code")
                {
                    Visible = false;
                }
                field("Task Code"; "Task Code")
                {
                    Visible = false;
                }
                field("Step Code"; "Step Code")
                {
                    Visible = false;
                }
                field("Starting Date"; "Starting Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Ending date"; "Ending date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("H EAC Prev. Version"; "H EAC Prev. Version")
                {
                    BlankZero = true;
                }
                field("H Expected"; "H Expected")
                {
                    BlankZero = true;
                }
                field("H Actual"; "H Actual")
                {
                    BlankZero = true;
                }
                field("H Commitment"; "H Commitment")
                {
                    BlankZero = true;
                }
                field("H Confirmation"; "H Confirmation")
                {
                    BlankZero = true;
                }
                field("H Forecast"; "H Forecast")
                {
                    BlankZero = true;
                    Editable = EditableForUnreleasedFC;
                    ShowMandatory = EditableForUnreleasedFC;
                    Style = StrongAccent;
                    StyleExpr = TRUE;

                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("H Forecast %"; "H Forecast %")
                {
                    BlankZero = true;
                    Visible = false;
                }
                field("H EAC"; "H EAC")
                {
                    BlankZero = true;
                }
                field("JobForecastFunc.GetUnitCostLcyHForecast(Rec)"; JobForecastFunc.GetUnitCostLcyHForecast(Rec))
                {
                    BlankZero = true;
                    Caption = 'Hourly Rate';
                }
                field("PC EAC Prev. Version"; "PC EAC Prev. Version")
                {
                    BlankZero = true;
                }
                field("PC Expected"; "PC Expected")
                {
                    BlankZero = true;
                }
                field("PC Actual"; "PC Actual")
                {
                    BlankZero = true;
                }
                field("PC Commitment"; "PC Commitment")
                {
                    BlankZero = true;
                }
                field("PC Purch. Comm."; "PC Purch. Comm.")
                {
                    BlankZero = true;
                }
                field("PC Confirmation"; "PC Confirmation")
                {
                    BlankZero = true;
                }
                field("PC Forecast"; "PC Forecast")
                {
                    BlankZero = true;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("PC EAC"; "PC EAC")
                {
                    BlankZero = true;
                }
                field("PC Earned Value (data date)"; "PC Earned Value (data date)")
                {
                    BlankZero = true;
                }
                field("Difference PC"; "Difference PC")
                {
                    BlankZero = true;
                }
                field("MC EAC Prev. Version"; "MC EAC Prev. Version")
                {
                    BlankZero = true;
                }
                field("MC Expected"; "MC Expected")
                {
                    BlankZero = true;
                }
                field("MC Actual"; "MC Actual")
                {
                    BlankZero = true;
                }
                field("MC PrePayment"; "MC PrePayment")
                {
                    BlankZero = true;
                }
                field("MC Commitment"; "MC Commitment")
                {
                    BlankZero = true;
                }
                field("MC Stock Commitment"; "MC Stock Commitment")
                {
                    BlankZero = true;
                }
                field("MC Confirmation"; "MC Confirmation")
                {
                    BlankZero = true;
                }
                field("MC Forecast"; "MC Forecast")
                {
                    BlankZero = true;
                    Editable = EditableForUnreleasedFC;
                    ShowMandatory = EditableForUnreleasedFC;
                    Style = StrongAccent;
                    StyleExpr = TRUE;

                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("MC EAC"; "MC EAC")
                {
                    BlankZero = true;
                }
                field("MC Earned Value (data date)"; "MC Earned Value (data date)")
                {
                    BlankZero = true;
                }
                field("Difference MC"; "Difference MC")
                {
                    BlankZero = true;
                }
                field("Total Cost Prev. Version"; "Total Cost Prev. Version")
                {
                    BlankZero = true;
                }
                field("Total Cost Expected"; "Total Cost Expected")
                {
                    BlankZero = true;
                }
                field("Total Cost Actual"; "Total Cost Actual")
                {
                    BlankZero = true;
                }
                field("Total Cost Commitment"; "Total Cost Commitment")
                {
                    BlankZero = true;
                }
                field("Total Cost Confirmation"; "Total Cost Confirmation")
                {
                    BlankZero = true;
                }
                field("Total Cost Forecast"; "Total Cost Forecast")
                {
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("Total EAC"; "Total EAC")
                {
                    BlankZero = true;
                }
                field("Total Earned Value (Data date)"; "Total Earned Value (Data date)")
                {
                    BlankZero = true;
                }
                field("Difference Total"; "Difference Total")
                {
                    BlankZero = true;
                }
                field("Sales Profit EAC Prev. Version"; "Sales Profit EAC Prev. Version")
                {
                    BlankZero = true;
                }
                field("Sales Profit Expected"; "Sales Profit Expected")
                {
                    BlankZero = true;
                }
                field("Sales Profit Actual"; "Sales Profit Actual")
                {
                    BlankZero = true;
                }
                field("Sales Profit Forecast"; "Sales Profit Forecast")
                {
                    BlankZero = true;
                    Editable = EditableForUnreleasedFC;
                    ShowMandatory = EditableForUnreleasedFC;
                    Style = StrongAccent;
                    StyleExpr = TRUE;

                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("Sales Profit EAC"; "Sales Profit EAC")
                {
                    BlankZero = true;
                }
                field("To-Do Progress"; "To-Do Progress")
                {
                    BlankZero = true;
                }
                field(Comment; Comment)
                {

                    trigger OnDrillDown()
                    begin
                        UpdatePage;
                        ShowCommentLines;
                        CurrPage.Update(false);
                    end;
                }
                field("FC Overhead Level 1 (LCY)"; "FC Overhead Level 1 (LCY)")
                {
                }
                field("FC Overhead Level 2 (LCY)"; "FC Overhead Level 2 (LCY)")
                {
                }
                field("FC Administration Oh. (LCY)"; "FC Administration Oh. (LCY)")
                {
                }
                field("FC Sales Overhead (LCY)"; "FC Sales Overhead (LCY)")
                {
                }
                field("FC Risk Overhead (LCY)"; "FC Risk Overhead (LCY)")
                {
                }
                field("FC Interest Overhead (LCY)"; "FC Interest Overhead (LCY)")
                {
                }
                field("FC Total Cost with Oh. (LCY)"; "FC Total Cost with Oh. (LCY)")
                {
                }
                field("Usg. Overhead Level 1 (LCY)"; "Usg. Overhead Level 1 (LCY)")
                {
                }
                field("Usg. Overhead Level 2 (LCY)"; "Usg. Overhead Level 2 (LCY)")
                {
                }
                field("Usg. Administration Oh. (LCY)"; "Usg. Administration Oh. (LCY)")
                {
                }
                field("Usg. Sales Overhead (LCY)"; "Usg. Sales Overhead (LCY)")
                {
                }
                field("Usg. Risk Overhead (LCY)"; "Usg. Risk Overhead (LCY)")
                {
                }
                field("Usg. Interest Overhead (LCY)"; "Usg. Interest Overhead (LCY)")
                {
                }
                field("Usg. Total Cost with Oh. (LCY)"; "Usg. Total Cost with Oh. (LCY)")
                {
                }
                field("Usg. Total Cost wo. Oh"; UsgTotalCostwoOh)
                {
                    BlankZero = true;
                    Caption = 'Usage Total Cost Without Overhead';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;

                    trigger OnAction()
                    begin
                        ShowCommentLines;
                    end;
                }
                group(Entries)
                {
                    Caption = 'Entries';
                    Image = Entries;
                    action("Job ledger Entry")
                    {
                        Caption = 'Job ledger Entry';
                        Image = JobLedger;
                        ShortCutKey = 'Ctrl+F7';

                        trigger OnAction()
                        begin
                            ActJobLedgEntrPSA;
                        end;
                    }
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        GetForecastHdr;
        EditableForUnreleasedFC := JobForecastHeader."Forecast Status" <> JobForecastHeader."Forecast Status"::Released;
    end;

    trigger OnAfterGetRecord()
    begin
        // START HIS001.dako
        UsgTotalCostwoOh := CalcUsgTotalCostwoOH;
        // STOP HIS001.dako
    end;

    var
        JobForecastHeader: Record "Job Forecast Header";
        JobForecastFunc: Codeunit "Job Forecast Functions Detail";
        [InDataSet]
        EditableForUnreleasedFC: Boolean;
        UsgTotalCostwoOh: Decimal;

    local procedure ActJobLedgEntrPSA()
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
        JobForecastHeaderLoc: Record "Job Forecast Header";
    begin
        JobLedgerEntryLoc.SetRange("Job No.", "Job No.");
        JobLedgerEntryLoc.SetRange("Work Package Code", "Work Package Code");
        JobLedgerEntryLoc.SetRange("Phase Code", "Phase Code");
        JobLedgerEntryLoc.SetRange("Task Code", "Task Code");
        JobLedgerEntryLoc.SetRange("Step Code", "Step Code");
        JobLedgerEntryLoc.SetRange("Budget Line No.", "Budget Line No.");
        TestField("Job Forecast No.");
        JobForecastHeaderLoc.Get("Job Forecast No.");
        JobLedgerEntryLoc.SetRange("Entry No.", 0, JobForecastHeaderLoc."Last Job L.Entry No. Ref. Date");

        PAGE.RunModal(0, JobLedgerEntryLoc);
    end;

    local procedure GetForecastHdr()
    begin
        if "Job Forecast No." <> '' then begin
            JobForecastHeader.Get("Job Forecast No.");
        end;
    end;

    local procedure ShowCommentLines()
    var
        PSPJobCommentLineTextLoc: Record "PSP Job Comment/Line Text";
        PSPCommentSheetLoc: Page "PSP Comment Sheet";
    begin
        Clear(PSPJobCommentLineTextLoc);
        PSPJobCommentLineTextLoc.FilterGroup(2);
        PSPJobCommentLineTextLoc.SetRange("Table Name", PSPJobCommentLineTextLoc."Table Name"::"Job Forecast");
        PSPJobCommentLineTextLoc.SetRange("No.", "Job Forecast No.");
        PSPJobCommentLineTextLoc.SetRange("Table Line", "Job Forecast Line No.");
        PSPJobCommentLineTextLoc.SetRange("Budget Line No.", "Detail Line No.");
        PSPJobCommentLineTextLoc.FilterGroup(0);

        PSPCommentSheetLoc.SetTableView(PSPJobCommentLineTextLoc);
        PSPCommentSheetLoc.RunModal;
    end;

    local procedure UpdatePage()
    begin
        GetForecastHdr;
        CurrPage.Update(JobForecastHeader."Forecast Status" = JobForecastHeader."Forecast Status"::Open);
    end;
}

