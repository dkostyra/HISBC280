#pragma implicitwith disable
pageextension 50233 "HISKVSPSAJob Forecast Card" extends "KVSPSAJob Forecast Card"
{
    // #1..18
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     50           Added Budget Line Subpage
    //                         100          New Action to Print Job Report from Forecast
    //                         154          Add Creation Batch, Add Delete Forecast-Action, Add New Fields with Job Infos
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS233  2021-03-22  DAKO    HIS233       New Fields "Degree of Completion","Project Phase","Status Summary","Budget Status",
    //                                                         "Appointment Status","Quality Status","Resource Status","Risk Status"
    // 002 HIS315  2021-08-04  DAKO    200054352    New Field "Acceptance Date"
    layout
    {
        addafter(FCDescription)
        {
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
            }
        }
        addafter(General)
        {
            group(HISStatus)
            {
                Caption = 'Status';
                Description = 'HIS New';
                field("HISDegree of Completion"; Rec."HISDegree of Completion")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISProject Phase"; Rec."HISProject Phase")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISStatus Summary"; Rec."HISStatus Summary")
                {
                    ApplicationArea = All;
                    ColumnSpan = 2;
                    Description = 'HIS New';
                    MultiLine = true;
                    RowSpan = 2;
                }
                field("HISAcceptance Date"; Rec."HISAcceptance Date")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISBudget Status"; Rec."HISBudget Status")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                    StyleExpr = StyleBudget;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("HISAppointment Status"; Rec."HISAppointment Status")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                    StyleExpr = StyleAppointment;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("HISQuality Status"; Rec."HISQuality Status")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                    StyleExpr = StyleQuality;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("HISResource Status"; Rec."HISResource Status")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                    StyleExpr = StyleResource;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("HISRisk Status"; Rec."HISRisk Status")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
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
            part(KVS_BudgetLines; "HISJob Forecast Detail Subform")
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
                Description = 'KVS New';
                Ellipsis = true;
                Image = CreateLinesFromJob;
                RunObject = report "HISCreate Job Forecast Batch";
            }
            action("KVS_DeleteBatch#")
            {
                ApplicationArea = All;
                Caption = 'Delete Open Forecasts';
                Description = 'KVS New';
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
                Description = 'HIS New';
                Image = Excel;

                trigger OnAction()
                var
                    irExcelMapHeader: Record "HISExcel Mapping Header";
                    iExcelMapList: Page "HISExcel Mapping List";
                begin
                    // HIS105.DAKO++
                    irExcelMapHeader.FilterGroup(0);
                    irExcelMapHeader.SetRange("Page ID", Page::"KVSPSAJob Forecast Card");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    irExcelMapHeader.FilterGroup(2);
                    if not irExcelMapHeader.FindFirst() then
                        Error(C_HIS_NoExcelMappingErr);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal();
                    // HIS105.DAKO--
                end;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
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

        C_HIS_NoExcelMappingErr: Label 'No Excel Mapping Definitions found.';

        StyleAppointment: Text[50];
        StyleBudget: Text[50];

        StyleQuality: Text[50];

        StyleResource: Text[50];

        StyleRisk: Text[50];

    //Unsupported feature: Code Insertion on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //begin
    /*
    // HIS.DAKO++
    StyleBudget := GetStyleText("Budget Status");
    StyleAppointment := GetStyleText("Appointment Status");
    StyleQuality := GetStyleText("Quality Status");
    StyleResource := GetStyleText("Resource Status");
    StyleRisk := GetStyleText("Risk Status");
    // HIS.DAKO--
    */
    //end;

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

#pragma implicitwith restore
