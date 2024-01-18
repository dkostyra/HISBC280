tableextension 50016 HIStableextension50016 extends "Report Selections"
{
    // #1..62
    // 
    // ---------------------------------------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION ECMBridge
    // ---------------------------------------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------------------------------------
    // KHA  Klaus Haslach
    // ---------------------------------------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------------------------------------
    // 001 2019-10-22  KHA               Add Print Archive functionality
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-05  stw     270          Expand Usage with S.Prof.Cr.M
    fields
    {
        modify(Usage)
        {
            OptionCaption = 'S.Quote,S.Order,S.Invoice,S.Cr.Memo,S.Test,P.Quote,P.Order,P.Invoice,P.Cr.Memo,P.Receipt,P.Ret.Shpt.,P.Test,B.Stmt,B.Recon.Test,B.Check,Reminder,Fin.Charge,Rem.Test,F.C.Test,Prod.Order,S.Blanket,P.Blanket,M1,M2,M3,M4,Inv1,Inv2,Inv3,SM.Quote,SM.Order,SM.Invoice,SM.Credit Memo,SM.Contract Quote,SM.Contract,SM.Test,S.Return,P.Return,S.Shipment,S.Ret.Rcpt.,S.Work Order,Invt.Period Test,SM.Shipment,S.Test Prepmt.,P.Test Prepmt.,S.Arch.Quote,S.Arch.Order,P.Arch.Quote,P.Arch.Order,S.Arch.Return,P.Arch.Return,Asm.Order,P.Asm.Order,S.Order Pick Instruction,S.Adv.Inv,S.Adv.Cr.M,S.Adv.Cl.Cr.M,P.Adv.Inv,P.Adv.Cr.M,P.Adv.Cl.Cr.M,,S.Prof.Cr.M,,,,,,S.Contr.Conf.,,,,,,,,,,,,,,,,,P.V.Remit.,C.Statement,V.Remittance,JQ,S.Invoice Draft,Pro Forma S. Invoice,S.Arch.Blanket,P.Arch.Blanket,Phys.Invt.Order Test,Phys.Invt.Order,P.Phys.Invt.Order,Phys.Invt.Rec.,P.Phys.Invt.Rec.';

            //Unsupported feature: Property Modification (OptionString) on "Usage(Field 1)".

        }
    }


    //Unsupported feature: Code Modification on "PrintDocumentsWithCheckGUIYesNoCommon(PROCEDURE 65)".

    //procedure PrintDocumentsWithCheckGUIYesNoCommon();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    OnBeforeSetReportLayout(RecordVariant);

    // Start kfw008.dde
    #4..37
        if not IsHandled then
          REPORT.RunModal(TempReportSelections."Report ID",IsGUI,false,RecVarToPrint);

        OnAfterPrintDocument(TempReportSelections,IsGUI,RecVarToPrint);

        ReportLayoutSelection.SetTempLayoutSelected('');
    #44..47
    // Start kfw006.dde
    PrintRecLinkReports(ReportUsage,RecordVariant);
    // Stop kfw006.dde
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..40
        // START ECM001.kha
        if DocumentDispSingleInstance.GetLastOutputMode > 1 then begin
          ECMOnAfterPrintMailSendReportSelection(TempReportSelections,RecordVariant,0,IsGUI);
        end;
        // STOP ECM001.kha

    #41..50
    */
    //end;


    //Unsupported feature: Code Modification on "SendEmailDirectly(PROCEDURE 50)".

    //procedure SendEmailDirectly();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    AllEmailsWereSuccessful := true;

    ShowNoBodyNoAttachmentError(ReportUsage,FoundBody,FoundAttachment);
    #4..30
            ServerAttachmentFilePath := SaveReportAsPDF("Report ID",RecordVariant,"Custom Report Layout Code");
          end;
          // stop kfw005.tmi
          // Start kfw006.dde
          Clear(AttachmentArrayLoc);
          AddRecLinkReportsToArray(ReportUsage,RecordVariant,AttachmentArrayLoc);
    #37..50

    OnAfterSendEmailDirectly(ReportUsage,RecordVariant,AllEmailsWereSuccessful);
    exit(AllEmailsWereSuccessful);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..33

          // START ECM001.kha
          if DocumentDispSingleInstance.GetLastOutputMode > 1 then begin
            ECMOnAfterPrintMailSendReportSelection(TempAttachReportSelections,RecordVariant,1,false);
          end;
          // STOP ECM001.kha

    #34..53
    */
    //end;


    //Unsupported feature: Code Modification on "SendToDisk(PROCEDURE 17)".

    //procedure SendToDisk();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    OnBeforeSetReportLayout(RecordVariant);

    // Start kfw008.dde
    #4..7
    with TempReportSelections do
      repeat
        ServerAttachmentFilePath := SaveReportAsPDF("Report ID",RecordVariant,"Custom Report Layout Code");
        ClientAttachmentFileName := ElectronicDocumentFormat.GetAttachmentFileName(DocNo,DocName,'pdf');

        FileManagement.DownloadHandler(
    #14..16
          FileManagement.GetToFilterText('',ClientAttachmentFileName),
          ClientAttachmentFileName);
      until Next = 0;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..10
        // START ECM001.kha
        if DocumentDispSingleInstance.GetLastOutputMode > 1 then begin
          ECMOnAfterPrintMailSendReportSelection(TempReportSelections,RecordVariant,2,false);
        end;
        // STOP ECM001.kha
    #11..19
    */
    //end;


    //Unsupported feature: Code Modification on "SendToDiskVendor(PROCEDURE 48)".

    //procedure SendToDiskVendor();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    OnBeforeSetReportLayout(RecordVariant);

    // Start kfw008.dde
    #4..7
    with TempReportSelections do
      repeat
        ServerAttachmentFilePath := SaveReportAsPDF("Report ID",RecordVariant,"Custom Report Layout Code");
        ClientAttachmentFileName := ElectronicDocumentFormat.GetAttachmentFileName(DocNo,DocName,'pdf');

        FileManagement.DownloadHandler(
    #14..16
          FileManagement.GetToFilterText('',ClientAttachmentFileName),
          ClientAttachmentFileName);
      until Next = 0;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..10
        // START ECM001.kha
        if DocumentDispSingleInstance.GetLastOutputMode > 1 then
          ECMOnAfterPrintMailSendReportSelection(TempReportSelections,RecordVariant,3,false);
        // STOP ECM001.kha
    #11..19
    */
    //end;


    //Unsupported feature: Code Modification on "SendToZip(PROCEDURE 18)".

    //procedure SendToZip();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    OnBeforeSetReportLayout(RecordVariant);

    // Start kfw008.dde
    #4..7
    with TempReportSelections do
      repeat
        ServerAttachmentFilePath := SaveReportAsPDF("Report ID",RecordVariant,"Custom Report Layout Code");
        FileManagement.AddFileToZipArchive(
          ServerAttachmentFilePath,
          ElectronicDocumentFormat.GetAttachmentFileName(DocNo,'Invoice','pdf'));
      until Next = 0;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..10
        // START ECM001.kha
        if DocumentDispSingleInstance.GetLastOutputMode > 1 then begin
          ECMOnAfterPrintMailSendReportSelection(TempReportSelections,RecordVariant,4,false);
        end;
        // STOP ECM001.kha
    #11..14
    */
    //end;


    //Unsupported feature: Code Modification on "SendToZipVendor(PROCEDURE 47)".

    //procedure SendToZipVendor();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    OnBeforeSetReportLayout(RecordVariant);

    // Start kfw008.dde
    #4..7
    with TempReportSelections do
      repeat
        ServerAttachmentFilePath := SaveReportAsPDF("Report ID",RecordVariant,"Custom Report Layout Code");
        FileManagement.AddFileToZipArchive(
          ServerAttachmentFilePath,
          ElectronicDocumentFormat.GetAttachmentFileName(DocNo,'Purchase Order','pdf'));
      until Next = 0;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..10
        // START ECM001.kha
        if DocumentDispSingleInstance.GetLastOutputMode > 1 then begin
          ECMOnAfterPrintMailSendReportSelection(TempReportSelections,RecordVariant,4,false);
        end;
        // STOP ECM001.kha
    #11..14
    */
    //end;

    local procedure _ECMF_()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure ECMOnAfterPrintMailSendReportSelection(ReportSelectionPar: Record "Report Selections" temporary; SourceDocPar: Variant; ActionTypePar: Option Print,Mail,SendToDisk,SendToZip; WithGuiPar: Boolean)
    begin
        // START ECM001.stw
        // Event Publisher created
        // STOP ECM001.stw
    end;
}

