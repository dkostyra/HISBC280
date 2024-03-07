report 50050 "HISJQ Pmt. Import"
{
    Caption = 'JQ Pmt. Import';
    ApplicationArea = All;
    // ToDo : Check if Object still needed    ApplicationArea = All;

    /*
    // HIS
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/JQPmtImport.rdlc';

    ProcessingOnly = false;
    UseRequestPage = false;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            MaxIteration = 1;

            trigger OnAfterGetRecord()
            var
                OPPOnPremisesTools: Codeunit "OPP On Premises Tools";
            begin
                ImportDirectories(true, 0);
                OPPOnPremisesTools.ImportDirectories(true, 0);
            end;
        }
    }

    requestpage
    {
        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        OPplusSetup: Record "OPP Pmt. Import Setup";
        PmtInterface: Record "OPP Pmt. Import Interface";
        FileMgt: Codeunit "File Management";
        OPPTriggerMgt: Codeunit "OPP Trigger Management";
        Text001: Label '%1: No such Directory.';

    internal procedure ImportDirectories(SetupDir: Boolean; RecNo: Integer)
    var
        PmtImportDir: Record "OPP Pmt. Import Directory";
        LicInfo: Codeunit "OPP License Information";
        Window: Dialog;
        FilesToProcess: Integer;
        New: Integer;
        OldInterfaces: Integer;
        NewInterfaces: Integer;
        NewInterface: Integer;
        BackupFolder: Text[1024];
        ImportFolder: Text[1024];
        ImportFileName: Text[1024];
        MessageFilename: Text[255];
        Filemask: Text[30];
        HelpText: Text[30];
        Text10000: Label 'Directory #1#################';
        Text30000: Label 'Interface #3#################';
        Text40000: Label 'File #2#################';
        ErrorCode: Text[30];
        TextErrorBatch: Label 'Within external processing an error occured. (Errorcode %1).';
        Text10002: Label 'Handled %1 of %2 files.';
        FilesProcessed: Integer;
        CheckFileExists: Boolean;
        ZIPFileMask: Text[30];
    begin
        OPplusSetup.Get;

        // Test Setup MT940 directory
        if SetupDir then begin
            if RecNo = -1 then begin
                OPplusSetup.TestField("CAMT Import Path");
                OPplusSetup.TestField("CAMT Backup Path");
                if OPPTriggerMgt.IsGUIAllowed then begin
                    if not FileMgt.ClientDirectoryExists(OPplusSetup."CAMT Import Path") then
                        Error(Text001, OPplusSetup."CAMT Import Path");
                    if not FileMgt.ClientDirectoryExists(OPplusSetup."CAMT Backup Path") then
                        Error(Text001, OPplusSetup."CAMT Backup Path");
                end else begin
                    if not FileMgt.ServerDirectoryExists(OPplusSetup."CAMT Import Path") then
                        exit;
                    if not FileMgt.ServerDirectoryExists(OPplusSetup."CAMT Backup Path") then
                        exit;
                end;
            end else begin
                OPplusSetup.TestField("MT940 Import Path");
                OPplusSetup.TestField("MT940 Backup Path");
                if OPPTriggerMgt.IsGUIAllowed then begin
                    if not FileMgt.ClientDirectoryExists(OPplusSetup."MT940 Import Path") then
                        Error(Text001, OPplusSetup."MT940 Import Path");
                    if not FileMgt.ClientDirectoryExists(OPplusSetup."MT940 Backup Path") then
                        Error(Text001, OPplusSetup."MT940 Backup Path");
                end else begin
                    if not FileMgt.ServerDirectoryExists(OPplusSetup."MT940 Import Path") then
                        Error(Text001, OPplusSetup."MT940 Import Path");
                    if not FileMgt.ServerDirectoryExists(OPplusSetup."MT940 Backup Path") then
                        Error(Text001, OPplusSetup."MT940 Backup Path");
                end;
            end;
        end;
    end;
    */
}
