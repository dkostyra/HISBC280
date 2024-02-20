report 50091 "HISSave Job Report To File"
{
    ApplicationArea = All;
    Caption = 'HISSave Job Report To File';
    // ToDo : Check if Object still necessary
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-18  stw     1359         Created. Allows User to save Job Report as File.
    /*
        Caption = 'Save Job Report To File';
        ProcessingOnly = true;

        dataset
        {
            dataitem(Job; Job)
            {
                RequestFilterFields = "No.", Status, "Job Type";

                trigger OnAfterGetRecord()
                var
                    JobLoc: Record Job;
                    JobReportingLoc: Report "HISJob Reporting";
                    ServerfileNameLoc: Text;
                    ClientFileNameLoc: Text;
                    ExtensionLoc: Text;
                begin
                    ServerfileNameLoc := FileManagement.ServerTempFileName('.pdf');

                    JobLoc := Job;
                    JobLoc.SetRecFilter;

                    JobReportingLoc.SetOptions(
                      DateFilter, ReportingTypeChoice, ReportingTypeAmtChoice, ShowError, UpdateJobAccEntries,
                      MaxRemBudgetFilter, MinRemBudgetFilter, MinJobResultFullCostFilter, MaxJobResultFullCostFilter,
                      UseAlternativeLayout, JobColumnLayoutName, JobAccScheduleName);

                    JobReportingLoc.SetTableView(JobLoc);
                    case FileType of
                        FileType::PDF:
                            begin
                                JobReportingLoc.SaveAsPdf(ServerfileNameLoc);
                                ExtensionLoc := 'pdf';
                            end;
                        FileType::Excel:
                            begin
                                JobReportingLoc.SaveAsExcel(ServerfileNameLoc);
                                ExtensionLoc := 'xlsx';
                            end;
                        FileType::Word:
                            begin
                                JobReportingLoc.SaveAsWord(ServerfileNameLoc);
                                ExtensionLoc := 'docx';
                            end;
                    end;
                    ClientFileNameLoc := FileManagement.CombinePath(SaveToPath, FileManagement.StripNotsupportChrInFileName(StrSubstNo('%1 %2.%3', "No.", Description, ExtensionLoc)));
                    FileManagement.DownloadToFile(ServerfileNameLoc, ClientFileNameLoc);
                    FileManagement.DeleteServerFile(ServerfileNameLoc);
                end;
            }
        }

        requestpage
        {
            layout
            {
                area(content)
                {
                    group(Optionen)
                    {
                        Caption = 'Options';
                        field(SaveToPath; SaveToPath)
                        {
                            Caption = 'Save in';
                            ShowMandatory = true;

                            trigger OnAssistEdit()
                            begin
                                FileManagement.SelectFolderDialog(C_FolderDlg, SaveToPath);
                            end;

                            trigger OnValidate()
                            begin
                                if SaveToPath <> '' then begin
                                    if not FileManagement.ClientDirectoryExists(SaveToPath) then begin
                                        Error(C_ClientPathErr);
                                    end;
                                end;
                            end;
                        }
                        field(FileType; FileType)
                        {
                            Caption = 'File Format';
                            OptionCaption = 'PDF,Excel,Word';
                        }
                        field(ReportingTypeChoice; ReportingTypeChoice)
                        {
                            Caption = 'Manual Choice of Reporting Type';
                            OptionCaption = 'From Setup,Slim,Extended,By Order Value';
                        }
                        field(ReportingTypeAmtChoice; ReportingTypeAmtChoice)
                        {
                            AutoFormatExpression = '';
                            AutoFormatType = 1;
                            Caption = 'Order Value (LCY) for Extended Reporting';
                            ToolTip = 'This Value will only be respected, if the reporting type "By Order Value" is chosen.';
                        }
                        field(UpdateJobAccEntries; UpdateJobAccEntries)
                        {
                            Caption = 'Update Job Account Entries';
                        }
                        group(Projektkontenschema)
                        {
                            Caption = 'Job Account Schedule';
                            field(DateFilter; DateFilter)
                            {
                                Caption = 'Date Filter';
                                ShowMandatory = true;

                                trigger OnValidate()
                                var
                                    TextManagementLoc: Codeunit TextManagement;
                                begin
                                    TextManagementLoc.MakeDateFilter(DateFilter);
                                end;
                            }
                            field(ShowError; ShowError)
                            {
                                Caption = 'Show Error';
                                OptionCaption = 'None,Division by Zero,Period Error,Both';
                            }
                            field(UseAlternativeLayout; UseAlternativeLayout)
                            {
                                Caption = 'Use Alternative Job Account Schedule';
                                Visible = AltLayoutVisible;

                                trigger OnValidate()
                                begin
                                    FillJobAccInfo;
                                end;
                            }
                            field(JobAccScheduleName; JobAccScheduleName)
                            {
                                Caption = 'Account Schedule Name';
                                Editable = false;
                                Visible = AltLayoutVisible;
                            }
                            field(JobColumnLayoutName; JobColumnLayoutName)
                            {
                                Caption = 'Column Layout Name';
                                Editable = false;
                                Visible = AltLayoutVisible;
                            }
                        }
                        group("Abgespeckte Projektauswertung")
                        {
                            Caption = 'Slim Job Reporting';
                            field(MinRemBudgetFilter; MinRemBudgetFilter)
                            {
                                BlankZero = true;
                                Caption = 'Min. Remaining Budget';
                            }
                            field(MaxRemBudgetFilter; MaxRemBudgetFilter)
                            {
                                BlankZero = true;
                                Caption = 'Max. Remaining Budget';
                            }
                        }
                        group("Erweiterte Projektauswertung")
                        {
                            Caption = 'Extended Job Reporting';
                            field(MinJobResultFullCostFilter; MinJobResultFullCostFilter)
                            {
                                BlankZero = true;
                                Caption = 'Min. Job Result to Full Cost';
                            }
                            field(MaxJobResultFullCostFilter; MaxJobResultFullCostFilter)
                            {
                                BlankZero = true;
                                Caption = 'Max. Job Result to Full Cost';
                            }
                        }
                    }
                }
            }

            actions
            {
            }

            trigger OnOpenPage()
            begin
                ReportingTypeChoice := ReportingTypeChoice::FromSetup;
                ReportingTypeAmtChoice := JobReportingSetup."Order Value (LCY) f. Ext.";

                AltLayoutVisible := JobReportingSetup."Alt. Job Column Layout Name" <> '';
                if not AltLayoutVisible then begin
                    UseAlternativeLayout := false;
                end;

                FillJobAccInfo;
            end;
        }

        labels
        {
        }

        trigger OnPreReport()
        begin
            if SaveToPath = '' then begin
                Error(C_EnterPathErr);
            end;
        end;

        var
            JobReportingSetup: Record "HISJob Reporting Setup";
            FileManagement: Codeunit "File Management";
            SaveToPath: Text;
            C_FolderDlg: Label 'Save Job Reports to';
            C_ClientPathErr: Label 'Path %1 cannot be found.';
            FileType: Option PDF,Excel,Word;
            DateFilter: Text;
            ReportingTypeChoice: Option FromSetup,Slim,Extended,ByAmount;
            ReportingTypeAmtChoice: Decimal;
            ShowError: Option "None","Division by Zero","Period Error",Both;
            UpdateJobAccEntries: Boolean;
            MaxRemBudgetFilter: Decimal;
            MinRemBudgetFilter: Decimal;
            MinJobResultFullCostFilter: Decimal;
            MaxJobResultFullCostFilter: Decimal;
            UseAlternativeLayout: Boolean;
            AltLayoutVisible: Boolean;
            JobColumnLayoutName: Code[10];
            JobAccScheduleName: Code[10];
            C_EnterPathErr: Label 'Please enter path.';

        local procedure FillJobAccInfo()
        begin
            if not UseAlternativeLayout then begin
                JobColumnLayoutName := JobReportingSetup."Job Column Layout Name";
                JobAccScheduleName := JobReportingSetup."Job Acc. Schedule Name";
            end else begin
                JobColumnLayoutName := JobReportingSetup."Alt. Job Column Layout Name";
                JobAccScheduleName := JobReportingSetup."Alt. Job Acc. Schedule Name";
            end;
        end;
        */
}
