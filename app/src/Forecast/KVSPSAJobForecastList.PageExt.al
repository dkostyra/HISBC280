#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
pageextension 50235 "HISKVSPSAJob Forecast List" extends "KVSPSAJob Forecast List"
{
    // #1..16
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     100          New Action to Print Job Report from Forecast
    //                         154          Add Creation Batch, Add New Fields with Job Infos, Add Delete Forecast-Action
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS225  2021-03-09  DAKO    HIS225       New Actions "Open"/"Release", "Excel Import/Export"
    //                                              Styles for different status
    layout
    {
        addafter(JobDescription)
        {
            field("HISFC Description"; Rec."FC Description")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISJob Responsibility Center"; Rec."HISJob Responsibility Center")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISJob Person Responsible"; Rec."HISJob Person Responsible")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISJob Responsible Name"; Rec."HISJob Responsible Name")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
                Visible = false;
            }
            field(HISJobPersonResponsibleSubst; Rec.HISJobPersonResponsibleSubst)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISJob Responsible Subst. Name"; Rec."HISJob Responsible Subst. Name")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
                Visible = false;
            }

            field("HISDegree of Completion"; Rec."HISDegree of Completion")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISProject Phase"; Rec."HISProject Phase")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISStatus Summary"; Rec."HISStatus Summary")
            {
                ApplicationArea = All;
                ColumnSpan = 2;
                Description = 'HIS';
                MultiLine = true;
                RowSpan = 2;
            }
            field("HISAcceptance Date"; Rec."HISAcceptance Date")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISBudget Status"; Rec."HISBudget Status")
            {
                ApplicationArea = All;
                Description = 'HIS';
                StyleExpr = StyleBudget;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("HISAppointment Status"; Rec."HISAppointment Status")
            {
                ApplicationArea = All;
                StyleExpr = StyleAppointment;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("HISQuality Status"; Rec."HISQuality Status")
            {
                ApplicationArea = All;
                StyleExpr = StyleQuality;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("HISResource Status"; Rec."HISResource Status")
            {
                ApplicationArea = All;
                StyleExpr = StyleResource;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("HISRisk Status"; Rec."HISRisk Status")
            {
                ApplicationArea = All;
                StyleExpr = StyleRisk;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
        }
    }
    actions
    {
        addfirst(Processing)
        {

            action(HISKVS_CreationBatch)
            {
                Caption = 'Create Forecast Batch';
                Description = 'KVS New';
                Ellipsis = true;
                Image = CreateLinesFromJob;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                RunObject = Report "HISCreate Job Forecast Batch";
                ApplicationArea = All;
            }
            action(HISKVS_DeleteBatch)
            {
                ApplicationArea = All;
                Caption = 'Delete Open Forecasts';
                Description = 'KVS New';
                Ellipsis = true;
                Image = Delete;
                RunObject = report "HISDelete Job Forecasts";
            }
            // ToDo : Release / Open Forecasts
            action(HIS_Release)
            {
                Caption = 'Release Status';
                Description = 'HIS New';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+F9';
                ApplicationArea = All;

                trigger OnAction()
                var
                    JobForecastFunctionsLoc: Codeunit "kvspsaJob Forecast Functions";
                    rFC: Record "KVSPSAJob Forecast Header";
                begin
                    // HIS225.DAKO++
                    CurrPage.SetSelectionFilter(rFC);
                    if rFC.FindSet(true) then
                        repeat
                            Clear(JobForecastFunctionsLoc);
                        // JobForecastFunctionsLoc.ReleaseForecast(rFC);
                        until rFC.Next = 0;
                    CurrPage.Update(false);
                    // HIS225.DAKO--
                end;
            }
            action(HIS_Reopen)
            {
                Caption = 'Reopen Status';
                Description = 'HIS New';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;

                trigger OnAction()
                var
                    JobForecastFunctionsLoc: Codeunit "kvspsaJob Forecast Functions";
                    rFC: Record "KVSPSAJob Forecast Header";
                begin
                    // HIS225.DAKO++
                    CurrPage.SetSelectionFilter(rFC);
                    if rFC.FindSet(true) then
                        repeat
                            Clear(JobForecastFunctionsLoc);
                        //JobForecastFunctionsLoc.ReopenForecast(rFC);
                        until rFC.Next = 0;
                    CurrPage.Update(false);
                    // HIS225.DAKO--
                end;
            }
        }
        addafter(Print)
        {
            action("HISExcel Export/Import")
            {
                ApplicationArea = All;
                Caption = 'Excel Export/Import';
                Description = 'HIS new';
                Image = Excel;

                trigger OnAction()
                var
                    irExcelMapHeader: Record "HISExcel Mapping Header";
                    iExcelMapList: Page "HISExcel Mapping List";
                begin
                    // HIS105.DAKO++
                    Rec.FilterGroup(0);
                    irExcelMapHeader.SetRange("Page ID", Page::"KVSPSAJob Forecast Card");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    Rec.FilterGroup(2);
                    if not irExcelMapHeader.FindFirst() then
                        Error(TextErrExcelMap);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal();
                    // HIS105.DAKO--
                end;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
                action(HISJobReporting)
                {
                    ApplicationArea = All;
                    Caption = 'Job Reporting';
                    Description = 'KVS New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    trigger OnAction()
                    var
                        JobLoc: Record Job;
                        HISJobReportingSubscribers: Codeunit "HISJob Reporting Subscribers";
                    begin
                        Rec.TestField("Job No.");
                        JobLoc.Get(Rec."Job No.");
                        HISJobReportingSubscribers.PrintJobReporting(JobLoc);
                    end;
                }
            }
        }
    }

    var
        TextErrExcelMap: Label 'No Excel Mapping Definitions found.';

        StyleAppointment: Text;

        StyleBudget: Text;

        StyleQuality: Text;

        StyleResource: Text;

        StyleRisk: Text;


    trigger OnAfterGetRecord()
    begin
        StyleBudget := GetStyleText(Rec."HISBudget Status");
        StyleAppointment := GetStyleText(Rec."HISAppointment Status");
        StyleQuality := GetStyleText(Rec."HISQuality Status");
        StyleResource := GetStyleText(Rec."HISResource Status");
        StyleRisk := GetStyleText(Rec."HISRisk Status");

    end;

    local procedure GetStyleText(pStatus: Integer): Text[50]
    begin
        // HIS.DAKO++
        case pStatus of
            0:
                exit('Favorable');
            1:
                exit('Ambiguous');
            2:
                exit('Attention');
        end;
        // HIS.DAKO--
    end;
}

#pragma warning restore AL0432
