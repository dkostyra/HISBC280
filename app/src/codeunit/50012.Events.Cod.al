codeunit 50012 "HIS Events"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopyArchSalesLine, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterCopyArchSalesLine"(ToSalesHeader: Record "Sales Header"; var ToSalesLine: Record "Sales Line"; FromSalesLineArchive: Record "Sales Line Archive"; IncludeHeader: Boolean; RecalculateLines: Boolean)
    var
        FromArchSalesHeader: Record "Sales Header Archive";
    begin
        if IncludeHeader then begin
            // Header
            FromArchSalesHeader.Get(FromSalesLineArchive."Document Type", FromSalesLineArchive."Document No.", FromSalesLineArchive."Doc. No. Occurrence");
            ToSalesHeader."HISCompany Contact No." := FromArchSalesHeader."HISCompany Contact No.";
            ToSalesHeader."HISCompany Location Code" := FromArchSalesHeader."HISCompany Location Code";

            // Lines
            ToSalesLine."HISCustomer Reference" := FromSalesLineArchive."HISCustomer Reference";
        end else begin
            ToSalesHeader."HISCompany Contact No." := '';
            ToSalesLine."HISCustomer Reference" := '';
        end;

        ToSalesHeader."HISFinish Entry" := false;
        ToSalesHeader."HISUnpDocument to archive ECM" := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromSalesDocSalesLine, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterCopySalesLineFromSalesDocSalesLine"(ToSalesHeader: Record "Sales Header"; var ToSalesLine: Record "Sales Line"; var FromSalesLine: Record "Sales Line"; IncludeHeader: Boolean; RecalculateLines: Boolean)
    begin
        if IncludeHeader then
            ToSalesLine."HISCustomer Reference" := FromSalesLine."HISCustomer Reference"
        else
            ToSalesLine."HISCustomer Reference" := '';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopySalesDocWithHeader, '', false, false)]
    local procedure "Copy Document Mgt._OnCopySalesDocWithHeader"(FromDocType: Option; FromDocNo: Code[20]; var ToSalesHeader: Record "Sales Header"; FromDocOccurenceNo: Integer; FromDocVersionNo: Integer; var FromSalesHeader: Record "Sales Header")
    begin
        ToSalesHeader.Validate("HISCompany Contact No.", FromSalesHeader."HISCompany Contact No.");
        ToSalesHeader.Validate("HISCompany Location Code", FromSalesHeader."HISCompany Location Code");
        ToSalesHeader."HISFinish Entry" := false;
        ToSalesHeader."HISUnpDocument to archive ECM" := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopySalesDocWithoutHeader, '', false, false)]
    local procedure "Copy Document Mgt._OnCopySalesDocWithoutHeader"(var ToSalesHeader: Record "Sales Header"; FromDocType: Option; FromDocNo: Code[20]; FromOccurenceNo: Integer; FromVersionNo: Integer; FromSalesInvoiceHeader: Record "Sales Invoice Header"; FromSalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
        ToSalesHeader."HISCompany Contact No." := '';
        ToSalesHeader."HISCompany Location Code" := '';
        ToSalesHeader."HISFinish Entry" := false;
        ToSalesHeader."HISUnpDocument to archive ECM" := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAAdvancePaymentPlanMgt, KVSPSAOnAfterDialogCloseInCreateInvoiceFromJobPaymentPlanningEntry, '', false, false)]
    local procedure KVSPSAAdvancePaymentPlanMgt_KVSPSAOnAfterDialogCloseInCreateInvoiceFromJobPaymentPlanningEntry(var JobPaymentPlanningEntry: Record KVSPSAJobPaymentPlanningEntry; var SalesHeader: Record "Sales Header")
    var
        SalesHead: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        if JobPaymentPlanningEntry.FindSet() then
            repeat
                SalesLine.SetRange(KVSPSAEntryNoJobPaymPlanEntry, JobPaymentPlanningEntry."Entry No.");
                if SalesLine.FindSet() then
                    repeat
                        SalesLine."HISCustomer Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";
                        SalesLine.Modify(false);
                    until SalesLine.Next() = 0;

                SalesHead := SalesLine.GetSalesHeader();
                if SalesHead."Your Reference" = '' then begin
                    SalesHead."Your Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";
                    SalesHead.Modify();
                end;
            until JobPaymentPlanningEntry.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSATime Sheet Management", KVSPSAOnAfterOnCopyPrevTimeSheetLinesOnBeforeCopyLineTimeSheetManagement, '', false, false)]
    local procedure "KVSPSATime Sheet Management_KVSPSAOnAfterOnCopyPrevTimeSheetLinesOnBeforeCopyLineTimeSheetManagement"(var TimeSheetLine: Record "Time Sheet Line"; Job: Record Job; var IsHandled: Boolean)
    var
        TempNewTimesheetLine: Record "Time Sheet Line" temporary;
    begin
        // Nur erste Spalten des vorherigen Nachweises kopieren
        TempNewTimesheetLine.Init();
        TempNewTimesheetLine."Time Sheet No." := TimeSheetLine."Time Sheet No.";
        TempNewTimesheetLine."Line No." := TimeSheetLine."Line No.";
        TempNewTimesheetLine.Insert();
        TempNewTimesheetLine.Validate("Time Sheet Starting Date", TimeSheetLine."Time Sheet Starting Date");
        TempNewTimesheetLine.Validate(Type, TimeSheetLine.Type);
        TempNewTimesheetLine.Validate("Job No.", TimeSheetLine."Job No.");
        TempNewTimesheetLine.Validate("Job Task No.", TimeSheetLine."Job Task No.");
        TempNewTimesheetLine.Validate("Work Type Code", TimeSheetLine."Work Type Code");
        TempNewTimesheetLine.Description := TimeSheetLine.Description;
        TempNewTimesheetLine.Validate("KVSPSAPhase Code", TimeSheetLine."KVSPSAPhase Code");
        TempNewTimesheetLine.Validate("KVSPSAWork Package Code", TimeSheetLine."KVSPSAWork Package Code");
        TempNewTimesheetLine."KVSPSAJob Description" := TimeSheetLine."KVSPSAJob Description";

        TimeSheetLine := TempNewTimesheetLine;
        TimeSheetLine.Modify();
    end;

    [Obsolete('Delete after correct setup of continia settings', '25.5')]
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CSC Localization Management", OnAfterGetLocalization, '', false, false)]
    local procedure SetLocalizationIfEmptyAfterGetLocalization(var Localization: Code[50])
    begin
        if Localization = '' then
            Localization := 'DE';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAAdvancePaymentPlanMgt, KVSPSAOnBeforeModifySalesLine, '', false, false)]

    local procedure HISAdvPaymentPlanFieldsToSalesLine(JobPaymentPlanningEntry: Record KVSPSAJobPaymentPlanningEntry; var SalesLine: Record "Sales Line")
    begin
        SalesLine."HISCustomer Reference" := JobPaymentPlanningEntry."HISCustomer Reference No.";
        SalesLine.Description := JobPaymentPlanningEntry.Description;
        SalesLine."Description 2" := CopyStr(JobPaymentPlanningEntry."HISDescription 2", 1, MaxStrLen(SalesLine."Description 2"));
    end;
}
