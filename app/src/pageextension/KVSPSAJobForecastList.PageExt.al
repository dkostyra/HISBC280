#pragma warning disable AL0432 // TODO HIS Forecast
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
            field("HISJob Responsibility Center"; Rec.HISJobResponsibilityCenter)
            {
                ApplicationArea = All;
            }
            field("HISJob Person Responsible"; Rec.HISJobPersonResponsible)
            {
                ApplicationArea = All;
            }
            field("HISJob Responsible Name"; Rec.HISJobResponsibleName)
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

            field(HISDegreeOfCompletion; Rec.HISDegreeOfCompletion)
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
            field("HISAcceptance Date"; Rec.HISAcceptanceDate)
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field(HISBudgetStatus; Rec.HISBudgetStatus)
            {
                ApplicationArea = All;
                Description = 'HIS';
                StyleExpr = StyleBudget;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field(HISAppointmentStatus; Rec.HISAppointmentStatus)
            {
                ApplicationArea = All;
                StyleExpr = StyleAppointment;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field(HISQualityStatus; Rec.HISQualityStatus)
            {
                ApplicationArea = All;
                StyleExpr = StyleQuality;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field(HISResourceStatus; Rec.HISResourceStatus)
            {
                ApplicationArea = All;
                StyleExpr = StyleResource;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field(HISRiskStatus; Rec.HISRiskStatus)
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
                ApplicationArea = All;
                Caption = 'Create Forecast Batch';
                Ellipsis = true;
                Image = CreateLinesFromJob;
                RunObject = report "HISCreate Job Forecast Batch";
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
                ApplicationArea = All;
                Caption = 'Release Status';
                Image = ReleaseDoc;
                ShortcutKey = 'Ctrl+F9';

                trigger OnAction()
                var
                    rFC: Record "KVSPSAJob Forecast Header";
                    JobForecastFunctionsLoc: Codeunit "KVSPSAJob Forecast Functions";
                begin
                    CurrPage.SetSelectionFilter(rFC);
                    if rFC.FindSet(true) then
                        repeat
                            Clear(JobForecastFunctionsLoc);
                            JobForecastFunctionsLoc.ReleaseForecast(rFC);
                        until rFC.Next() = 0;
                    CurrPage.Update(false);
                end;
            }
            action(HIS_Reopen)
            {
                ApplicationArea = All;
                Caption = 'Reopen Status';
                Image = ReOpen;

                trigger OnAction()
                var
                    rFC: Record "KVSPSAJob Forecast Header";
                    JobForecastFunctionsLoc: Codeunit "KVSPSAJob Forecast Functions";
                begin
                    CurrPage.SetSelectionFilter(rFC);
                    if rFC.FindSet(true) then
                        repeat
                            Clear(JobForecastFunctionsLoc);
                            JobForecastFunctionsLoc.ReopenForecast(rFC);
                        until rFC.Next() = 0;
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
        addfirst(Category_New)
        {
            actionref(HISKVS_CreationBatch_Promoted; HISKVS_CreationBatch)
            {
            }
        }
        addlast(Category_Process)
        {
            actionref(HIS_Release_Promoted; HIS_Release)
            {
            }
            actionref(HIS_Reopen_Promoted; HIS_Reopen)
            {
            }
        }
        addfirst(Category_Report)
        {
            actionref(HISJobReporting_Promoted; HISJobReporting)
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        StyleBudget := GetStyleText(Rec.HISBudgetStatus);
        StyleAppointment := GetStyleText(Rec.HISAppointmentStatus);
        StyleQuality := GetStyleText(Rec.HISQualityStatus);
        StyleResource := GetStyleText(Rec.HISResourceStatus);
        StyleRisk := GetStyleText(Rec.HISRiskStatus);
    end;

    var
        StyleAppointment, StyleBudget, StyleQuality, StyleResource, StyleRisk : Text;

    local procedure GetStyleText(StatusSignal: Enum HISStatusSignal): Text
    begin
        case StatusSignal of
            Enum::HISStatusSignal::Green:
                exit('Favorable');
            Enum::HISStatusSignal::Yellow:
                exit('Ambiguous');
            Enum::HISStatusSignal::Red:
                exit('Attention');
        end;
    end;
}
#pragma warning restore AL0432
