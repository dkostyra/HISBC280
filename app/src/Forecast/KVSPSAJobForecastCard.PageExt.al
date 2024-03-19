#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
pageextension 50233 "HISKVSPSAJob Forecast Card" extends "KVSPSAJob Forecast Card"
{
    layout
    {
        addafter(FCDescription)
        {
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

                field("HISDegree of Completion"; Rec."HISDegree of Completion")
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
                field("HISAcceptance Date"; Rec."HISAcceptance Date")
                {
                    ApplicationArea = All;

                }
                field("HISBudget Status"; Rec."HISBudget Status")
                {
                    ApplicationArea = All;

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
                    irExcelMapHeader: Record "HISExcel Mapping Header";
                    iExcelMapList: Page "HISExcel Mapping List";
                begin
                    irExcelMapHeader.FilterGroup(0);
                    irExcelMapHeader.SetRange("Page ID", Page::"KVSPSAJob Forecast Card");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    irExcelMapHeader.FilterGroup(2);
                    if not irExcelMapHeader.FindFirst() then
                        Error(C_HIS_NoExcelMappingErr);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal();
                end;
            }
            group(HISHörmann)
            {
                Caption = 'Hörmann';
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
        C_HIS_NoExcelMappingErr: Label 'No Excel Mapping Definitions found.';

        StyleAppointment, StyleBudget, StyleQuality, StyleResource, StyleRisk : Text;

    trigger OnAfterGetRecord()
    begin
        StyleBudget := GetStyleText(Rec."HISBudget Status");
        StyleAppointment := GetStyleText(Rec."HISAppointment Status");
        StyleQuality := GetStyleText(Rec."HISQuality Status");
        StyleResource := GetStyleText(Rec."HISResource Status");
        StyleRisk := GetStyleText(Rec."HISRisk Status");
    end;

    local procedure GetStyleText(pStatus: Integer): Text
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