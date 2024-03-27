tableextension 50051 HISCDCPurchaseLineRelationship extends "CDC Purchase Line Relationship"
{
    LookupPageId = "HISPurchase Line Relationships";

    fieldgroups
    {
        addlast(DropDown; "Document Type", "Document No.", "Related Document Type", "Related Document No.") { }
    }
}