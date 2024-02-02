#pragma implicitwith disable
pageextension 50233 HISpageextension50233 extends "KVSPSAJob Forecast Card"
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
            field("HISJob Responsibility Center"; Rec."hisJob Responsibility Center")
            {
                Description = 'KVS New';
            }
            field("HISJob Person Responsible"; Rec."hisJob Person Responsible")
            {
                Description = 'KVS New';
            }
            field("HISJob Responsible Name"; Rec."hisJob Responsible Name")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISJob Person Responsible Subst."; Rec."hisJob Person Responsible Subst.")
            {
                Description = 'KVS New';
            }
            field("HISJob Responsible Subst. Name"; Rec."hisJob Responsible Subst. Name")
            {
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
                field("HISDegree of Completion"; Rec."hisDegree of Completion")
                {
                    Description = 'HIS New';
                }
                field("HISProject Phase"; Rec."hisProject Phase")
                {
                    Description = 'HIS New';
                }
                field("HISStatus Summary"; Rec."hisStatus Summary")
                {
                    ColumnSpan = 2;
                    Description = 'HIS New';
                    MultiLine = true;
                    RowSpan = 2;
                }
                field("HISAcceptance Date"; Rec."hisAcceptance Date")
                {
                    Description = 'HIS New';
                }
                field("HISBudget Status"; Rec."hisBudget Status")
                {
                    Description = 'HIS New';
                    StyleExpr = StyleBudget;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("HISAppointment Status"; Rec."hisAppointment Status")
                {
                    Description = 'HIS New';
                    StyleExpr = StyleAppointment;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("HISQuality Status"; Rec."hisQuality Status")
                {
                    Description = 'HIS New';
                    StyleExpr = StyleQuality;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("HISResource Status"; Rec."hisResource Status")
                {
                    Description = 'HIS New';
                    StyleExpr = StyleResource;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("HISRisk Status"; Rec."hisRisk Status")
                {
                    Description = 'HIS New';
                    StyleExpr = StyleRisk;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
            }
        }
        addafter(JobForecastLines)
        {
            part(KVS_BudgetLines; "HISJob Forecast Detail Subform")
            {
                Caption = 'Budget Lines';
                Provider = JobForecastLines;
                SubPageLink = "Job Forecast No." = FIELD("Job Forecast No."),
                              "Job Forecast Line No." = FIELD("Line No.");
                SubPageView = SORTING("Job Forecast No.", "Job Forecast Line No.", "Detail Line No.");
            }
        }
    }
    actions
    {
        addafter(CreateForecast)
        {
            action(HISKVS_CreationBatch)
            {
                Caption = 'Create Forecast Batch';
                Description = 'KVS New';
                Ellipsis = true;
                Image = CreateLinesFromJob;
                RunObject = Report "hisCreate Job Forecast Batch";
            }
            action("KVS_DeleteBatch#")
            {
                Caption = 'Delete Open Forecasts';
                Description = 'KVS New';
                Ellipsis = true;
                Image = Delete;
                RunObject = Report "hisDelete Job Forecasts";
            }
        }
        addafter("Print")
        {
            action("HISExcel Export/Import")
            {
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
                    irExcelMapHeader.SetRange("Page ID", PAGE::"kvspsaJob Forecast Card");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    irExcelMapHeader.FilterGroup(2);
                    if not irExcelMapHeader.FindFirst then
                        Error(C_HIS_NoExcelMappingErr);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal;
                    // HIS105.DAKO--
                end;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
                action(HISJobReporting)
                {
                    Caption = 'Job Reporting';
                    Description = 'KVS New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
            }
        }
    }

    var
        _KVS_: Boolean;

        StyleBudget: Text[50];

        StyleAppointment: Text[50];

        StyleQuality: Text[50];

        StyleResource: Text[50];

        StyleRisk: Text[50];
        C_HIS_NoExcelMappingErr: Label 'No Excel Mapping Definitions found.';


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

