pageextension 50235 HISpageextension50235 extends "Job Forecast List"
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
        addafter("Job Description")
        {
            field("HISFC Description"; "FC Description")
            {
                Description = 'KVS New';
            }
            field("HISJob Responsibility Center"; "Job Responsibility Center")
            {
                Description = 'KVS New';
            }
            field("HISJob Person Responsible"; "Job Person Responsible")
            {
                Description = 'KVS New';
            }
            field("HISJob Responsible Name"; "Job Responsible Name")
            {
                Description = 'KVS New';
                DrillDown = false;
                Visible = false;
            }
            field("HISJob Person Responsible Subst."; "Job Person Responsible Subst.")
            {
                Description = 'KVS New';
            }
            field("HISJob Responsible Subst. Name"; "Job Responsible Subst. Name")
            {
                Description = 'KVS New';
                DrillDown = false;
                Visible = false;
            }
        }
        addafter("Fixed")
        {
            field("HISDegree of Completion"; "Degree of Completion")
            {
                Description = 'HIS';
            }
            field("HISProject Phase"; "Project Phase")
            {
                Description = 'HIS';
            }
            field("HISStatus Summary"; "Status Summary")
            {
                ColumnSpan = 2;
                Description = 'HIS';
                MultiLine = true;
                RowSpan = 2;
            }
            field("HISAcceptance Date"; "Acceptance Date")
            {
                Description = 'HIS';
            }
            field("HISBudget Status"; "Budget Status")
            {
                Description = 'HIS';
                StyleExpr = StyleBudget;

                trigger OnValidate()
                begin
                    CurrPage.Update;
                end;
            }
            field("HISAppointment Status"; "Appointment Status")
            {
                StyleExpr = StyleAppointment;

                trigger OnValidate()
                begin
                    CurrPage.Update;
                end;
            }
            field("HISQuality Status"; "Quality Status")
            {
                StyleExpr = StyleQuality;

                trigger OnValidate()
                begin
                    CurrPage.Update;
                end;
            }
            field("HISResource Status"; "Resource Status")
            {
                StyleExpr = StyleResource;

                trigger OnValidate()
                begin
                    CurrPage.Update;
                end;
            }
            field("HISRisk Status"; "Risk Status")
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
            action(HISKVS_CreationBatch)
            {
                Caption = 'Create Forecast Batch';
                Description = 'KVS New';
                Ellipsis = true;
                Image = CreateLinesFromJob;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                RunObject = Report Report500600;
            }
            action(HISKVS_DeleteBatch)
            {
                Caption = 'Delete Open Forecasts';
                Description = 'KVS New';
                Ellipsis = true;
                Image = Delete;
                RunObject = Report "Delete Job Forecasts";
            }
            action(HIS_Release)
            {
                Caption = 'Release Status';
                Description = 'HIS New';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+F9';

                trigger OnAction()
                var
                    JobForecastFunctionsLoc: Codeunit "Job Forecast Functions";
                    rFC: Record "Job Forecast Header";
                begin
                    // HIS225.DAKO++
                    CurrPage.SetSelectionFilter(rFC);
                    if rFC.FindSet(true) then
                        repeat
                            Clear(JobForecastFunctionsLoc);
                            JobForecastFunctionsLoc.ReleaseForecast(rFC);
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

                trigger OnAction()
                var
                    JobForecastFunctionsLoc: Codeunit "Job Forecast Functions";
                    rFC: Record "Job Forecast Header";
                begin
                    // HIS225.DAKO++
                    CurrPage.SetSelectionFilter(rFC);
                    if rFC.FindSet(true) then
                        repeat
                            Clear(JobForecastFunctionsLoc);
                            JobForecastFunctionsLoc.ReopenForecast(rFC);
                        until rFC.Next = 0;
                    CurrPage.Update(false);
                    // HIS225.DAKO--
                end;
            }
        }
        addafter("&Print")
        {
            action("HISExcel Export/Import")
            {
                Caption = 'Excel Export/Import';
                Description = 'HIS new';
                Image = Excel;

                trigger OnAction()
                var
                    irExcelMapHeader: Record "Excel Mapping Header";
                    iExcelMapList: Page "Excel Mapping List";
                begin
                    // HIS105.DAKO++
                    FilterGroup(0);
                    irExcelMapHeader.SetRange("Page ID", PAGE::"Job Forecast Card");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    FilterGroup(2);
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
        [InDataSet]
        StyleBudget: Text;
        [InDataSet]
        StyleAppointment: Text;
        [InDataSet]
        StyleQuality: Text;
        [InDataSet]
        StyleResource: Text;
        [InDataSet]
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

