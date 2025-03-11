report 50091 "HISSave Job Report To File"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Save Job Report To File';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", Status, "KVSPSAJob Type";

            trigger OnAfterGetRecord()
            var
                JobLoc: Record Job;
                JobReportingLoc: Report "HISJob Reporting";
                TempBlob: Codeunit "Temp Blob";
                MyOutstream: OutStream;
                ClientFileNameLoc: Text;
                ExtensionLoc: Text;
                ServerfileNameLoc: Text;
            begin

                JobLoc := Job;
                JobLoc.SetRecFilter();

                JobReportingLoc.SetOptions(
                  DateFilter, ReportLayoutTypeChoice, ReportingTypeAmtChoice, ShowErrorKVSPSAJobAccSchCellCalcErrType, UpdateJobAccEntries,
                  MaxRemBudgetFilter, MinRemBudgetFilter, MinJobResultFullCostFilter, MaxJobResultFullCostFilter,
                  UseAlternativeLayout, JobColumnLayoutName, JobAccScheduleName);

                JobReportingLoc.SetTableView(JobLoc);

                Clear(TempBlob);
                TempBlob.CreateOutStream(MyOutstream);
                case SaveAsFileType of
                    Enum::HISSaveAsFileType::PDF:
                        JobReportingLoc.SaveAs('', ReportFormat::Pdf, MyOutstream);
                    Enum::HISSaveAsFileType::Excel:
                        JobReportingLoc.SaveAs('', ReportFormat::Excel, MyOutstream);
                    Enum::HISSaveAsFileType::Word:
                        JobReportingLoc.SaveAs('', ReportFormat::Word, MyOutstream);
                end;

                /* TODO - Speichern auf Dateisystem nicht mehr möglich. Speichern in Berichtstabelle, oder versand als Mail?
                 oder speichern auf Azure File Storage / Azure Blob Storage?
                 Bereits erfolgt: TempBlob Codeunit wird verwendet, der Bericht wird hier gespeichert

                 */
                FileManagement.BLOBExport(TempBlob, 'Job Report', false); //?
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';

                    field(FileType; SaveAsFileType)
                    {
                        ApplicationArea = All;
                        Caption = 'File Format';
                    }
                    field(ReportingTypeChoice; ReportLayoutTypeChoice)
                    {
                        ApplicationArea = All;
                        Caption = 'Manual Choice of Reporting Type';
                    }
                    field(ReportingTypeAmtChoiceFld; ReportingTypeAmtChoice)
                    {
                        ApplicationArea = All;
                        AutoFormatExpression = '';
                        AutoFormatType = 1;
                        Caption = 'Order Value (LCY) for Extended Reporting';
                        ToolTip = 'This Value will only be respected, if the reporting type "By Order Value" is chosen.';
                    }
                    field(UpdateJobAccEntriesFld; UpdateJobAccEntries)
                    {
                        ApplicationArea = All;
                        Caption = 'Update Job Account Entries';
                    }
                    group(Projektkontenschema)
                    {
                        Caption = 'Job Account Schedule';
                        field(DateFilterFld; DateFilter)
                        {
                            ApplicationArea = All;
                            Caption = 'Date Filter';
                            ShowMandatory = true;

                            trigger OnValidate()
                            var
                                FilterTokens: Codeunit "Filter Tokens";
                            begin
                                FilterTokens.MakeDateFilter(DateFilter);
                            end;
                        }
                        field(ShowError; ShowErrorKVSPSAJobAccSchCellCalcErrType)
                        {
                            ApplicationArea = All;
                            Caption = 'Show Error';
                        }
                        field(UseAlternativeLayoutFld; UseAlternativeLayout)
                        {
                            ApplicationArea = All;
                            Caption = 'Use Alternative Job Account Schedule';
                            Visible = AltLayoutVisible;

                            trigger OnValidate()
                            begin
                                FillJobAccInfo();
                            end;
                        }
                        field(JobAccScheduleNameFld; JobAccScheduleName)
                        {
                            ApplicationArea = All;
                            Caption = 'Account Schedule Name';
                            Editable = false;
                            Visible = AltLayoutVisible;
                        }
                        field(JobColumnLayoutNameFld; JobColumnLayoutName)
                        {
                            ApplicationArea = All;
                            Caption = 'Column Layout Name';
                            Editable = false;
                            Visible = AltLayoutVisible;
                        }
                    }
                    group("Abgespeckte Projektauswertung")
                    {
                        Caption = 'Slim Job Reporting';
                        field(MinRemBudgetFilterFld; MinRemBudgetFilter)
                        {
                            ApplicationArea = All;
                            BlankZero = true;
                            Caption = 'Min. Remaining Budget';
                        }
                        field(MaxRemBudgetFilterFld; MaxRemBudgetFilter)
                        {
                            ApplicationArea = All;
                            BlankZero = true;
                            Caption = 'Max. Remaining Budget';
                        }
                    }
                    group("Erweiterte Projektauswertung")
                    {
                        Caption = 'Extended Job Reporting';
                        field(MinJobResultFullCostFilterFld; MinJobResultFullCostFilter)
                        {
                            ApplicationArea = All;
                            BlankZero = true;
                            Caption = 'Min. Job Result to Full Cost';
                        }
                        field(MaxJobResultFullCostFilterFld; MaxJobResultFullCostFilter)
                        {
                            ApplicationArea = All;
                            BlankZero = true;
                            Caption = 'Max. Job Result to Full Cost';
                        }
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            ReportLayoutTypeChoice := ReportLayoutTypeChoice::FromSetup;
            ReportingTypeAmtChoice := JobReportingSetup."Order Value (LCY) f. Ext.";

            AltLayoutVisible := JobReportingSetup."Alt. Job Column Layout Name" <> '';
            if not AltLayoutVisible then
                UseAlternativeLayout := false;

            FillJobAccInfo();
        end;
    }

    labels { }

    trigger OnPreReport()
    begin
        if SaveToPath = '' then
            Error(C_EnterPathErr);
    end;

    var
        JobReportingSetup: Record HISJobReportingSetup;
        FileManagement: Codeunit "File Management";
        AltLayoutVisible: Boolean;
        UpdateJobAccEntries: Boolean;
        UseAlternativeLayout: Boolean;
        JobAccScheduleName: Code[10];
        JobColumnLayoutName: Code[10];
        MaxJobResultFullCostFilter: Decimal;
        MaxRemBudgetFilter: Decimal;
        MinJobResultFullCostFilter: Decimal;
        MinRemBudgetFilter: Decimal;
        ReportingTypeAmtChoice: Decimal;
        ReportLayoutTypeChoice: Enum HISReportLayoutTypeChoice;
        SaveAsFileType: Enum HISSaveAsFileType;
        ShowErrorKVSPSAJobAccSchCellCalcErrType: Enum KVSPSAJobAccSchCellCalcErrType;
        C_ClientPathErr: Label 'Path %1 cannot be found.';
        C_EnterPathErr: Label 'Please enter path.';
        C_FolderDlg: Label 'Save Job Reports to';
        DateFilter: Text;
        SaveToPath: Text;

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
}
