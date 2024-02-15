#pragma implicitwith disable
pageextension 50235 HISpageextension50235 extends "kvspsaJob Forecast List"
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
                Description = 'KVS New';
            }
            field("HISJob Responsibility Center"; Rec."HISJob Responsibility Center")
            {
                Description = 'KVS New';
            }
            field("HISJob Person Responsible"; Rec."HISJob Person Responsible")
            {
                Description = 'KVS New';
            }
            field("HISJob Responsible Name"; Rec."HISJob Responsible Name")
            {
                Description = 'KVS New';
                DrillDown = false;
                Visible = false;
            }
            field("HISJobPersonResponsibleSubst"; Rec."HISJobPersonResponsibleSubst")
            {
                Description = 'KVS New';
            }
            field("HISJob Responsible Subst. Name"; Rec."HISJob Responsible Subst. Name")
            {
                Description = 'KVS New';
                DrillDown = false;
                Visible = false;
            }

            field("HISDegree of Completion"; Rec."HISDegree of Completion")
            {
                Description = 'HIS';
            }
            field("HISProject Phase"; Rec."HISProject Phase")
            {
                Description = 'HIS';
            }
            field("HISStatus Summary"; Rec."HISStatus Summary")
            {
                ColumnSpan = 2;
                Description = 'HIS';
                MultiLine = true;
                RowSpan = 2;
            }
            field("HISAcceptance Date"; Rec."HISAcceptance Date")
            {
                Description = 'HIS';
            }
            field("HISBudget Status"; Rec."HISBudget Status")
            {
                Description = 'HIS';
                StyleExpr = StyleBudget;

                trigger OnValidate()
                begin
                    CurrPage.Update;
                end;
            }
            field("HISAppointment Status"; Rec."HISAppointment Status")
            {
                StyleExpr = StyleAppointment;

                trigger OnValidate()
                begin
                    CurrPage.Update;
                end;
            }
            field("HISQuality Status"; Rec."HISQuality Status")
            {
                StyleExpr = StyleQuality;

                trigger OnValidate()
                begin
                    CurrPage.Update;
                end;
            }
            field("HISResource Status"; Rec."HISResource Status")
            {
                StyleExpr = StyleResource;

                trigger OnValidate()
                begin
                    CurrPage.Update;
                end;
            }
            field("HISRisk Status"; Rec."HISRisk Status")
            {
                StyleExpr = StyleRisk;

                trigger OnValidate()
                begin
                    CurrPage.Update;
                end;
            }
        }
    }
    actions
    {
        addfirst(processing)
        {
            // ToDo : Missing Report 500600
            // action(HISKVS_CreationBatch)
            // {
            //     Caption = 'Create Forecast Batch';
            //     Description = 'KVS New';
            //     Ellipsis = true;
            //     Image = CreateLinesFromJob;
            //     Promoted = true;
            //     PromotedCategory = New;
            //     PromotedIsBig = true;
            //     RunObject = Report Report500600;
            // }
            action(HISKVS_DeleteBatch)
            {
                Caption = 'Delete Open Forecasts';
                Description = 'KVS New';
                Ellipsis = true;
                Image = Delete;
                RunObject = Report "hisDelete Job Forecasts";
            }
            // ToDo : Release / Open Forecasts
            // action(HIS_Release)
            // {
            //     Caption = 'Release Status';
            //     Description = 'HIS New';
            //     Image = ReleaseDoc;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     ShortCutKey = 'Ctrl+F9';

            //     trigger OnAction()
            //     var
            //         JobForecastFunctionsLoc: Codeunit "kvspsaJob Forecast Functions";
            //         rFC: Record "KVSPSAJob Forecast Header";
            //     begin
            //         // HIS225.DAKO++
            //         CurrPage.SetSelectionFilter(rFC);
            //         if rFC.FindSet(true) then
            //             repeat
            //                 Clear(JobForecastFunctionsLoc);
            //                 JobForecastFunctionsLoc.ReleaseForecast(rFC);
            //             until rFC.Next = 0;
            //         CurrPage.Update(false);
            //         // HIS225.DAKO--
            //     end;
            // }
            // action(HIS_Reopen)
            // {
            //     Caption = 'Reopen Status';
            //     Description = 'HIS New';
            //     Image = ReOpen;
            //     Promoted = true;
            //     PromotedCategory = Process;

            //     trigger OnAction()
            //     var
            //         JobForecastFunctionsLoc: Codeunit "kvspsaJob Forecast Functions";
            //         rFC: Record "KVSPSAJob Forecast Header";
            //     begin
            //         // HIS225.DAKO++
            //         CurrPage.SetSelectionFilter(rFC);
            //         if rFC.FindSet(true) then
            //             repeat
            //                 Clear(JobForecastFunctionsLoc);
            //                 JobForecastFunctionsLoc.ReopenForecast(rFC);
            //             until rFC.Next = 0;
            //         CurrPage.Update(false);
            //         // HIS225.DAKO--
            //     end;
            // }
        }
        addafter("Print")
        {
            action("HISExcel Export/Import")
            {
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
                    irExcelMapHeader.SetRange("Page ID", PAGE::"kvspsaJob Forecast Card");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    Rec.FilterGroup(2);
                    if not irExcelMapHeader.FindFirst then
                        Error(TextErrExcelMap);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal;
                    // HIS105.DAKO--
                end;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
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
        TextErrExcelMap: Label 'No Excel Mapping Definitions found.';

        StyleBudget: Text;

        StyleAppointment: Text;

        StyleQuality: Text;

        StyleResource: Text;

        StyleRisk: Text;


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

#pragma implicitwith restore

