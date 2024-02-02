codeunit 50103 "HISExt. Purchase Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-05  stw     112          Job Specific Addition Rates
    //                         182          Indirect REsource Cost %
    //                         272          new function GetFAPostingDim
    //                         1523         keep price origin on recreate purchase line
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS375  2022-01-12  DAKO    HIS375       TestStatusOpen - test Finish Entry, too
    // 002 HIS399  2022-02-23  DAKO    200067400    New Field "Receipt not later than"
    // 003 HIS426  2022-03-30  DAKO    200070067    Prevent Change of Description when DC Document exists.


    trigger OnRun()
    begin
    end;

    var
        AdditionMgt: Codeunit "HISAddition Mgt.";
        goDescrDecision: Option " ","Keep Description","Overwrite Description";
        DCConnectionQst: Label 'Line %1  is related to a Document Capture process. Do you want to keep original Description of the Line?';
        KeepDescrAnswerQst: Label 'Do you want to keep your decision for further Document Lines? You will not be asked again until you restart BC.';

    [EventSubscriber(ObjectType::Table, 39, 'OnBeforeInsertEvent', '', false, false)]
    local procedure GetFAPostingDimBeforeInsertPurchaseLine(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    begin
        if not RunTrigger then begin
            exit;
        end;

        GetFAPostingDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure GetFAPostingDimAfterValidateNoinPurchaseLine(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    begin
        if Rec."No." = '' then begin
            exit;
        end;

        GetFAPostingDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnValidateNoOnCopyFromTempPurchLine', '', false, false)]
    local procedure KeepPriceOriginValidateNoOnCopyFromTempPurchLine(var PurchLine: Record "Purchase Line"; TempPurchaseLine: Record "Purchase Line" temporary)
    begin
        PurchLine.KVSKBAPriceOrigin := TempPurchaseLine.KVSKBAPriceOrigin;
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterAssignHeaderValues', '', false, false)]
    local procedure FillReceiptNotLasterThanAfterAssignHeaderValues(var PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header")
    begin
        // HIS399.DAKO++
        PurchLine."HISReceipt not later than" := PurchHeader."HISReceipt not later than";
        // HIS399.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterAssignGLAccountValues', '', false, false)]
    local procedure FillIndirectCostAfterAssignGLAccountValues(var PurchLine: Record "Purchase Line"; GLAccount: Record "G/L Account")
    begin
        PurchLine."Indirect Cost %" := AdditionMgt.GetAdditionLevel1(PurchLine."Job No.", GLAccount."Gen. Prod. Posting Group", PurchLine.GetDate, false);
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterAssignItemValues', '', false, false)]
    local procedure FillIndirectCostAfterAssignItemValues(var PurchLine: Record "Purchase Line"; Item: Record Item)
    var
        AdditionMgt: Codeunit "HISAddition Mgt.";
    begin
        PurchLine."Indirect Cost %" := Item."Indirect Cost %" + AdditionMgt.GetAdditionLevel1(PurchLine."Job No.", Item."Gen. Prod. Posting Group", PurchLine.GetDate, false);
        PurchLine."HISNo. 2" := Item."No. 2";
    end;

    // ToDo : Addition

    // [EventSubscriber(ObjectType::Codeunit, 5025971, 'OnAfterAssignFieldsForNoT39BeforeUpdatingCost', '', false, false)]
    // local procedure FillindirectCostAfterAssignFieldsForNoT39BeforeUpdatingCost(var PurchaseLineVar: Record "Purchase Line"; Resource: Record Resource)
    // begin
    //     PurchaseLineVar."Indirect Cost %" := AdditionMgt.GetAdditionLevel1(PurchaseLineVar."Job No.", Resource."Gen. Prod. Posting Group", PurchaseLineVar.GetDate, false);
    // end;

    [EventSubscriber(ObjectType::Table, 39, 'OnBeforeValidateEvent', 'Job No.', false, false)]
    local procedure TestStatusBeforeValidateJobNo(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    begin
        // HIS375.DAKO++
        Rec.TestStatusOpen;
        // HIS375.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'Unit Cost (LCY)', false, false)]
    local procedure InitOutStandingAmountAfterValidateUnitCostLCY(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    begin
        Rec.InitOutstandingAmount;
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'Job No.', false, false)]
    local procedure UpdateIndirectUnitCostAfterValidateJobNo(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    begin
        UpdateIndirectUnitCost(Rec, false);
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterInitOutstandingAmount', '', false, false)]
    local procedure InitOutStdAmtWithGKAfterInitOutStandingAmount(var PurchLine: Record "Purchase Line"; xPurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; Currency: Record Currency)
    begin
        if PurchLine.Quantity = 0 then begin
            PurchLine."HISOutstAmt w. OH Lvl 1 (LCY)" := 0;
            PurchLine."HISOutstAmt w. OH Lvl 2 (LCY)" := 0;
        end else begin
            PurchLine."HISOutstAmt w. OH Lvl 1 (LCY)" := Round(PurchLine."Outstanding Quantity" * PurchLine."Unit Cost (LCY)");
            // BAse Value:
            PurchLine."HISOutstAmt w. OH Lvl 2 (LCY)" :=
              PurchLine."HISOutstAmt w. OH Lvl 1 (LCY)" * (1 + AdditionMgt.GetAdditionLevel2(PurchLine."Job No.", PurchLine."Gen. Prod. Posting Group", PurchLine.GetDate) / 100);
        end;
    end;

    internal procedure UpdateIndirectUnitCost(var PurchaseLineVar: Record "Purchase Line"; WithModifyPar: Boolean)
    var
        GLAccountLoc: Record "G/L Account";
        ItemLoc: Record Item;
        ResourceLoc: Record Resource;
        PurchaseHeaderOldLoc: Record "Purchase Header";
        PurchaseHeaderLoc: Record "Purchase Header";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        NewIndCostLoc: Decimal;
    begin
        if PurchaseLineVar."No." = '' then begin
            exit;
        end;
        case PurchaseLineVar.Type of
            PurchaseLineVar.Type::"G/L Account":
                begin
                    GLAccountLoc.Get(PurchaseLineVar."No.");
                    NewIndCostLoc := AdditionMgt.GetAdditionLevel1(PurchaseLineVar."Job No.", GLAccountLoc."Gen. Prod. Posting Group", PurchaseLineVar.GetDate, false);
                end;
            PurchaseLineVar.Type::Item:
                begin
                    ItemLoc.Get(PurchaseLineVar."No.");
                    NewIndCostLoc := ItemLoc."Indirect Cost %" + AdditionMgt.GetAdditionLevel1(PurchaseLineVar."Job No.", ItemLoc."Gen. Prod. Posting Group", PurchaseLineVar.GetDate, false);
                end;
            PurchaseLineVar.Type::Resource:
                begin
                    ResourceLoc.Get(PurchaseLineVar."No.");
                    NewIndCostLoc := AdditionMgt.GetAdditionLevel1(PurchaseLineVar."Job No.", ResourceLoc."Gen. Prod. Posting Group", PurchaseLineVar.GetDate, false);
                end;
            else
                exit;
        end;

        if NewIndCostLoc <> PurchaseLineVar."Indirect Cost %" then begin
            PurchaseHeaderLoc.Get(PurchaseLineVar."Document Type", PurchaseLineVar."Document No.");
            PurchaseHeaderOldLoc := PurchaseHeaderLoc;
            if PurchaseHeaderLoc.Status <> PurchaseHeaderLoc.Status::Open then begin
                ReleasePurchaseDocument.Reopen(PurchaseHeaderLoc);
            end;

            PurchaseLineVar.Validate("Indirect Cost %", NewIndCostLoc);
            if WithModifyPar then begin
                PurchaseLineVar.Modify(true);
            end;

            if PurchaseHeaderOldLoc.Status <> PurchaseHeaderOldLoc.Status::Open then begin
                ReleasePurchaseDocument.Run(PurchaseHeaderLoc);
            end;
        end;
    end;

    internal procedure GetFAPostingDim(var PurchaseLineVar: Record "Purchase Line")
    var
        FaPostingDimLoc: Record "HISFA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        if PurchaseLineVar.Type = PurchaseLineVar.Type::"Fixed Asset" then begin
            FaPostingDimLoc.AssignFAPostingDim(FaPostingDimLoc."FA Posting Type"::"Acquisition Cost",
              false, PurchaseLineVar."Dimension Set ID");
        end;
        DimensionManagement.UpdateGlobalDimFromDimSetID(PurchaseLineVar."Dimension Set ID", PurchaseLineVar."Shortcut Dimension 1 Code", PurchaseLineVar."Shortcut Dimension 2 Code");
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterModifyEvent', '', false, false)]
    local procedure KeepDescriptionOnModifyPurchLine(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        PurchHeader: Record "Purchase Header";
        PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
        DmyDoc: Record "CDC Document";
        PurchSI: Codeunit "HISPurchase Order SI";
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        // HIS426.DAKO++
        if not GuiAllowed then
            exit;
        // HIS.DAKO++
        PurchSetup.Get;

        if Rec.Description <> xRec.Description then begin
            PurchHeader.Get(Rec."Document Type", Rec."Document No.");
            if PurchDocMgt.GetPurchaseDocument(PurchHeader, DmyDoc) then begin
                if not PurchSetup."HISAlways continue Workflow" then
                    goDescrDecision := PurchSI.GetDecision
                // HIS.DAKO++
                else
                    goDescrDecision := goDescrDecision::"Keep Description";
                // HIS.DAKO--
                if goDescrDecision = goDescrDecision::" " then begin
                    if Confirm(DCConnectionQst, true, Rec."Line No.") then begin  // if it does not work (subscribers are always active on a fresh instance, save godescdecision in a single instance cu) -
                        Rec.Description := xRec.Description;                       // and delete it, on closing the pages (or by a timer?), maybe per document no. (also saved in single instance)
                        Rec."Description 2" := xRec."Description 2";
                        Rec.Modify;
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
                        Rec.Modify;
                    end;
            end;
        end;
        // HIS426.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnBeforeTestStatusOpen', '', false, false)]
    local procedure TestFinishEntry(var PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header")
    var
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
    begin
        // HIS375.DAKO++
        if PurchaseLine."System-Created Entry" then
            exit;
        if PurchaseLine.Type = PurchaseLine.Type::" " then
            exit;

        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Open);
        PurchasesPayablesSetupLoc.Get;
        if PurchasesPayablesSetupLoc."HISUse Finish Entry" then
            PurchaseHeader.TestField(HISFinishEntry, false);
        // HIS375.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterModifyEvent', '', false, false)]
    internal procedure SendPromisedReceiptMail(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        cMail: Codeunit "EMail";
        MailMessage: codeunit "Email Message";
        MessageText: Text;
        Databasename: Text;
        ActiveSession: Record "Active Session";
        PurchHeader: Record "Purchase Header";
        UserSetup: Record "User Setup";
        Confirmed: Boolean;
        txtSendMail: Label 'Do you want to send an Info - E-Mail to %1?';
    begin
        if Rec."Promised Receipt Date" = xRec."Promised Receipt Date" then
            exit;
        if Rec."Document Type" <> Rec."Document Type"::Order then
            exit;

        ActiveSession.SetRange("Server Instance ID", ServiceInstanceId);
        ActiveSession.SetRange("Session ID", SessionId);
        ActiveSession.FindFirst;

        if PurchHeader.Get(Rec."Document Type", Rec."Document No.") then begin
            if UserSetup.Get(Rec."HISCauser of Demand") then begin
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
        end;
    end;
}

