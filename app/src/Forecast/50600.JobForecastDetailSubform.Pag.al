
#pragma warning disable AL0432 // TODO: - // ToDo : Forecast

page 50600 "HISJob Forecast Detail Subform"
{
    ApplicationArea = All;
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
    SourceTable = "HISJob Forecast Detail Line";

    layout
    {
        area(Content)
        {
            repeater(Control50060)
            {
                IndentationControls = Description;
                ShowCaption = false;
                field("Job No."; Rec."Job No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Type; Rec.Type) { }
                field("No."; Rec."No.") { }
                field("Effort Type Code"; Rec."Effort Type Code") { }
                field("To-Do No."; Rec."To-Do No.") { }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Work Package Code"; Rec."Work Package Code")
                {
                    Visible = false;
                }
                field("Phase Code"; Rec."Phase Code")
                {
                    Visible = false;
                }
                field("Task Code"; Rec."Task Code")
                {
                    Visible = false;
                }
                field("Step Code"; Rec."Step Code")
                {
                    Visible = false;
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Ending date"; Rec."Ending date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("H EAC Prev. Version"; Rec."H EAC Prev. Version")
                {
                    BlankZero = true;
                }
                field("H Expected"; Rec."H Expected")
                {
                    BlankZero = true;
                }
                field("H Actual"; Rec."H Actual")
                {
                    BlankZero = true;
                }
                field("H Commitment"; Rec."H Commitment")
                {
                    BlankZero = true;
                }
                field("H Confirmation"; Rec."H Confirmation")
                {
                    BlankZero = true;
                }
                field("H Forecast"; Rec."H Forecast")
                {
                    BlankZero = true;
                    Editable = EditableForUnreleasedFC;
                    ShowMandatory = EditableForUnreleasedFC;
                    Style = StrongAccent;
                    StyleExpr = true;

                    trigger OnValidate()
                    begin
                        UpdatePage();
                    end;
                }
                field("H Forecast %"; Rec."H Forecast %")
                {
                    BlankZero = true;
                    Visible = false;
                }
                field("H EAC"; Rec."H EAC")
                {
                    BlankZero = true;
                }
                field("JobForecastFunc.GetUnitCostLcyHForecast(Rec)"; JobForecastFunc.GetUnitCostLcyHForecast(Rec))
                {
                    BlankZero = true;
                    Caption = 'Hourly Rate';
                }
                field("PC EAC Prev. Version"; Rec."PC EAC Prev. Version")
                {
                    BlankZero = true;
                }
                field("PC Expected"; Rec."PC Expected")
                {
                    BlankZero = true;
                }
                field("PC Actual"; Rec."PC Actual")
                {
                    BlankZero = true;
                }
                field("PC Commitment"; Rec."PC Commitment")
                {
                    BlankZero = true;
                }
                field("PC Purch. Comm."; Rec."PC Purch. Comm.")
                {
                    BlankZero = true;
                }
                field("PC Confirmation"; Rec."PC Confirmation")
                {
                    BlankZero = true;
                }
                field("PC Forecast"; Rec."PC Forecast")
                {
                    BlankZero = true;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        UpdatePage();
                    end;
                }
                field("PC EAC"; Rec."PC EAC")
                {
                    BlankZero = true;
                }
                field("PC Earned Value (data date)"; Rec."PC Earned Value (data date)")
                {
                    BlankZero = true;
                }
                field("Difference PC"; Rec."Difference PC")
                {
                    BlankZero = true;
                }
                field("MC EAC Prev. Version"; Rec."MC EAC Prev. Version")
                {
                    BlankZero = true;
                }
                field("MC Expected"; Rec."MC Expected")
                {
                    BlankZero = true;
                }
                field("MC Actual"; Rec."MC Actual")
                {
                    BlankZero = true;
                }
                field("MC PrePayment"; Rec."MC PrePayment")
                {
                    BlankZero = true;
                }
                field("MC Commitment"; Rec."MC Commitment")
                {
                    BlankZero = true;
                }
                field("MC Stock Commitment"; Rec."MC Stock Commitment")
                {
                    BlankZero = true;
                }
                field("MC Confirmation"; Rec."MC Confirmation")
                {
                    BlankZero = true;
                }
                field("MC Forecast"; Rec."MC Forecast")
                {
                    BlankZero = true;
                    Editable = EditableForUnreleasedFC;
                    ShowMandatory = EditableForUnreleasedFC;
                    Style = StrongAccent;
                    StyleExpr = true;

                    trigger OnValidate()
                    begin
                        UpdatePage();
                    end;
                }
                field("MC EAC"; Rec."MC EAC")
                {
                    BlankZero = true;
                }
                field("MC Earned Value (data date)"; Rec."MC Earned Value (data date)")
                {
                    BlankZero = true;
                }
                field("Difference MC"; Rec."Difference MC")
                {
                    BlankZero = true;
                }
                field("Total Cost Prev. Version"; Rec."Total Cost Prev. Version")
                {
                    BlankZero = true;
                }
                field("Total Cost Expected"; Rec."Total Cost Expected")
                {
                    BlankZero = true;
                }
                field("Total Cost Actual"; Rec."Total Cost Actual")
                {
                    BlankZero = true;
                }
                field("Total Cost Commitment"; Rec."Total Cost Commitment")
                {
                    BlankZero = true;
                }
                field("Total Cost Confirmation"; Rec."Total Cost Confirmation")
                {
                    BlankZero = true;
                }
                field("Total Cost Forecast"; Rec."Total Cost Forecast")
                {
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        UpdatePage();
                    end;
                }
                field("Total EAC"; Rec."Total EAC")
                {
                    BlankZero = true;
                }
                field("Total Earned Value (Data date)"; Rec."Total Earned Value (Data date)")
                {
                    BlankZero = true;
                }
                field("Difference Total"; Rec."Difference Total")
                {
                    BlankZero = true;
                }
                field("Sales Profit EAC Prev. Version"; Rec."Sales Profit EAC Prev. Version")
                {
                    BlankZero = true;
                }
                field("Sales Profit Expected"; Rec."Sales Profit Expected")
                {
                    BlankZero = true;
                }
                field("Sales Profit Actual"; Rec."Sales Profit Actual")
                {
                    BlankZero = true;
                }
                field("Sales Profit Forecast"; Rec."Sales Profit Forecast")
                {
                    BlankZero = true;
                    Editable = EditableForUnreleasedFC;
                    ShowMandatory = EditableForUnreleasedFC;
                    Style = StrongAccent;
                    StyleExpr = true;

                    trigger OnValidate()
                    begin
                        UpdatePage();
                    end;
                }
                field("Sales Profit EAC"; Rec."Sales Profit EAC")
                {
                    BlankZero = true;
                }
                field("To-Do Progress"; Rec."To-Do Progress")
                {
                    BlankZero = true;
                }
                field(Comment; Rec.Comment)
                {
                    trigger OnDrillDown()
                    begin
                        UpdatePage();
                        ShowCommentLines();
                        CurrPage.Update(false);
                    end;
                }
                field("FC Overhead Level 1 (LCY)"; Rec."FC Overhead Level 1 (LCY)") { }
                field("HISFC Overhead Level 2 (LCY)"; Rec."HISFC Overhead Level 2 (LCY)") { }
                field("FC Administration Oh. (LCY)"; Rec."FC Administration Oh. (LCY)") { }
                field("FC Sales Overhead (LCY)"; Rec."FC Sales Overhead (LCY)") { }
                field("FC Risk Overhead (LCY)"; Rec."FC Risk Overhead (LCY)") { }
                field("FC Interest Overhead (LCY)"; Rec."FC Interest Overhead (LCY)") { }
                field("FC Total Cost with Oh. (LCY)"; Rec."FC Total Cost with Oh. (LCY)") { }
                field("Usg. Overhead Level 1 (LCY)"; Rec."Usg. Overhead Level 1 (LCY)") { }
                field("Usg. Overhead Level 2 (LCY)"; Rec."Usg. Overhead Level 2 (LCY)") { }
                field("Usg. Administration Oh. (LCY)"; Rec."Usg. Administration Oh. (LCY)") { }
                field("Usg. Sales Overhead (LCY)"; Rec."Usg. Sales Overhead (LCY)") { }
                field("Usg. Risk Overhead (LCY)"; Rec."Usg. Risk Overhead (LCY)") { }
                field("Usg. Interest Overhead (LCY)"; Rec."Usg. Interest Overhead (LCY)") { }
                field("Usg. Total Cost with Oh. (LCY)"; Rec."Usg. Total Cost with Oh. (LCY)") { }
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
        area(Processing)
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
                        ShowCommentLines();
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
                        ShortcutKey = 'Ctrl+F7';

                        trigger OnAction()
                        begin
                            ActJobLedgEntrPSA();
                        end;
                    }
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        GetForecastHdr();
        EditableForUnreleasedFC := JobForecastHeader."Forecast Status" <> JobForecastHeader."Forecast Status"::Released;
    end;

    trigger OnAfterGetRecord()
    begin
        // START HIS001.dako
        UsgTotalCostwoOh := Rec.CalcUsgTotalCostwoOH();
        // STOP HIS001.dako
    end;

    var
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
        JobForecastFunc: Codeunit "Job Forecast Functions Detail";
        EditableForUnreleasedFC: Boolean;
        UsgTotalCostwoOh: Decimal;

    local procedure ActJobLedgEntrPSA()
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
        JobForecastHeaderLoc: Record "KVSPSAJob Forecast Header";
    begin
        JobLedgerEntryLoc.SetRange("Job No.", Rec."Job No.");
        JobLedgerEntryLoc.SetRange("KVSPSAWork Package Code", Rec."Work Package Code");
        JobLedgerEntryLoc.SetRange("KVSPSAPhase Code", Rec."Phase Code");
        JobLedgerEntryLoc.SetRange("KVSPSATask Code", Rec."Task Code");
        JobLedgerEntryLoc.SetRange("KVSPSAStep Code", Rec."Step Code");
        JobLedgerEntryLoc.SetRange("KVSPSABudget Line No.", Rec."Budget Line No.");
        Rec.TestField("Job Forecast No.");
        JobForecastHeaderLoc.Get(Rec."Job Forecast No.");
        JobLedgerEntryLoc.SetRange("Entry No.", 0, JobForecastHeaderLoc."Last Job L.Entry No. Ref. Date");

        Page.RunModal(0, JobLedgerEntryLoc);
    end;

    local procedure GetForecastHdr()
    begin
        if Rec."Job Forecast No." <> '' then
            JobForecastHeader.Get(Rec."Job Forecast No.");
    end;

    local procedure ShowCommentLines()
    var
        PSPJobCommentLineTextLoc: Record KVSPSAPSPJobCommentLineText;
        PSPCommentSheetLoc: Page "KVSPSAPSP Comment Sheet";
    begin
        Clear(PSPJobCommentLineTextLoc);
        PSPJobCommentLineTextLoc.FilterGroup(2);
        PSPJobCommentLineTextLoc.SetRange("Table Name", PSPJobCommentLineTextLoc."Table Name"::"Job Forecast");
        PSPJobCommentLineTextLoc.SetRange("No.", Rec."Job Forecast No.");
        PSPJobCommentLineTextLoc.SetRange("Table Line", Rec."Job Forecast Line No.");
        PSPJobCommentLineTextLoc.SetRange("Budget Line No.", Rec."Detail Line No.");
        PSPJobCommentLineTextLoc.FilterGroup(0);

        PSPCommentSheetLoc.SetTableView(PSPJobCommentLineTextLoc);
        PSPCommentSheetLoc.RunModal();
    end;

    local procedure UpdatePage()
    begin
        GetForecastHdr();
        CurrPage.Update(JobForecastHeader."Forecast Status" = JobForecastHeader."Forecast Status"::Open);
    end;
}

#pragma warning restore AL0432