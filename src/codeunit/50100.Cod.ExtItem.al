codeunit 50100 "HISExt. Item"
{
    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterInsertEvent', '', false, false)]
    local procedure CreateItemBarcodeAfterInsertItem(var Rec: Record Item; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;

        CreateItemBarcode(Rec);
    end;

    internal procedure CreateItemBarcode(Item: Record Item)
    var
        InventorySetup: Record "Inventory Setup";
        rItemIdentifier: Record "Item Identifier";
    begin
        InventorySetup.Get();
        if not InventorySetup."HISAuto-create Item Barcode" then
            exit;
        rItemIdentifier.SetRange(Code, Item."No.");
        rItemIdentifier.SetRange("Item No.", Item."No.");
        if not rItemIdentifier.FindFirst() then begin
            rItemIdentifier.Init();
            rItemIdentifier.Code := Item."No.";
            rItemIdentifier."Item No." := Item."No.";
            rItemIdentifier.Insert();
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Vendor Item No.', false, false)]
    local procedure InsertItemVendorAfterValidateVendorItemNoInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    begin
        UpdateVendorItemNoInItemVendor(Rec, xRec);
    end;

    local procedure UpdateVendorItemNoInItemVendor(Item: Record Item; xRecItem: Record Item)
    var
        //ItemRef: Record "Item Cross Reference";
        ItemRef: Record "Item Reference";
        ItemVendorLoc: Record "Item Vendor";
    begin
        if (Item."Vendor No." <> '') and
           (xRecItem."Vendor Item No." <> Item."Vendor Item No.")
        then begin
            if ItemVendorLoc.Get(Item."Vendor No.", Item."No.") then begin
                ItemVendorLoc."Vendor Item No." := Item."Vendor Item No.";
                ItemVendorLoc.Modify(false);
            end;
            ItemRef.SetRange("Item No.", Item."No.");
            ItemRef.SetRange("Variant Code", '');
            ItemRef.SetRange("Unit of Measure", Item."Purch. Unit of Measure");
            //ItemRef.SetRange("Cross-Reference Type", ItemRef."Cross-Reference Type"::Vendor);
            ItemRef.SetRange("Reference Type", ItemRef."Reference Type"::Vendor);
            ItemRef.SetRange("Reference Type No.", Item."Vendor No.");
            if ItemRef.FindFirst() then
                ItemRef.Rename(Item."No.", '', Item."Purch. Unit of Measure", ItemRef."Reference Type"::Vendor, Item."Vendor No.", Item."Vendor Item No.")
            else begin
                ItemRef.Init();
                ItemRef."Item No." := Item."No.";
                ItemRef."Variant Code" := '';
                ItemRef."Unit of Measure" := Item."Base Unit of Measure";
                ItemRef."Reference Type" := ItemRef."Reference Type"::Vendor;
                ItemRef."Reference Type No." := Item."Vendor No.";
                ItemRef."Reference No." := Item."Vendor Item No.";
                ItemRef.Description := Item.Description;
                ItemRef."Description 2" := Item."Description 2";
                ItemRef.Insert();
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterInsertEvent', '', false, false)]
    internal procedure CreateNo2AfterInsertItem(var Rec: Record Item; RunTrigger: Boolean)
    begin
        // HIS.DAKO++
        if not RunTrigger then
            exit;
        // HIS.DAKO--

        CreateNo2(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterModifyEvent', '', false, false)]
    internal procedure CreateNo2OnModifyItem(var Rec: Record Item; var xRec: Record Item; RunTrigger: Boolean)
    begin
        // HIS.DAKO++
        if not RunTrigger then
            exit;
        // HIS.DAKO--

        CreateNo2(Rec);
    end;

    local procedure CreateNo2(var Item: Record Item)
    var
        MyNo2: Code[20];
    begin
        // HIS.DAKO++
        if Item."Item Category Code" <> '' then begin
            //MyNo2 := FORMAT(Item."Item Category Code"[2] + Item."Item Category Code"[1]);
            MyNo2 := CopyStr(Item."Item Category Code", 2, 1) + CopyStr(Item."Item Category Code", 1, 1);
            if StrLen(MyNo2) = 2 then begin
                Item."No. 2" := CopyStr(MyNo2 + Item."No.", 1, 20);
                Item.Modify();
            end;
        end;
        // HIS.DAKO--
    end;
}
