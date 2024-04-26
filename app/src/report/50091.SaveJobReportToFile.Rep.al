report 50091 "HISSave Job Report To File"
{
    ApplicationArea = All;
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
                ServerfileNameLoc: Text;
                ClientFileNameLoc: Text;
                ExtensionLoc: Text;
                MyOutstream: OutStream;
            begin

                JobLoc := Job;
                JobLoc.SetRecFilter;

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
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';

                    field(FileType; SaveAsFileType)
                    {
                        Caption = 'File Format';
                    }
                    field(ReportingTypeChoice; ReportLayoutTypeChoice)
                    {
                        Caption = 'Manual Choice of Reporting Type';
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
                                FilterTokens: Codeunit "Filter Tokens";
                            begin
                                FilterTokens.MakeDateFilter(DateFilter);
                            end;
                        }
                        field(ShowError; ShowErrorKVSPSAJobAccSchCellCalcErrType)
                        {
                            Caption = 'Show Error';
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
            ReportLayoutTypeChoice := ReportLayoutTypeChoice::FromSetup;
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
        JobReportingSetup: Record HISJobReportingSetup;
        FileManagement: Codeunit "File Management";
        SaveToPath: Text;
        C_FolderDlg: Label 'Save Job Reports to';
        C_ClientPathErr: Label 'Path %1 cannot be found.';
        SaveAsFileType: Enum HISSaveAsFileType;
        DateFilter: Text;
        ReportLayoutTypeChoice: Enum HISReportLayoutTypeChoice;
        ReportingTypeAmtChoice: Decimal;
        ShowErrorKVSPSAJobAccSchCellCalcErrType: enum KVSPSAJobAccSchCellCalcErrType;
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
}
