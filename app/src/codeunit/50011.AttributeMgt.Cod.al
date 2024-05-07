codeunit 50011 HISAttributeMgt
{
    internal procedure GetAttributes(Vendor: Record Vendor) pAttribs: Text
    var
        AssignedAttributeLoc: Record "HISAssigned Attribute";
    begin
        exit(GetAttributes(Database::Vendor, Vendor."No.", 0));
    end;

    internal procedure GetAttributes(Item: Record Item) pAttribs: Text
    var
        AssignedAttributeLoc: Record "HISAssigned Attribute";
    begin
        exit(GetAttributes(Database::Item, Item."No.", 0));
    end;

    internal procedure LookupFrom(var Item: Record Item)
    begin
        Lookup(Database::Item, Item."No.");
    end;

    internal procedure LookupFrom(var Vendor: Record Vendor)
    begin
        Lookup(Database::Vendor, Vendor."No.");
    end;

    local procedure GetAttributes(TableID: Integer; Number: Code[20]; SubReference: Integer): Text
    var
        AssignedAttribute: Record "HISAssigned Attribute";
        AttributesTextBuilder: TextBuilder;
    begin
        AssignedAttribute.SetRange("Table No.", TableID);
        AssignedAttribute.SetRange(Reference, Number);
        AssignedAttribute.SetRange("Sub Reference", SubReference);
        if not AssignedAttribute.FindSet(false) then
            exit;

        repeat
            if AttributesTextBuilder.Length > 0 then
                AttributesTextBuilder.Append(',');
            AttributesTextBuilder.Append(AssignedAttribute.Code)
        until AssignedAttribute.Next() = 0;

        exit(AttributesTextBuilder.ToText());
    end;

    local procedure Lookup(TableNumber: Integer; Number: Code[20])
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