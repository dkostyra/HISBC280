codeunit 50100 "HISExt. Item"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS088  2020-06-15  DAKO    100056093    New Function "CreateItemBarcode" - Call in OnInsert
    // 005 HIS236  2021-04-13  DAKO    200048701    Vendor Item No. - OnValidate: Modify Item Vendor Entry


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 27, 'OnAfterInsertEvent', '', false, false)]
    local procedure CreateItemBarcodeAfterInsertItem(var Rec: Record Item; RunTrigger: Boolean)
    var
        rItemIdentifier: Record "Item Identifier";
    begin
        if not RunTrigger then begin
            exit;
        end;

        CreateItemBarcode(Rec);
    end;

    internal procedure CreateItemBarcode(Item: Record Item)
    var
        InventorySetup: Record "Inventory Setup";
        rItemIdentifier: Record "Item Identifier";
    begin
        InventorySetup.Get;
        if not InventorySetup."hisAuto-create Item Barcode" then
            exit;
        rItemIdentifier.SetRange(Code, Item."No.");
        rItemIdentifier.SetRange("Item No.", Item."No.");
        if not rItemIdentifier.FindFirst then begin
            rItemIdentifier.Init;
            rItemIdentifier.Code := Item."No.";
            rItemIdentifier."Item No." := Item."No.";
            rItemIdentifier.Insert;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 27, 'OnAfterValidateEvent', 'Vendor Item No.', false, false)]
    local procedure InsertItemVendorAfterValidateVendorItemNoInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    begin
        UpdateVendorItemNoInItemVendor(Rec, xRec);
    end;

    local procedure UpdateVendorItemNoInItemVendor(Item: Record Item; xRecItem: Record Item)
    var
        ItemVendorLoc: Record "Item Vendor";
        //ItemRef: Record "Item Cross Reference";
        ItemRef: Record "Item Reference";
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
            if ItemRef.FindFirst then
                ItemRef.Rename(Item."No.", '', Item."Purch. Unit of Measure", ItemRef."Reference Type"::Vendor, Item."Vendor No.", Item."Vendor Item No.")
            else begin
                ItemRef.Init;
                ItemRef."Item No." := Item."No.";
                ItemRef."Variant Code" := '';
                ItemRef."Unit of Measure" := Item."Base Unit of Measure";
                ItemRef."Reference Type" := ItemRef."Reference Type"::Vendor;
                ItemRef."Reference Type No." := Item."Vendor No.";
                ItemRef."Reference No." := Item."Vendor Item No.";
                ItemRef.Description := Item.Description;
                ItemRef."Description 2" := Item."Description 2";
                ItemRef.Insert;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 27, 'OnAfterInsertEvent', '', false, false)]
    internal procedure CreateNo2AfterInsertItem(var Rec: Record Item; RunTrigger: Boolean)
    begin
        // HIS.DAKO++
        if not RunTrigger then begin
            exit;
        end;
        // HIS.DAKO--

        CreateNo2(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 27, 'OnAfterModifyEvent', '', false, false)]
    internal procedure CreateNo2OnModifyItem(var Rec: Record Item; var xRec: Record Item; RunTrigger: Boolean)
    begin
        // HIS.DAKO++
        if not RunTrigger then begin
            exit;
        end;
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
                Item.Modify;
            end;
        end;
        // HIS.DAKO--
    end;
}

