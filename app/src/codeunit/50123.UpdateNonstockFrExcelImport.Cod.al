codeunit 50123 HISUpdateNonstockFrExcelImport
{
    TableNo = HISNonstockItemImport;

    trigger OnRun()
    var
        NonstockItem: Record "Nonstock Item";
        ImportSheet: Page "HISNonstock Item Import Sheet";
        CancelLabel: Label 'Import canceled';
        ConfirmLabel: Label 'Do you want to verify imported data?';
        DeleteLabel: Label 'Do you want to delete the imported data?';
    begin
        if Rec.IsEmpty then
            exit;

        ImportSheet.LookupMode := true;
        if Confirm(ConfirmLabel, true) then begin
            //GetItemNoFromExistigItemForImport(Rec);
            Commit();
            if ImportSheet.RunModal() <> Action::LookupOK then begin
                if Confirm(DeleteLabel, false) then
                    Rec.DeleteAll();
                Message(CancelLabel);
                exit;
            end;
        end;

        NonstockItem.ModifyAll(HISTreated, true);
        Commit();

        Rec.LockTable();
        UpdateNonstockItemFromImport(Rec);
        Commit();

        Rec.SetRange(HISTreated, true);
        Rec.DeleteAll();
    end;
    /*
        local procedure GetItemNoFromExistigItemForImport(var NonstockItemImport: Record HISNonstockItemImport)
        var
            Item: Record Item;
        begin
            if NonstockItemImport.FindSet() then
                repeat
                    if (NonstockItemImport."Vendor Item No." = '') or (NonstockItemImport."Vendor No." = '') then
                        exit;
                    Item.SetRange("Vendor Item No.", NonstockItemImport."Vendor Item No.");
                    Item.SetRange("Vendor No.", NonstockItemImport."Vendor No.");
                    if Item.FindFirst() then
                        NonstockItemImport."Item No." := Item."No.";
                    NonstockItemImport."Unit of Measure" := MapUnitOfMeasure(NonstockItemImport."Unit of Measure");
                    NonstockItemImport.Modify();
                until NonstockItemImport.Next() = 0;
        end;
    */
    local procedure CreateNonstockItem(var ImpNonstock: Record HISNonstockItemImport; NonstockItem: Record "Nonstock Item")
    begin
        NonstockItem.Reset();
        NonstockItem.Init();
        NonstockItem.TransferFields(ImpNonstock, true);
        NonstockItem.HISTreated := false;
        NonstockItem."Entry No." := '';
        NonstockItem."Unit of Measure" := MapUnitOfMeasure(ImpNonstock."Unit of Measure");
        NonstockItem.Insert(true);
    end;

    local procedure GetItemNoFromExistigItem(var NonstockItem: Record "Nonstock Item")
    var
        Item: Record Item;
    begin
        if NonstockItem."Item No." <> '' then
            exit;
        if (NonstockItem."Vendor Item No." = '') or (NonstockItem."Vendor No." = '') then
            exit;
        Item.SetCurrentKey("Vendor Item No.", "Vendor No.");
        Item.SetRange("Vendor Item No.", NonstockItem."Vendor Item No.");
        Item.SetRange("Vendor No.", NonstockItem."Vendor No.");
        if Item.FindFirst() then begin
            NonstockItem."Item No." := Item."No.";
            NonstockItem.Modify();
        end;
    end;

    local procedure GetNonstockItem(var NonstockItem: Record "Nonstock Item"; VendorNo: Code[20]; VendorItemNo: Text): Boolean
    begin
        NonstockItem.SetCurrentKey("Vendor Item No.", "Vendor No.");
        NonstockItem.SetRange("Vendor Item No.", VendorItemNo);
        NonstockItem.SetRange("Vendor No.", VendorNo);
        exit(NonstockItem.Findset());
    end;

    local procedure MapUnitOfMeasure(ImpCode: Code[10]): Code[10]
    var
        UnitOfMeasure: Record "Unit of Measure";
        Lbl_NoUoMCode: Label 'No Mapping for Unit of Measure Code %1 found';
    begin
        /*
        case ImpCode of
            'STK', 'ST', 'STÜCK', 'PCE', 'PIECE':
                NewCode := 'STÜCK';
            else
                NewCode := ImpCode;
        end;
        */

        if UnitOfMeasure.get(ImpCode) then
            exit(UnitOfMeasure.code)
        else begin
            UnitOfMeasure.Setfilter("HISInterface UoM", '%1', '@*(' + Uppercase(ImpCode) + ')*');
            if UnitOfMeasure.FindFirst() then
                exit(UnitOfMeasure.Code)
            else
                error(Lbl_NoUoMCode, ImpCode);
        end;
    end;

    local procedure UpdateNonstockItem(ImpNonstock: Record HISNonstockItemImport; var NonstockItem: Record "Nonstock Item"; PriceOnly: Boolean)
    begin
        if ImpNonstock."Negotiated Cost" <> 0 then
            NonstockItem."Negotiated Cost" := ImpNonstock."Negotiated Cost";
        if ImpNonstock."Published Cost" <> 0 then
            NonstockItem."Published Cost" := ImpNonstock."Published Cost";
        if ImpNonstock."Unit Price" <> 0 then
            NonstockItem."Unit Price" := ImpNonstock."Unit Price";
        NonstockItem.HISTreated := false;
        if PriceOnly then begin
            NonstockItem.Modify(false);
            exit;
        end;

        if ImpNonstock."Bar Code" <> '' then
            NonstockItem."Bar Code" := ImpNonstock."Bar Code";
        if ImpNonstock.Description <> '' then
            NonstockItem.Description := ImpNonstock.Description;
        if ImpNonstock."HISDescription 2" <> '' then
            NonstockItem."HISDescription 2" := ImpNonstock."HISDescription 2";
        if ImpNonstock."Gross Weight" <> 0 then
            NonstockItem."Gross Weight" := ImpNonstock."Gross Weight";
        if ImpNonstock."Manufacturer Code" <> '' then
            NonstockItem."Manufacturer Code" := ImpNonstock."Manufacturer Code";
        if ImpNonstock."Net Weight" <> 0 then
            NonstockItem."Net Weight" := ImpNonstock."Net Weight";
        if ImpNonstock."Unit of Measure" <> '' then
            NonstockItem."Unit of Measure" := MapUnitOfMeasure(ImpNonstock."Unit of Measure");
        if ImpNonstock."HISQty. per Unit of Measure" <> 0 then
            NonstockItem."HISQty. per Unit of Measure" := ImpNonstock."HISQty. per Unit of Measure"
        else
            if NonstockItem."HISQty. per Unit of Measure" = 0 then
                NonstockItem."HISQty. per Unit of Measure" := 1;

        NonstockItem."HISPrice Unit of Measure" := ImpNonstock."HISPrice Unit of Measure";
        if ImpNonstock.HISGTIN <> '' then
            NonstockItem.HISGTIN := ImpNonstock.HISGTIN;

        NonstockItem.Modify(false);
    end;

    local procedure UpdateNonstockItemFromImport(var ImpNonstock: Record HISNonstockItemImport)
    var
        NonstockItem: Record "Nonstock Item";
        NonstockItemSetup: Record "Nonstock Item Setup";
        window: Dialog;
        CommitCounter: Integer;
        MyCounter: Integer;
        NoOfRecords: Integer;
        WindowLbl: Label 'Importing #######1 of #######2 records';
    begin
        NonstockItemSetup.Get();
        NoOfRecords := ImpNonstock.Count;
        if GuiAllowed then begin
            window.Open(WindowLbl);
            window.Update(2, NoOfRecords);
        end;
        ImpNonstock.SetCurrentKey(HISTreated);
        ImpNonstock.SetRange(HISTreated, false);
        if ImpNonstock.FindSet() then begin
            repeat
                MyCounter += 1;
                CommitCounter += 1;
                if GuiAllowed then
                    window.Update(1, MyCounter);

                if GetNonstockItem(NonstockItem, ImpNonstock."Vendor No.", ImpNonstock."Vendor Item No.") then
                    UpdateNonstockItem(ImpNonstock, NonstockItem, NonstockItemSetup."HISUpdate Price only")
                else
                    CreateNonstockItem(ImpNonstock, NonstockItem);
                if NonstockItemSetup."HISConnect Item" then
                    GetItemNoFromExistigItem(NonstockItem);
                //ImpNonstock.HISTreated := true;
                //ImpNonstock.Modify();
                if CommitCounter = 1000 then begin
                    Commit();
                    CommitCounter := 0;
                end;
            until ImpNonstock.Next() = 0;
            ImpNonstock.SetRange(HISTreated);
            ImpNonstock.ModifyAll(HISTreated, true);
        end;

        if GuiAllowed then
            window.Close();
        if NonstockItemSetup."HISImport Price List update" then
            if MyCounter <> 0 then
                Codeunit.Run(Codeunit::HISNonstockItemMgt);
    end;
}
