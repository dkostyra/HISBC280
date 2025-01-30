#pragma warning disable AL0432 // TODO HIS Forecast
pageextension 50233 "HISKVSPSAJob Forecast Card" extends "KVSPSAJob Forecast Card"
{
    layout
    {
        addafter(FCDescription)
        {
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
            }
            field(HISJobPersonResponsibleSubst; Rec.HISJobPersonResponsibleSubst)
            {
                ApplicationArea = All;
            }
            field("HISJob Responsible Subst. Name"; Rec."HISJob Responsible Subst. Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
        addafter(General)
        {
            group(HISStatus)
            {
                Caption = 'Status';

                field(HISDegreeOfCompletion; Rec.HISDegreeOfCompletion)
                {
                    ApplicationArea = All;
                }
                field("HISProject Phase"; Rec."HISProject Phase")
                {
                    ApplicationArea = All;
                }
                field("HISStatus Summary"; Rec."HISStatus Summary")
                {
                    ApplicationArea = All;
                    ColumnSpan = 2;
                    MultiLine = true;
                    RowSpan = 2;
                }
                field("HISAcceptance Date"; Rec.HISAcceptanceDate)
                {
                    ApplicationArea = All;
                }
                field(HISBudgetStatus; Rec.HISBudgetStatus)
                {
                    ApplicationArea = All;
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
        addafter(JobForecastLines)
        {
            part(HISForecastDetails; "HISJob Forecast Detail Subform")
            {
                ApplicationArea = All;
                Caption = 'Budget Lines';
                Provider = JobForecastLines;
                SubPageLink = "Job Forecast No." = field("Job Forecast No."),
                              "Job Forecast Line No." = field("Line No.");
                SubPageView = sorting("Job Forecast No.", "Job Forecast Line No.", "Detail Line No.");
            }
        }
    }
    actions
    {
        addafter(CreateForecast)
        {
            action(HISKVS_CreationBatch)
            {
                ApplicationArea = All;
                Caption = 'Create Forecast Batch';
                Ellipsis = true;
                Image = CreateLinesFromJob;
                RunObject = report "HISCreate Job Forecast Batch";
            }
            action("KVS_DeleteBatch#")
            {
                ApplicationArea = All;
                Caption = 'Delete Open Forecasts';
                Ellipsis = true;
                Image = Delete;
                RunObject = report "HISDelete Job Forecasts";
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
            group(HISHoermann)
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
        addfirst(Category_Report)
        {
            actionref(HISJobReporting_Promoted; HISJobReporting)
            {
            }
        }
    }

    var
        StyleAppointment, StyleBudget, StyleQuality, StyleResource, StyleRisk : Text;

    trigger OnAfterGetRecord()
    begin
        StyleBudget := GetStyleText(Rec.HISBudgetStatus);
        StyleAppointment := GetStyleText(Rec.HISAppointmentStatus);
        StyleQuality := GetStyleText(Rec.HISQualityStatus);
        StyleResource := GetStyleText(Rec.HISResourceStatus);
        StyleRisk := GetStyleText(Rec.HISRiskStatus);
    end;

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