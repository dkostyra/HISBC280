Codeunit 50014 "HISNonstockItemMgt"
{
    trigger OnRun()
    begin
        OnAfterImportNSItem();
    end;

    var
        f: Dialog;

    internal procedure DeleteObsoleteNSItems()
    var
        NonstockItem: Record "Nonstock Item";
    begin
        NonstockItem.SetRange(HISObsolete, true);
        NonstockItem.DeleteAll();
    end;

    internal procedure OnAfterImportNSItem()
    var
        //Item: Record Item;
        NonstockItem: Record "Nonstock Item";
        //NonstockItem2: Record "Nonstock Item";
        //ItemNo: Code[20];
        ItemUpdateTxt: Label 'Updating Items: ####################1# ####################2#';
    begin
        if GuiAllowed then
            f.Open(ItemUpdateTxt);
        NonstockItem.SetRange(HISTreated, false);
        if NonstockItem.Findset() then
            repeat
                if GuiAllowed then begin
                    f.Update(1, NonstockItem."Vendor No.");
                    f.Update(2, NonstockItem."Vendor Item No.");
                end;
                /* Kann nicht vorkommen, da Katalogartikel keine Duplikate (Vendor/VendorItemNo) zulassen.
                ItemNo := '';
                NonstockItem2.Reset();
                NonstockItem2.SetCurrentKey("Vendor No.", "Vendor Item No.");
                NonstockItem2.SetRange("Vendor No.", NonstockItem."Vendor No.");
                NonstockItem2.SetRange("Vendor Item No.", NonstockItem."Vendor Item No.");
                NonstockItem2.SetRange(HISObsolete, false);
                NonstockItem2.SetRange(HISTreated, true);
                NonstockItem2.SetRange("HISQty. per Unit of Measure", NonstockItem."HISQty. per Unit of Measure");
                NonstockItem2.SetFilter("Entry No.", '<>%1', NonstockItem."Entry No.");
                if NonstockItem2.FindSet(true) then
                    repeat
                        if NonstockItem2."Item No." <> '' then
                            ItemNo := NonstockItem2."Item No.";
                        NonstockItem2.HISObsolete := true;
                        NonstockItem2."Item No." := '';
                        NonstockItem2.Modify();
                    until NonstockItem2.Next() = 0;
                if Item.Get(ItemNo) then begin
                    NonstockItem."Item No." := ItemNo;
                    NonstockItem.Modify();
                end;
                */
                UpdateItemFromNonstock(NonstockItem);
            until NonstockItem.Next(1) = 0;
        Commit();
        NonstockItem.SetRange("Item No.", '<>%1', '');
        NonstockItem.ModifyAll(HISTreated, true);
        if GuiAllowed then
            f.Close();
    end;

    internal procedure UpdateItemFromNonstock(Nonstock2: Record "Nonstock Item")
    var
        NewItem: Record Item;
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        ItemTemplate: Record "Item Templ.";
        DirectCost: Decimal;
    begin
        if (Nonstock2."Vendor No." = '') or (Nonstock2."Vendor Item No." = '') then
            exit;
        if not NewItem.Get(Nonstock2."Item No.") then begin
            NewItem.SetCurrentKey("Vendor Item No.", "Vendor No.");
            NewItem.SetRange("Vendor No.", Nonstock2."Vendor No.");
            NewItem.SetRange("Vendor Item No.", Nonstock2."Vendor Item No.");
            if NewItem.FindSet() then begin
                Nonstock2."Item No." := NewItem."No.";
                Nonstock2.Modify(false);
            end else
                exit;
        end;

        /*
        // Einheit nicht automtisch anlegen, muss in Einheiten gemappt werden !
        if not UnitOfMeasure.Get(Nonstock2."Unit of Measure") then begin
            UnitOfMeasure.Code := Nonstock2."Unit of Measure";
            UnitOfMeasure.Insert(false);
        end;
        */
        if not ItemUnitOfMeasure.Get(Nonstock2."Item No.", Nonstock2."Unit of Measure") then begin
            ItemUnitOfMeasure."Item No." := Nonstock2."Item No.";
            ItemUnitOfMeasure.Code := Nonstock2."Unit of Measure";
            if Nonstock2."HISQty. per Unit of Measure" = 0 then
                ItemUnitOfMeasure."Qty. per Unit of Measure" := 1
            else
                ItemUnitOfMeasure."Qty. per Unit of Measure" := Nonstock2."HISQty. per Unit of Measure";
            ItemUnitOfMeasure.Insert(false);
        end;

        // START KVS001.stw
        if ItemTemplate.Get(Nonstock2."Item Templ. Code") then begin
            if NewItem."Inventory Posting Group" = '' then
                NewItem."Inventory Posting Group" := ItemTemplate."Inventory Posting Group";
            if NewItem."Gen. Prod. Posting Group" = '' then
                NewItem."Gen. Prod. Posting Group" := ItemTemplate."Gen. Prod. Posting Group";
            if NewItem."Tax Group Code" = '' then
                NewItem."Tax Group Code" := ItemTemplate."Tax Group Code";
            if NewItem."VAT Prod. Posting Group" = '' then
                NewItem."VAT Prod. Posting Group" := ItemTemplate."VAT Prod. Posting Group";
        end;
        // STOP KVS001.stw
        if Nonstock2."Negotiated Cost" <> 0 then
            DirectCost := Nonstock2."Negotiated Cost"
        else
            DirectCost := Nonstock2."Published Cost";
        NewItem.Description := Nonstock2.Description;
        NewItem.Validate(Description, NewItem.Description);
        NewItem."Description 2" := Nonstock2."HISDescription 2";
        NewItem.Validate("Base Unit of Measure", Nonstock2."Unit of Measure");
        NewItem."Unit Price" := Nonstock2."Unit Price";
        NewItem."Unit Cost" := DirectCost;
        NewItem."Last Direct Cost" := DirectCost;
        if NewItem."Costing Method" = NewItem."Costing Method"::Standard then
            NewItem."Standard Cost" := DirectCost;
        NewItem."Vendor No." := Nonstock2."Vendor No.";
        NewItem."Vendor Item No." := Nonstock2."Vendor Item No.";
        if Nonstock2."Net Weight" <> 0 then
            NewItem."Net Weight" := Nonstock2."Net Weight";
        if Nonstock2."Gross Weight" <> 0 then
            NewItem."Gross Weight" := Nonstock2."Gross Weight";
        if Nonstock2."Manufacturer Code" <> '' then
            NewItem."Manufacturer Code" := Nonstock2."Manufacturer Code";
        if Nonstock2."Item Templ. Code" <> '' then
            NewItem."Item Category Code" := Nonstock2."Item Templ. Code";
        // if Nonstock2."Product Group Code" <> '' then
        //     NewItem."Product Group Code" := Nonstock2."Product Group Code";
        NewItem."Created From Nonstock Item" := true;
        if Nonstock2.HISGTIN <> '' then
            NewItem.GTIN := CopyStr(Nonstock2.HISGTIN, 1, 14);

        NewItem.Modify(true);
        Nonstock2.HISTreated := true;
        Nonstock2.Modify(false);

        if CheckLicensePermission(Database::"Item Vendor") then
            NonstockItemVend(Nonstock2);
        if CheckLicensePermission(Database::"Item Reference") then
            NonstockItemCrossRef(Nonstock2);
        UpdatePurchPrice(Nonstock2);
    end;

    local procedure CheckLicensePermission(TableID: Integer): Boolean
    var
        LicensePermission: Record "License Permission";
    begin
        LicensePermission.SetRange("Object Type", LicensePermission."Object Type"::TableData);
        LicensePermission.SetRange("Object Number", TableID);
        LicensePermission.SetFilter("Insert Permission", '<>%1', LicensePermission."Insert Permission"::" ");
        exit(not LicensePermission.IsEmpty);
    end;

    local procedure NonstockItemCrossRef(var NonStock2: Record "Nonstock Item")
    var
        ItemCrossReference: Record "Item Reference";
    begin
        ItemCrossReference.SetRange("Item No.", NonStock2."Item No.");
        ItemCrossReference.SetRange("Unit of Measure", NonStock2."Unit of Measure");
        ItemCrossReference.SetRange("Reference Type", ItemCrossReference."Reference Type"::Vendor);
        ItemCrossReference.SetRange("Reference Type No.", NonStock2."Vendor No.");
        ItemCrossReference.SetRange("Reference No.", NonStock2."Vendor Item No.");
        if not ItemCrossReference.FindFirst() then begin
            ItemCrossReference.Init();
            ItemCrossReference.Validate("Item No.", NonStock2."Item No.");
            ItemCrossReference.Validate("Unit of Measure", NonStock2."Unit of Measure");
            ItemCrossReference.Validate("Reference Type", ItemCrossReference."Reference Type"::Vendor);
            ItemCrossReference.Validate("Reference Type No.", NonStock2."Vendor No.");
            ItemCrossReference.Validate("Reference No.", NonStock2."Vendor Item No.");
            ItemCrossReference.Insert();
        end;
        if NonStock2."Bar Code" <> '' then begin
            ItemCrossReference.Reset();
            ItemCrossReference.SetRange("Item No.", NonStock2."Item No.");
            ItemCrossReference.SetRange("Unit of Measure", NonStock2."Unit of Measure");
            ItemCrossReference.SetRange("Reference Type", ItemCrossReference."Reference Type"::"Bar Code");
            ItemCrossReference.SetRange("Reference No.", NonStock2."Bar Code");
            if not ItemCrossReference.FindFirst() then begin
                ItemCrossReference.Init();
                ItemCrossReference.Validate("Item No.", NonStock2."Item No.");
                ItemCrossReference.Validate("Unit of Measure", NonStock2."Unit of Measure");
                ItemCrossReference.Validate("Reference Type", ItemCrossReference."Reference Type"::"Bar Code");
                ItemCrossReference.Validate("Reference No.", NonStock2."Bar Code");
                ItemCrossReference.Insert();
            end;
        end;
    end;

    local procedure NonstockItemVend(NonStock2: Record "Nonstock Item")
    var
        ItemVend: Record "Item Vendor";
    begin
        ItemVend.SetRange("Item No.", NonStock2."Item No.");
        ItemVend.SetRange("Vendor No.", NonStock2."Vendor No.");
        if ItemVend.FindFirst() then
            exit;

        ItemVend."Item No." := NonStock2."Item No.";
        ItemVend."Vendor No." := NonStock2."Vendor No.";
        ItemVend."Vendor Item No." := NonStock2."Vendor Item No.";
        ItemVend.Insert(true);
    end;

    local procedure UpdatePurchPrice(NonstockItem: Record "Nonstock Item")
    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
    begin
        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then
            UpdatePurchPriceNewLogic(NonstockItem)
        else
#pragma warning disable AL0432 // OldPriceLogic
            UpdatePurchPriceOldLogic(NonstockItem);
#pragma warning restore AL0432
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Catalog Item Management", OnBeforeNonstockAutoItem, '', false, false)]
    local procedure MyProcedure(var NonStock2: Record "Nonstock Item")
    begin
        // ggfs. einschränken auf importiere Artikel oder ....?
        NonStock2.testfield("HISQty. per Unit of Measure");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Catalog Item Management", OnCreateNewItemOnBeforeItemModify, '', false, false)]
    local procedure TransferAdditionalFieldsOnCreateNewItem(var Item: Record Item; NonstockItem: Record "Nonstock Item")
    var
        DircectCost: Decimal;
    begin
        Item."Description 2" := NonstockItem."HISDescription 2";
        Item.GTIN := CopyStr(NonstockItem.HISGTIN, 1, MaxStrLen(Item.GTIN));
        if NonstockItem."Negotiated Cost" <> 0 then
            DircectCost := NonstockItem."Negotiated Cost"
        else
            DircectCost := NonstockItem."Published Cost";

        Item."Unit Cost" := DircectCost;
    end;

    #region OldPriceLogic

    local procedure CreateNewPurchasePrice(NonstockItem: Record "Nonstock Item"; DirectCost: Decimal)
    var
#pragma warning disable AL0432 // OldPriceLogic
        KVSKBAPurchasePrice: Record KVSKBAPurchasePrice;
#pragma warning restore AL0432
    begin
        KVSKBAPurchasePrice.Init();
        KVSKBAPurchasePrice.Validate(Type, Enum::KVSKBAItemPriceType::Item);
        KVSKBAPurchasePrice.Validate(Code, NonstockItem."Item No.");
        KVSKBAPurchasePrice.Validate("Item No.", NonstockItem."Item No.");
        KVSKBAPurchasePrice.Validate("Vendor No.", NonstockItem."Vendor No.");
        KVSKBAPurchasePrice.Validate("Unit of Measure Code", NonstockItem."Unit of Measure");
        KVSKBAPurchasePrice.Validate("Price Unit", NonstockItem."HISQty. per Unit of Measure");
        KVSKBAPurchasePrice.Validate("Direct Unit Cost", DirectCost);
        KVSKBAPurchasePrice.Validate("Starting Date", WorkDate());
        KVSKBAPurchasePrice.Insert(true);
    end;

    [Obsolete('Old Price logic', '24.4')]
    local procedure UpdatePurchPriceOldLogic(NonstockItem: Record "Nonstock Item")
    var
        Item: Record Item;
#pragma warning disable AL0432 // OldPriceLogic
        KVSKBAPurchasePrice: Record KVSKBAPurchasePrice;
#pragma warning restore AL0432
        DirectCost: Decimal;
    begin
        if not Item.Get(NonstockItem."Item No.") then
            exit;
        if (NonstockItem."Vendor No." = '') or (NonstockItem."Vendor Item No." = '') then
            exit;
        if NonstockItem."Negotiated Cost" <> 0 then
            DirectCost := NonstockItem."Negotiated Cost"
        else
            DirectCost := NonstockItem."Published Cost";
        if DirectCost = 0 then
            exit;
        KVSKBAPurchasePrice.SetRange(Type, Enum::KVSKBAItemPriceType::Item);
        KVSKBAPurchasePrice.SetRange(Code, NonstockItem."Item No.");
        KVSKBAPurchasePrice.SetRange("Item No.", NonstockItem."Item No.");
        KVSKBAPurchasePrice.SetRange("Vendor No.", NonstockItem."Vendor No.");
        KVSKBAPurchasePrice.SetRange("Variant Code", '');
        KVSKBAPurchasePrice.SetRange("Currency Code", '');
        KVSKBAPurchasePrice.SetRange("Unit of Measure Code", NonstockItem."Unit of Measure");
        KVSKBAPurchasePrice.SetRange("Price Unit", NonstockItem."HISQty. per Unit of Measure");
        KVSKBAPurchasePrice.SetRange(Type, KVSKBAPurchasePrice.Type::Item);
        KVSKBAPurchasePrice.SetRange("Ending Date", 0D);
        if KVSKBAPurchasePrice.FindLast() then begin
            if KVSKBAPurchasePrice."Direct Unit Cost" <> NonstockItem."Unit Price" then
                if (KVSKBAPurchasePrice."Ending Date" = 0D) and
                    ((KVSKBAPurchasePrice."Starting Date" < WorkDate()) or
                     (KVSKBAPurchasePrice."Starting Date" = 0D))
                then begin
                    KVSKBAPurchasePrice.Validate("Direct Unit Cost", NonstockItem."Unit Price");
                    KVSKBAPurchasePrice.Modify();
                end else
                    CreateNewPurchasePrice(NonstockItem, DirectCost);
        end else
            CreateNewPurchasePrice(NonstockItem, DirectCost);
    end;
    #endregion

    #region NewPriceLogic

    internal procedure CheckForDuplicatePrices(PriceListHeader: Record "Price List Header"): Boolean
    var
        DuplicatePriceLine: Record "Duplicate Price Line";
        PriceListManagement: Codeunit "Price List Management";
        DuplicatePricesFoundMsg: Label 'Duplicate Prices have been found in price list %1. You have to activate the draft lines manually.', Comment = '%1 = Code of price list.';
    begin
        if PriceListManagement.FindDuplicatePrices(PriceListHeader, true, DuplicatePriceLine) or
            PriceListManagement.FindDuplicatePrices(PriceListHeader, false, DuplicatePriceLine)
        then begin
            Message(DuplicatePricesFoundMsg, PriceListHeader.Code);
            exit(false);
        end;

        exit(true);
    end;

    local procedure CheckPurchasePriceList(PriceListHeader: Record "Price List Header")
    begin
        PriceListHeader.TestField("Price Type", Enum::"Price Type"::Purchase);
        PriceListHeader.TestField("Price Includes VAT", false);
        PriceListHeader.TestField("Currency Code", '');
        if PriceListHeader."Amount Type" = Enum::"Price Amount Type"::Discount then
            PriceListHeader.FieldError("Amount Type");
    end;

    local procedure ClosePriceList(var PriceListHeader: Record "Price List Header"; Opened: Boolean)
    var
        PriceListManagement: Codeunit "Price List Management";
    begin
        if not CheckForDuplicatePrices(PriceListHeader) then
            exit;

        PriceListManagement.ActivateDraftLines(PriceListHeader, true);

        if Opened then
            PriceListHeader.Validate(Status, Enum::"Price Status"::Active);
        PriceListHeader.Modify(true);
    end;

    local procedure CreateNewPurchasePriceListLine(PriceListCode: Code[20]; pnsitem: Record "Nonstock Item"; DirectCost: Decimal)
    var
        PriceListLine: Record "Price List Line";
    begin
        PriceListLine.Init();
        PriceListLine.Validate("Price List Code", PriceListCode);
        PriceListLine.SetNextLineNo();
        PriceListLine.Validate("Asset Type", Enum::"Price Asset Type"::Item);
        PriceListLine.Validate("Asset No.", pnsitem."Item No.");
        PriceListLine.Validate("Source Type", Enum::"Price Source Type"::Vendor);
        PriceListLine.Validate("Source No.", pnsitem."Vendor No.");
        PriceListLine.Validate("Unit of Measure Code", pnsitem."Unit of Measure");
        PriceListLine.Validate("KVSKBAPriceUnit(Purchase)", pnsitem."HISQty. per Unit of Measure");
        PriceListLine.Validate("Direct Unit Cost", DirectCost);
        PriceListLine.Validate("Starting Date", WorkDate());
        PriceListLine.Insert(true);
    end;

    local procedure FindOrCreateNewPurchasePriceListHeader(NonstockItem: Record "Nonstock Item"; var PriceListHeader: Record "Price List Header"): Boolean
    var
        DescriptionLabel: Label 'Nonstock Import %1';
    begin
        PriceListHeader.SetCurrentKey(Status, "Price Type", "Source Group", "Source Type", "Source No.", "Currency Code", "Starting Date", "Ending Date");
        PriceListHeader.SetRange("Source Group", Enum::"Price Source Group"::Vendor);
        PriceListHeader.SetRange("Source Type", Enum::"Price Source Type"::Vendor);
        PriceListHeader.SetRange("Source No.", NonstockItem."Vendor No.");
        PriceListHeader.SetFilter(Status, '<>%1', Enum::"Price Status"::Inactive);
        PriceListHeader.SetFilter("Starting Date", '<=%1|%2', WorkDate(), 0D);
        PriceListHeader.SetFilter("Ending Date", '>=%1|%2', WorkDate(), 0D);
        if not PriceListHeader.FindLast() then begin
            PriceListHeader.Init();
            PriceListHeader.Validate("Source Group", Enum::"Price Source Group"::Vendor);
            PriceListHeader.Validate("Source Type", Enum::"Price Source Type"::Vendor);
            PriceListHeader.Validate("Source No.", NonstockItem."Vendor No.");
            PriceListHeader.Validate(Status, Enum::"Price Status"::Draft);
            PriceListHeader.Validate("Starting Date", WorkDate());
            PriceListHeader.Validate("Price Type", Enum::"Price Type"::Purchase);
            PriceListHeader.Validate("Price Includes VAT", false);
            PriceListHeader.Validate("Currency Code", '');
            PriceListHeader.Validate("Amount Type", Enum::"Price Amount Type"::Any);
            PriceListHeader.Description := StrSubstNo(DescriptionLabel, CurrentDateTime);
            PriceListHeader.Insert(true);
            CheckPurchasePriceList(PriceListHeader);
            exit(false);
        end;
        CheckPurchasePriceList(PriceListHeader);
        exit(OpenPriceList(PriceListHeader));
    end;

    local procedure OpenPriceList(var PriceListHeader: Record "Price List Header") Opened: Boolean

    begin
        Opened := not PriceListHeader.IsEditable();
        if not Opened then
            exit;
        // if pricelist is (already?) inactive, the user must interfer
        if PriceListHeader.Status <> PriceListHeader.Status::Active then
            PriceListHeader.FieldError(Status);
        PriceListHeader.Validate(Status, Enum::"Price Status"::Draft);
        PriceListHeader.Modify(true);
    end;

    local procedure UpdatePurchPriceNewLogic(NonstockItem: Record "Nonstock Item")
    var
        Item: Record Item;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        Opened: Boolean;
        DirectCost: Decimal;
    begin
        if not Item.Get(NonstockItem."Item No.") then
            exit;
        if (NonstockItem."Vendor No." = '') or (NonstockItem."Vendor Item No." = '') then
            exit;
        if NonstockItem."Negotiated Cost" <> 0 then
            DirectCost := NonstockItem."Negotiated Cost"
        else
            DirectCost := NonstockItem."Published Cost";
        if DirectCost = 0 then
            exit;

        Opened := FindOrCreateNewPurchasePriceListHeader(NonstockItem, PriceListHeader);

        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Asset Type", "Price Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", NonstockItem."Item No.");
        PriceListLine.SetRange("Source Type", "Price Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", NonstockItem."Vendor No.");
        PriceListLine.SetRange("Variant Code", '');
        PriceListLine.SetRange("Currency Code", '');
        PriceListLine.SetRange("Unit of Measure Code", NonstockItem."Unit of Measure");
        PriceListLine.SetRange("KVSKBAPriceUnit(Purchase)", NonstockItem."HISQty. per Unit of Measure");
        PriceListLine.SetRange("Ending Date", 0D);
        if PriceListLine.FindLast() then begin
            if PriceListLine."Direct Unit Cost" <> DirectCost then
                if (PriceListLine."Ending Date" = 0D) and ((PriceListLine."Starting Date" < WorkDate()) or (PriceListLine."Starting Date" = 0D)) then begin
                    PriceListLine.Validate("Direct Unit Cost", DirectCost);
                    PriceListLine.Modify();
                end else
                    CreateNewPurchasePriceListLine(PriceListHeader.Code, NonstockItem, DirectCost);
        end else
            CreateNewPurchasePriceListLine(PriceListHeader.Code, NonstockItem, DirectCost);

        ClosePriceList(PriceListHeader, Opened);
    end;
    #endregion
}
