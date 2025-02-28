codeunit 50123 UpdateNonstockFromExcelImport
{
    TableNo = HISNonstockItemImport;

    trigger OnRun()
    begin
        if Rec.IsEmpty then
            exit;
        Rec.LockTable();
        UpdateNonstockItemFromImport(Rec);
        Rec.DeleteAll();
    end;

    local procedure UpdateNonstockItemFromImport(var ImpNonstock: Record HISNonstockItemImport)
    var
        NonstockItem: Record "Nonstock Item";
    begin
        if ImpNonstock.FindSet() then
            repeat
                if GetNonstockItem(NonstockItem, ImpNonstock."Vendor No.", ImpNonstock."Vendor Item No.") then
                    UpdateNonstockItem(ImpNonstock, NonstockItem)
                else
                    CreateNonstockItem(ImpNonstock, NonstockItem);
                GetItemNoFromExistigItem(NonstockItem);
            until ImpNonstock.Next() = 0;
    end;

    local procedure GetItemNoFromExistigItem(var NonstockItem: Record "Nonstock Item")
    var
        Item: Record Item;
    begin
        if (NonstockItem."Vendor Item No." = '') or (NonstockItem."Vendor No." = '') then
            exit;
        Item.SetRange("Vendor Item No.", NonstockItem."Vendor Item No.");
        Item.SetRange("Vendor No.", NonstockItem."Vendor No.");
        if Item.FindFirst() then begin
            NonstockItem."Item No." := Item."No.";
            NonstockItem.Modify();
        end;
    end;

    local procedure CreateNonstockItem(var ImpNonstock: Record HISNonstockItemImport; NonstockItem: Record "Nonstock Item")
    begin
        NonstockItem.Init();
        NonstockItem.TransferFields(ImpNonstock);
        NonstockItem.Insert(true);
    end;

    local procedure UpdateNonstockItem(ImpNonstock: Record HISNonstockItemImport; var NonstockItem: Record "Nonstock Item")
    begin
        if ImpNonstock."Bar Code" <> '' then
            NonstockItem."Bar Code" := ImpNonstock."Bar Code";
        if ImpNonstock.Description <> '' then
            NonstockItem.Description := ImpNonstock.Description;
        if ImpNonstock."Gross Weight" <> 0 then
            NonstockItem."Gross Weight" := ImpNonstock."Gross Weight";
        if ImpNonstock."Manufacturer Code" <> '' then
            NonstockItem."Manufacturer Code" := ImpNonstock."Manufacturer Code";
        if ImpNonstock."Negotiated Cost" <> 0 then
            NonstockItem."Negotiated Cost" := ImpNonstock."Negotiated Cost";
        if ImpNonstock."Net Weight" <> 0 then
            NonstockItem."Net Weight" := ImpNonstock."Net Weight";
        if ImpNonstock."Published Cost" <> 0 then
            NonstockItem."Published Cost" := ImpNonstock."Published Cost";
        if ImpNonstock."Unit of Measure" <> '' then
            NonstockItem."Unit of Measure" := MapUnitOfMeasure(ImpNonstock."Unit of Measure");
        if ImpNonstock."Unit Price" <> 0 then
            NonstockItem."Unit Price" := ImpNonstock."Unit Price";
        NonstockItem.Modify();
    end;

    local procedure MapUnitOfMeasure(ImpCode: Code[10]): Code[10]
    var
        NewCode: Code[10];
    begin
        case ImpCode of
            'STK', 'ST', 'STÜCK', 'PCE', 'PIECE':
                NewCode := 'STÜCK';
            else
                NewCode := ImpCode;
        end;
        exit(NewCode);
    end;

    local procedure GetNonstockItem(var NonstockItem: Record "Nonstock Item"; VendorNo: Code[20]; VendorItemNo: Text): Boolean
    begin
        NonstockItem.SetRange("Vendor Item No.", VendorItemNo);
        NonstockItem.SetRange("Vendor No.", VendorNo);
        if not NonstockItem.FindFirst() then
            exit(false)
        else
            exit(true);
    end;

}
