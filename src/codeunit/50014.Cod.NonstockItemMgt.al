codeunit 50014 "HIS Nonstock Item Mgt."
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-10  stw     1594         On Merge, Item Category replaced by Item Template.


    trigger OnRun()
    begin
        OnAfterImportNSItem;
    end;

    var
        f: Dialog;

    internal procedure OnAfterImportNSItem()
    var
        NSItem: Record "Nonstock Item";
        NSItem2: Record "Nonstock Item";
        Item: Record Item;
        ItemNo: Code[20];
    begin
        //NSItem.SETCURRENTKEY("Creation DateTime",Treated);
        f.Open('Artikel werden aktualisiert: ####################1# ###################2#');
        NSItem.SetRange(HISTreated, false);
        if NSItem.FindSet(true) then
            repeat
                f.Update(1, NSItem."Vendor No.");
                f.Update(2, NSItem."Vendor Item No.");
                ItemNo := '';
                NSItem2.Reset;
                NSItem2.SetCurrentKey("Vendor No.", "Vendor Item No.");
                NSItem2.SetRange("Vendor No.", NSItem."Vendor No.");
                NSItem2.SetRange("Vendor Item No.", NSItem."Vendor Item No.");
                NSItem2.SetRange(HISObsolete, false);
                NSItem2.SetRange(HISTreated, true);
                NSItem2.SetRange("HISQty. per Unit of Measure", NSItem."HISQty. per Unit of Measure");
                //NSItem2.SETFILTER("Creation DateTime",'<%1',NSItem."Creation DateTime");
                NSItem2.SetFilter("Entry No.", '<>%1', NSItem."Entry No.");
                if NSItem2.FindSet(true) then
                    repeat
                        if NSItem2."Item No." <> '' then
                            ItemNo := NSItem2."Item No.";
                        NSItem2.HISObsolete := true;
                        NSItem2."Item No." := '';
                        NSItem2.Modify;
                    until NSItem2.Next = 0;
                if Item.Get(ItemNo) then begin
                    NSItem."Item No." := ItemNo;
                    NSItem.Modify;
                end;
                UpdateItemFromNonstock(NSItem);
            until NSItem.Next = 0;
        NSItem.ModifyAll(HISTreated, true);
        f.Close;
    end;

    internal procedure UpdateItemFromNonstock(Nonstock2: Record "Nonstock Item")
    var
        NewItem: Record Item;
        UnitOfMeasure: Record "Unit of Measure";
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        ConfigTemplateHeader: Record "Config. Template Header";
        ConfigTemplateLineLoc: Record "Config. Template Line";
        ItemTemplate: Record "Item Templ.";
    begin
        if not NewItem.Get(Nonstock2."Item No.") then
            exit;
        if (Nonstock2."Vendor No." = '') or (Nonstock2."Vendor Item No." = '') then
            exit;

        if not UnitOfMeasure.Get(Nonstock2."Unit of Measure") then begin
            UnitOfMeasure.Code := Nonstock2."Unit of Measure";
            UnitOfMeasure.Insert;
        end;
        if not ItemUnitOfMeasure.Get(Nonstock2."Item No.", Nonstock2."Unit of Measure") then begin
            ItemUnitOfMeasure."Item No." := Nonstock2."Item No.";
            ItemUnitOfMeasure.Code := Nonstock2."Unit of Measure";
            ItemUnitOfMeasure."Qty. per Unit of Measure" := 1;
            ItemUnitOfMeasure.Insert;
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
        NewItem.Description := Nonstock2.Description;
        NewItem.Validate(Description, NewItem.Description);
        NewItem.Validate("Base Unit of Measure", Nonstock2."Unit of Measure");
        NewItem."Unit Price" := Nonstock2."Unit Price";
        NewItem."Unit Cost" := Nonstock2."Negotiated Cost";
        NewItem."Last Direct Cost" := Nonstock2."Negotiated Cost";
        if NewItem."Costing Method" = NewItem."Costing Method"::Standard then
            NewItem."Standard Cost" := Nonstock2."Negotiated Cost";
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

        if CheckLicensePermission(DATABASE::"Item Vendor") then
            NonstockItemVend(Nonstock2);
        if CheckLicensePermission(DATABASE::"Item Reference") then
            NonstockItemCrossRef(Nonstock2);
        UpdatePurchPrice(Nonstock2);
    end;

    local procedure UpdatePurchPrice(pNSItem: Record "Nonstock Item")
    var
        Item: Record Item;
        PurchPrice: Record "Purchase Price";
        PriceMgt: Codeunit "Purch. Price Calc. Mgt.";
        DirectCost: Decimal;
    begin
        // ToDo : Update Purchase Prices from Nonstock Items
        // if not Item.Get(pNSItem."Item No.") then
        //     exit;
        // if (pNSItem."Vendor No." = '') or (pNSItem."Vendor Item No." = '') then
        //     exit;
        // if pNSItem."Negotiated Cost" <> 0 then
        //     DirectCost := pNSItem."Negotiated Cost"
        // else
        //     DirectCost := pNSItem."Published Cost";
        // if DirectCost = 0 then
        //     exit;
        // PurchPrice.SetRange(Type, PurchPrice.Type::Item);
        // PurchPrice.SetRange(Code, pNSItem."Item No.");
        // PurchPrice.SetRange("Item No.", pNSItem."Item No.");
        // PurchPrice.SetRange("Vendor No.", pNSItem."Vendor No.");
        // PurchPrice.SetRange("Variant Code", '');
        // PurchPrice.SetRange("Currency Code", '');
        // PurchPrice.SetRange("Unit of Measure Code", pNSItem."Unit of Measure");
        // PurchPrice.SetRange("Price Unit", pNSItem."Qty. per Unit of Measure");
        // PurchPrice.SetRange(Type, PurchPrice.Type::Item);
        // PurchPrice.SetRange("Ending Date", 0D);
        // if PurchPrice.FindLast then begin
        //     if PurchPrice."Direct Unit Cost" <> pNSItem."Unit Price" then begin
        //         if (PurchPrice."Ending Date" = 0D) and ((PurchPrice."Starting Date" < WorkDate) or (PurchPrice."Starting Date" = 0D)) then begin
        //             PurchPrice.Validate("Direct Unit Cost", pNSItem."Unit Price");
        //             PurchPrice.Modify;
        //         end else begin
        //             PurchPrice.Reset;
        //             PurchPrice.Init;
        //             PurchPrice.Validate(Type, PurchPrice.Type::Item);
        //             PurchPrice.Validate(Code, pNSItem."Item No.");
        //             PurchPrice.Validate("Item No.", pNSItem."Item No.");
        //             PurchPrice.Validate("Vendor No.", pNSItem."Vendor No.");
        //             PurchPrice.Validate("Unit of Measure Code", pNSItem."Unit of Measure");
        //             PurchPrice.Validate("Price Unit", pNSItem."Qty. per Unit of Measure");
        //             PurchPrice.Validate("Direct Unit Cost", DirectCost);
        //             PurchPrice.Validate("Starting Date", WorkDate);
        //             PurchPrice.Insert(true);
        //         end;
        //     end;
        // end else begin
        //     PurchPrice.Reset;
        //     PurchPrice.Init;
        //     PurchPrice.Validate(Type, PurchPrice.Type::Item);
        //     PurchPrice.Validate(Code, pNSItem."Item No.");
        //     PurchPrice.Validate("Item No.", pNSItem."Item No.");
        //     PurchPrice.Validate("Vendor No.", pNSItem."Vendor No.");
        //     PurchPrice.Validate("Unit of Measure Code", pNSItem."Unit of Measure");
        //     PurchPrice.Validate("Price Unit", pNSItem."Qty. per Unit of Measure");
        //     PurchPrice.Validate("Direct Unit Cost (Price Unit)", DirectCost);

        //     PurchPrice.Validate("Starting Date", WorkDate);
        //     PurchPrice.Insert(true);
        // end;
    end;

    internal procedure DeleteObsoleteNSItems()
    var
        NSItem: Record "Nonstock Item";
    begin
        NSItem.SetRange(HISObsolete, true);
        NSItem.DeleteAll;
    end;

    local procedure NonstockItemVend(NonStock2: Record "Nonstock Item")
    var
        ItemVend: Record "Item Vendor";
    begin
        ItemVend.SetRange("Item No.", NonStock2."Item No.");
        ItemVend.SetRange("Vendor No.", NonStock2."Vendor No.");
        if ItemVend.FindFirst then
            exit;

        ItemVend."Item No." := NonStock2."Item No.";
        ItemVend."Vendor No." := NonStock2."Vendor No.";
        ItemVend."Vendor Item No." := NonStock2."Vendor Item No.";
        ItemVend.Insert(true);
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
        if not ItemCrossReference.FindFirst then begin
            ItemCrossReference.Init;
            ItemCrossReference.Validate("Item No.", NonStock2."Item No.");
            ItemCrossReference.Validate("Unit of Measure", NonStock2."Unit of Measure");
            ItemCrossReference.Validate("Reference Type", ItemCrossReference."Reference Type"::Vendor);
            ItemCrossReference.Validate("Reference Type No.", NonStock2."Vendor No.");
            ItemCrossReference.Validate("Reference No.", NonStock2."Vendor Item No.");
            ItemCrossReference.Insert;
        end;
        if NonStock2."Bar Code" <> '' then begin
            ItemCrossReference.Reset;
            ItemCrossReference.SetRange("Item No.", NonStock2."Item No.");
            ItemCrossReference.SetRange("Unit of Measure", NonStock2."Unit of Measure");
            ItemCrossReference.SetRange("Reference Type", ItemCrossReference."Reference Type"::"Bar Code");
            ItemCrossReference.SetRange("Reference No.", NonStock2."Bar Code");
            if not ItemCrossReference.FindFirst then begin
                ItemCrossReference.Init;
                ItemCrossReference.Validate("Item No.", NonStock2."Item No.");
                ItemCrossReference.Validate("Unit of Measure", NonStock2."Unit of Measure");
                ItemCrossReference.Validate("Reference Type", ItemCrossReference."Reference Type"::"Bar Code");
                ItemCrossReference.Validate("Reference No.", NonStock2."Bar Code");
                ItemCrossReference.Insert;
            end;
        end;
    end;

    local procedure CheckLicensePermission(TableID: Integer): Boolean
    var
        LicensePermission: Record "License Permission";
    begin
        LicensePermission.SetRange("Object Type", LicensePermission."Object Type"::TableData);
        LicensePermission.SetRange("Object Number", TableID);
        LicensePermission.SetFilter("Insert Permission", '<>%1', LicensePermission."Insert Permission"::" ");
        exit(LicensePermission.FindFirst);
    end;
}

