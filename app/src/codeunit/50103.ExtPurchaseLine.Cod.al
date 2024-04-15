codeunit 50103 "HISExt. Purchase Line"
{
    var
        AdditionMgt: Codeunit HISAdditionManagement;
        DCConnectionQst: Label 'Line %1  is related to a Document Capture process. Do you want to keep original Description of the Line?';
        KeepDescrAnswerQst: Label 'Do you want to keep your decision for further Document Lines? You will not be asked again until you restart BC.';
        goDescrDecision: Option " ","Keep Description","Overwrite Description";

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeInsertEvent, '', false, false)]
    local procedure GetFAPostingDimBeforeInsertPurchaseLine(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;

        GetFAPostingDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "No.", false, false)]
    local procedure GetFAPostingDimAfterValidateNoinPurchaseLine(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    begin
        if Rec."No." = '' then
            exit;

        GetFAPostingDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnValidateNoOnCopyFromTempPurchLine, '', false, false)]
    local procedure KeepPriceOriginValidateNoOnCopyFromTempPurchLine(var PurchLine: Record "Purchase Line"; TempPurchaseLine: Record "Purchase Line" temporary)
    begin
        PurchLine.KVSKBAPriceOrigin := TempPurchaseLine.KVSKBAPriceOrigin;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterAssignHeaderValues, '', false, false)]
    local procedure FillReceiptNotLasterThanAfterAssignHeaderValues(var PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header")
    begin
        PurchLine."HISReceipt not later than" := PurchHeader."HISReceipt not later than";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterAssignItemValues, '', false, false)]
    local procedure FillNo2OnAfterAssignItemValues(var PurchLine: Record "Purchase Line"; Item: Record Item)
    begin
        PurchLine."HISNo. 2" := Item."No. 2";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeValidateEvent, "Job No.", false, false)]
    local procedure TestStatusBeforeValidateJobNo(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    begin
        Rec.TestStatusOpen();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "Unit Cost (LCY)", false, false)]
    local procedure InitOutStandingAmountAfterValidateUnitCostLCY(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    begin
        Rec.InitOutstandingAmount();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeUpdateUOMQtyPerStockQty, '', false, false)]
    local procedure SetInitOutstandingAmountOnBeforeUpdateUOMQtyPerStockQty(var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine.SetInitOutstandingAmounts(true);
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
    local procedure InitOutStdAmtWithGKAfterInitOutStandingAmount(var PurchLine: Record "Purchase Line"; xPurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; Currency: Record Currency)
    begin
        if PurchLine.Quantity = 0 then begin
            PurchLine."HISOutstAmt w. OH Lvl 1 (LCY)" := 0;
            PurchLine."HISOutstAmt w. OH Lvl 2 (LCY)" := 0;
        end else begin
            PurchLine."HISOutstAmt w. OH Lvl 1 (LCY)" := Round(PurchLine."Outstanding Quantity" * PurchLine."Unit Cost (LCY)");
            // Base Value:
            PurchLine."HISOutstAmt w. OH Lvl 2 (LCY)" :=
              PurchLine."HISOutstAmt w. OH Lvl 1 (LCY)" * (1 + AdditionMgt.GetAdditionLevel2(PurchLine."Job No.", PurchLine."Gen. Prod. Posting Group", PurchLine.GetDate()) / 100);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateShortcutDimCode, '', false, false)]
    local procedure ValidateJobNoToPurchLineOnAfterValidateShortcutDimCode(var PurchaseLine: Record "Purchase Line"; FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        PurchaseLine.ValidateJobNoToPurchLine(FieldNumber, ShortcutDimCode);
    end;

    // TODO: HIS Indirect Unit Cost not updated does not consider addition anymore. Is this function still necessary? Already removed in all events etc.
    internal procedure UpdateIndirectUnitCost(var PurchaseLineVar: Record "Purchase Line"; WithModifyPar: Boolean)
    var
        GLAccountLoc: Record "G/L Account";
        ItemLoc: Record Item;
        PurchaseHeaderLoc: Record "Purchase Header";
        PurchaseHeaderOldLoc: Record "Purchase Header";
        ResourceLoc: Record Resource;
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        NewIndCostLoc: Decimal;
    begin
        if PurchaseLineVar."No." = '' then
            exit;
        case PurchaseLineVar.Type of
            PurchaseLineVar.Type::"G/L Account":
                begin
                    GLAccountLoc.Get(PurchaseLineVar."No.");
                    NewIndCostLoc := AdditionMgt.GetAdditionLevel1(PurchaseLineVar."Job No.", GLAccountLoc."Gen. Prod. Posting Group", PurchaseLineVar.GetDate(), false);
                end;
            PurchaseLineVar.Type::Item:
                begin
                    ItemLoc.Get(PurchaseLineVar."No.");
                    NewIndCostLoc := ItemLoc."Indirect Cost %" + AdditionMgt.GetAdditionLevel1(PurchaseLineVar."Job No.", ItemLoc."Gen. Prod. Posting Group", PurchaseLineVar.GetDate(), false);
                end;
            PurchaseLineVar.Type::Resource:
                begin
                    ResourceLoc.Get(PurchaseLineVar."No.");
                    NewIndCostLoc := AdditionMgt.GetAdditionLevel1(PurchaseLineVar."Job No.", ResourceLoc."Gen. Prod. Posting Group", PurchaseLineVar.GetDate(), false);
                end;
            else
                exit;
        end;

        if NewIndCostLoc <> PurchaseLineVar."Indirect Cost %" then begin
            PurchaseHeaderLoc.Get(PurchaseLineVar."Document Type", PurchaseLineVar."Document No.");
            PurchaseHeaderOldLoc := PurchaseHeaderLoc;
            if PurchaseHeaderLoc.Status <> PurchaseHeaderLoc.Status::Open then
                ReleasePurchaseDocument.Reopen(PurchaseHeaderLoc);

            PurchaseLineVar.Validate("Indirect Cost %", NewIndCostLoc);
            if WithModifyPar then
                PurchaseLineVar.Modify(true);

            if PurchaseHeaderOldLoc.Status <> PurchaseHeaderOldLoc.Status::Open then
                ReleasePurchaseDocument.Run(PurchaseHeaderLoc);
        end;
    end;

    internal procedure GetFAPostingDim(var PurchaseLineVar: Record "Purchase Line")
    var
        FaPostingDimLoc: Record "HISFA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        if PurchaseLineVar.Type = PurchaseLineVar.Type::"Fixed Asset" then
            FaPostingDimLoc.AssignFAPostingDim(FaPostingDimLoc."FA Posting Type"::"Acquisition Cost",
              false, PurchaseLineVar."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(PurchaseLineVar."Dimension Set ID", PurchaseLineVar."Shortcut Dimension 1 Code", PurchaseLineVar."Shortcut Dimension 2 Code");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterModifyEvent, '', false, false)]
    local procedure KeepDescriptionOnModifyPurchLine(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        DmyDoc: Record "CDC Document";
        PurchHeader: Record "Purchase Header";
        PurchSetup: Record "Purchases & Payables Setup";
        PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
        PurchSI: Codeunit "HISPurchase Order SI";
    begin
        if not GuiAllowed then
            exit;
        PurchSetup.Get();

        if Rec.Description <> xRec.Description then begin
            PurchHeader.Get(Rec."Document Type", Rec."Document No.");
            if PurchDocMgt.GetPurchaseDocument(PurchHeader, DmyDoc) then begin
                if not PurchSetup."HISAlways continue Workflow" then
                    goDescrDecision := PurchSI.GetDecision()
                else
                    goDescrDecision := goDescrDecision::"Keep Description";
                if goDescrDecision = goDescrDecision::" " then begin
                    if Confirm(DCConnectionQst, true, Rec."Line No.") then begin  // if it does not work (subscribers are always active on a fresh instance, save godescdecision in a single instance cu) -
                        Rec.Description := xRec.Description;                       // and delete it, on closing the pages (or by a timer?), maybe per document no. (also saved in single instance)
                        Rec."Description 2" := xRec."Description 2";
                        Rec.Modify();
                        goDescrDecision := goDescrDecision::"Keep Description";
                        PurchSI.SetDecision(goDescrDecision);
                    end else
                        goDescrDecision := goDescrDecision::"Overwrite Description";

                    if not Confirm(KeepDescrAnswerQst, true) then begin
                        goDescrDecision := goDescrDecision::" ";
                        PurchSI.SetDecision(goDescrDecision);
                    end;
                end else
                    if goDescrDecision = goDescrDecision::"Keep Description" then begin
                        Rec.Description := xRec.Description;
                        Rec."Description 2" := xRec."Description 2";
                        Rec.Modify();
                    end;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeTestStatusOpen, '', false, false)]
    local procedure TestFinishEntry(var PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header")
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        if PurchaseLine."System-Created Entry" then
            exit;
        if PurchaseLine.Type = PurchaseLine.Type::" " then
            exit;

        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Open);
        PurchasesPayablesSetup.SetLoadFields("HISUse Finish Entry");
        PurchasesPayablesSetup.Get();
        if PurchasesPayablesSetup."HISUse Finish Entry" then
            PurchaseHeader.TestField(HISFinishEntry, false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterModifyEvent, '', false, false)]
    internal procedure SendPromisedReceiptMail(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; RunTrigger: Boolean)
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
    begin
        if Rec."Promised Receipt Date" = xRec."Promised Receipt Date" then
            exit;
        if Rec."Document Type" <> Rec."Document Type"::Order then
            exit;

        ActiveSession.SetRange("Server Instance ID", ServiceInstanceId());
        ActiveSession.SetRange("Session ID", SessionId());
        ActiveSession.FindFirst();

        if PurchHeader.Get(Rec."Document Type", Rec."Document No.") then
            if UserSetup.Get(Rec."HISCauser of Demand") then
                if UserSetup."E-Mail" <> '' then begin

                    MessageText := ActiveSession."Server Computer Name" + ' ' + ActiveSession."Database Name" + ' ' + CompanyName + ' Bestellung ' +
                                   Rec."Document No." + ' ' +
                                   Format(Rec.Type) + ' ' +
                                   Rec."No." + ' ' + Rec."Vendor Item No." + ' ' + Rec.Description + ' zugesagtes Wareneingangsdatum: ' +
                                   Format(Rec."Promised Receipt Date");

                    Confirmed := true;
                    if GuiAllowed then
                        if not Confirm(txtSendMail, true) then
                            Confirmed := false;
                    if Confirmed then begin
                        Databasename := ActiveSession."Database Name" + ' - ' + ActiveSession."Server Computer Name";
                        MailMessage.Create(UserSetup."E-Mail", StrSubstNo('Zugesagtes Wareneingangsdatum %1: %2', PurchHeader."No.", Rec."Promised Receipt Date"), MessageText);

                        //cMail.CreateMessage(Databasename, 'Noreply@hoermann-gruppe.com', UserSetup."E-Mail", StrSubstNo('Zugesagtes Wareneingangsdatum %1: %2', PurchHeader."No.", Rec."Promised Receipt Date"), MessageText, false);
                        cMail.Send(MailMessage);
                    end;
                end;
    end;
}
