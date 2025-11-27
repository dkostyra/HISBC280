codeunit 50103 HISExtPurchaseLine
{
    var
        KeepDescrAnswerQst: Label 'Do you want to keep your decision for further Document Lines? You will not be asked again until you restart BC.';

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterAssignItemValues, '', false, false)]
    local procedure FillNo2OnAfterAssignItemValues(var PurchLine: Record "Purchase Line"; Item: Record Item)
    begin
        PurchLine."HISNo. 2" := Item."No. 2";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterAssignHeaderValues, '', false, false)]
    local procedure FillReceiptNotLasterThanAfterAssignHeaderValues(var PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header")
    begin
        PurchLine."HISReceipt not later than" := PurchHeader."HISReceipt not later than";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterUpdateDirectUnitCost, '', false, false)]
    local procedure InitOutstandingAmountOnAfterUpdateDirectUnitCost(var PurchLine: Record "Purchase Line")
    begin
        if PurchLine.GetInitOutstandingAmounts() then begin
            PurchLine.InitOutstandingAmount();
            PurchLine.SetInitOutstandingAmounts(false);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterUpdateUnitCost, '', false, false)]
    local procedure InitOutstandingAmountOnAfterUpdateUnitCost(var PurchLine: Record "Purchase Line")
    begin
        PurchLine.InitOutstandingAmount();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterInitOutstandingAmount, '', false, false)]
    local procedure InitOutStdAmtWithGKAfterInitOutStandingAmount(var PurchLine: Record "Purchase Line")
    begin
        PurchLine.HISInitOutStandingAmountWithOverhead();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterModifyEvent, '', false, false)]
    local procedure KeepDescriptionOnModifyPurchLine(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line")
    var
        DummyCDCDocument: Record "CDC Document";
        PurchaseHeader: Record "Purchase Header";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        CDCPurchDocManagement: Codeunit "CDC Purch. Doc. - Management";
        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;
        DescriptionChoice: Enum HISDescriptionChoice;
        DCConnectionQst: Label 'Line %1 is related to a Document Capture process. Do you want to keep original description of the line?';
    begin
        if not GuiAllowed then
            exit;

        PurchasesPayablesSetup.Get();

        if (Rec.Description <> xRec.Description) Or ((Rec."Description 2" <> xRec."Description 2") and (xRec."Description 2" <> '')) then begin
            PurchaseHeader.Get(Rec."Document Type", Rec."Document No.");
            if CDCPurchDocManagement.GetPurchaseDocument(PurchaseHeader, DummyCDCDocument) then begin
                if not PurchasesPayablesSetup."HISDC No Description Confirm." then
                    DescriptionChoice := SingleInstanceManagement.GetDecision()
                else
                    DescriptionChoice := Enum::HISDescriptionChoice::KeepDescription;

                if DescriptionChoice = Enum::HISDescriptionChoice::No then begin
                    if Confirm(DCConnectionQst, true, Rec."Line No.") then begin  // if it does not work (subscribers are always active on a fresh instance, save godescdecision in a single instance cu) -
                        Rec.Description := xRec.Description;                       // and delete it, on closing the pages (or by a timer?), maybe per document no. (also saved in single instance)
                        Rec."Description 2" := xRec."Description 2";
                        Rec.Modify();
                        DescriptionChoice := Enum::HISDescriptionChoice::KeepDescription;
                        SingleInstanceManagement.SetDecision(DescriptionChoice);
                    end else
                        DescriptionChoice := Enum::HISDescriptionChoice::OverwriteDescription;

                    if not Confirm(KeepDescrAnswerQst, true) then
                        DescriptionChoice := Enum::HISDescriptionChoice::No;

                    SingleInstanceManagement.SetDecision(DescriptionChoice);

                end else
                    if DescriptionChoice = Enum::HISDescriptionChoice::KeepDescription then begin
                        Rec.Description := xRec.Description;
                        Rec."Description 2" := xRec."Description 2";
                        Rec.Modify();
                    end;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnValidateNoOnCopyFromTempPurchLine, '', false, false)]
    local procedure KeepPriceOriginValidateNoOnCopyFromTempPurchLine(var PurchLine: Record "Purchase Line"; TempPurchaseLine: Record "Purchase Line" temporary)
    begin
        PurchLine.KVSKBAPriceOrigin := TempPurchaseLine.KVSKBAPriceOrigin;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeValidatePromisedReceiptDate, '', false, false)]
    local procedure "PurchaseLineOnBeforeValidatePromisedReceiptDate"(var PurchaseLine: Record "Purchase Line"; CallingFieldNo: Integer; IsHandled: Boolean; xPurchaseLine: Record "Purchase Line")
    begin
        if PurchaseLine."Document Type" <> Enum::"Purchase Document Type"::Order then
            exit;

        if (PurchaseLine."Promised Receipt Date" <> xPurchaseLine."Promised Receipt Date") and (xPurchaseLine."Promised Receipt Date" <> 0D) then
            SendPromisedReceiptMail(PurchaseLine);
    end;

    local procedure SendPromisedReceiptMail(var PurchaseLine: Record "Purchase Line")
    var
        ActiveSession: Record "Active Session";
        PurchHeader: Record "Purchase Header";
        UserSetup: Record "User Setup";
        cMail: Codeunit Email;
        MailMessage: Codeunit "Email Message";
        Confirmed: Boolean;
        txtSendMail: Label 'Do you want to send an Info - E-Mail to %1?';
        Databasename: Text;
        MessageText: Text;
        OrderLbl: Label '%1 %2 %3 Order %4 %5 %6 %7 %8 %9 %10';
    begin


        ActiveSession.SetRange("Server Instance ID", ServiceInstanceId());
        ActiveSession.SetRange("Session ID", SessionId());
        ActiveSession.FindFirst();

        if PurchHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.") then
            if UserSetup.Get(PurchaseLine."HISCauser of Demand") then
                if UserSetup."E-Mail" <> '' then begin

                    MessageText := StrSubstNo(OrderLbl, ActiveSession."Server Computer Name", ActiveSession."Database Name", CompanyName, PurchaseLine."Document No.", PurchaseLine.Type, PurchaseLine."No.", PurchaseLine."Vendor Item No.", PurchaseLine.Description, PurchaseLine.FieldCaption("Promised Receipt Date"), PurchaseLine."Promised Receipt Date");

                    Confirmed := true;
                    if GuiAllowed then
                        if not Confirm(txtSendMail, true) then
                            Confirmed := false;
                    if Confirmed then begin
                        Databasename := ActiveSession."Database Name" + ' - ' + ActiveSession."Server Computer Name";
                        MailMessage.Create(UserSetup."E-Mail", StrSubstNo('%1 %2: %3', PurchaseLine.FieldCaption("Promised Receipt Date"), PurchHeader."No.", PurchaseLine."Promised Receipt Date"), MessageText);

                        cMail.Send(MailMessage);
                    end;
                end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeUpdateUOMQtyPerStockQty, '', false, false)]
    local procedure SetInitOutstandingAmountOnBeforeUpdateUOMQtyPerStockQty(var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine.SetInitOutstandingAmounts(true);
    end;
    /*
        [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeTestStatusOpen, '', false, false)]
        local procedure TestFinishEntry(var PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header")
        var
            PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        begin
            if PurchaseLine.IsTemporary then
                exit;
            if PurchaseLine."System-Created Entry" then
                exit;
            if PurchaseLine.Type = Enum::"Purchase Line Type"::" " then
                exit;
            // ToDo Needs review - conflicts with other things on release document
            PurchaseHeader.TestField(Status, Enum::"Purchase Document Status"::Open);
            //PurchasesPayablesSetup.SetLoadFields("HISUse Finish Entry");
            //PurchasesPayablesSetup.Get();
            //if PurchasesPayablesSetup."HISUse Finish Entry" then
            //    PurchaseHeader.TestField(HISFinishEntry, true);
        end;
    */
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateShortcutDimCode, '', false, false)]
    local procedure ValidateJobNoToPurchLineOnAfterValidateShortcutDimCode(var PurchaseLine: Record "Purchase Line"; FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        PurchaseLine.ValidateJobNoToPurchLine(FieldNumber, ShortcutDimCode);
    end;
}
