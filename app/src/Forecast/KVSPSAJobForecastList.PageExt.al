#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
pageextension 50235 "HISKVSPSAJob Forecast List" extends "KVSPSAJob Forecast List"
{

    layout
    {
        addafter(JobDescription)
        {
            field("HISFC Description"; Rec."FC Description")
            {
                ApplicationArea = All;

            }
            field("HISJob Responsibility Center"; Rec."HISJob Responsibility Center")
            {
                ApplicationArea = All;

            }
            field("HISJob Person Responsible"; Rec."HISJob Person Responsible")
            {
                ApplicationArea = All;

            }
            field("HISJob Responsible Name"; Rec."HISJob Responsible Name")
            {
                ApplicationArea = All;

                DrillDown = false;
                Visible = false;
            }
            field(HISJobPersonResponsibleSubst; Rec.HISJobPersonResponsibleSubst)
            {
                ApplicationArea = All;

            }
            field("HISJob Responsible Subst. Name"; Rec."HISJob Responsible Subst. Name")
            {
                ApplicationArea = All;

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

                Ellipsis = true;
                Image = Delete;
                RunObject = report "HISDelete Job Forecasts";
            }
            action(HIS_Release)
            {
                Caption = 'Release Status';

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
                    CurrPage.SetSelectionFilter(rFC);
                    if rFC.FindSet(true) then
                        repeat
                            Clear(JobForecastFunctionsLoc);
                        // ToDo : Release / Open Forecasts
                        // JobForecastFunctionsLoc.ReleaseForecast(rFC);
                        until rFC.Next = 0;
                    CurrPage.Update(false);
                end;
            }
            action(HIS_Reopen)
            {
                Caption = 'Reopen Status';

                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;

                trigger OnAction()
                var
                    JobForecastFunctionsLoc: Codeunit "kvspsaJob Forecast Functions";
                    rFC: Record "KVSPSAJob Forecast Header";
                begin
                    CurrPage.SetSelectionFilter(rFC);
                    if rFC.FindSet(true) then
                        repeat
                            Clear(JobForecastFunctionsLoc);
                        // TODO 
                        //JobForecastFunctionsLoc.ReopenForecast(rFC);
                        until rFC.Next = 0;
                    CurrPage.Update(false);
                end;
            }
        }
        addafter(Print)
        {
            action("HISExcel Export/Import")
            {
                ApplicationArea = All;
                Caption = 'Excel Export/Import';

                Image = Excel;

                trigger OnAction()
                var
                    ExcelMappingHeader: Record "HISExcel Mapping Header";
                begin
                    ExcelMappingHeader.RunExcelDefinition(Page::"KVSPSAJob Forecast Card");
                end;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;
                action(HISJobReporting)
                {
                    ApplicationArea = All;
                    Caption = 'Job Reporting';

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
        StyleAppointment, StyleBudget, StyleQuality, StyleResource, StyleRisk : Text;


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
        case pStatus of
            0:
                exit('Favorable');
            1:
                exit('Ambiguous');
            2:
                exit('Attention');
        end;
    end;
}
#pragma warning restore AL0432
