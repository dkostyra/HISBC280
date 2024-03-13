codeunit 50011 HISAttributeMgt
{
    internal procedure LookupFrom(var Item: Record item)
    begin
        Lookup(Database::Item, Item."No.");
    end;

    internal procedure LookupFrom(var Vendor: Record Vendor)
    begin
        Lookup(Database::Vendor, Vendor."No.");
    end;

    local procedure Lookup(TableNumber: Integer; Number: code[20])
    var
        rAssAttribute: Record "HISAssigned Attribute";
        pAssAttributes: Page "HISAssigned Attributes";
    begin
        rAssAttribute.FilterGroup := 2;
        rAssAttribute.SetRange("Table No.", TableNumber);
        rAssAttribute.FilterGroup := 0;
        rAssAttribute.SetRange(Reference, Number);
        pAssAttributes.SetReference(TableNumber, Number, 0);
        pAssAttributes.SetTableView(rAssAttribute);
        pAssAttributes.RunModal();
    end;
}