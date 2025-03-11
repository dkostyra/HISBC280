report 50050 "HISJQ Pmt. Import"
{
    ApplicationArea = All;
    Caption = 'JQ Pmt. Import';
    // ToDo KVS OPP Function missing, FileHandling (all commented lines had been functional)

    ProcessingOnly = true;
    UseRequestPage = false;
    UsageCategory = None;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            MaxIteration = 1;

            trigger OnAfterGetRecord()
            var
                ErrorLabel: Label 'This report is not ready to use. Please contact Administrator.';
            // OPPOnPremisesTools: Codeunit "OPP On Premises Tools";
            begin
                Error(ErrorLabel);
                //ImportDirectories(true, 0);
                // OPPOnPremisesTools.ImportDirectories(true, 0);
            end;
        }
    }
    /*
        labels { }

        var
            PmtInterface: Record "OPP Pmt. Import Interface";
            OPplusSetup: Record "OPP Pmt. Import Setup";
            FileMgt: Codeunit "File Management";
            OPPTriggerMgt: Codeunit "OPP Trigger Management";
            Text001: Label '%1: No such Directory.';

        internal procedure ImportDirectories(SetupDir: Boolean; RecNo: Integer)
        var
            PmtImportDir: Record "OPP Pmt. Import Directory";
            LicInfo: Codeunit "OPP License Information";
            CheckFileExists: Boolean;
            Window: Dialog;
            FilesProcessed: Integer;
            FilesToProcess: Integer;
            New: Integer;
            NewInterface: Integer;
            NewInterfaces: Integer;
            OldInterfaces: Integer;
            Text10000: Label 'Directory #1#################';
            Text10002: Label 'Handled %1 of %2 files.';
            Text30000: Label 'Interface #3#################';
            Text40000: Label 'File #2#################';
            TextErrorBatch: Label 'Within external processing an error occured. (Errorcode %1).';
            ErrorCode: Text[30];
            Filemask: Text[30];
            HelpText: Text[30];
            ZIPFileMask: Text[30];
            MessageFilename: Text[255];
            BackupFolder: Text[1024];
            ImportFileName: Text[1024];
            ImportFolder: Text[1024];
        begin
            OPplusSetup.Get();

            // Test Setup MT940 directory
            if SetupDir then
                if RecNo = -1 then begin
                    OPplusSetup.TestField("CAMT Import Path");
                    OPplusSetup.TestField("CAMT Backup Path");
                    // if OPPTriggerMgt.IsGUIAllowed then begin
                    //     if not FileMgt.ClientDirectoryExists(OPplusSetup."CAMT Import Path") then
                    //         Error(Text001, OPplusSetup."CAMT Import Path");
                    //     if not FileMgt.ClientDirectoryExists(OPplusSetup."CAMT Backup Path") then
                    //         Error(Text001, OPplusSetup."CAMT Backup Path");
                    // end else begin
                    //     if not FileMgt.ServerDirectoryExists(OPplusSetup."CAMT Import Path") then
                    //         exit;
                    //     if not FileMgt.ServerDirectoryExists(OPplusSetup."CAMT Backup Path") then
                    //         exit;
                    // end;
                end else begin
                    OPplusSetup.TestField("MT940 Import Path");
                    OPplusSetup.TestField("MT940 Backup Path");
                    // if OPPTriggerMgt.IsGUIAllowed then begin
                    //     if not FileMgt.ClientDirectoryExists(OPplusSetup."MT940 Import Path") then
                    //         Error(Text001, OPplusSetup."MT940 Import Path");
                    //     if not FileMgt.ClientDirectoryExists(OPplusSetup."MT940 Backup Path") then
                    //         Error(Text001, OPplusSetup."MT940 Backup Path");
                    // end else begin
                    //     if not FileMgt.ServerDirectoryExists(OPplusSetup."MT940 Import Path") then
                    //         Error(Text001, OPplusSetup."MT940 Import Path");
                    //     if not FileMgt.ServerDirectoryExists(OPplusSetup."MT940 Backup Path") then
                    //         Error(Text001, OPplusSetup."MT940 Backup Path");
                    // end;
                end;
        end;
        */
}
