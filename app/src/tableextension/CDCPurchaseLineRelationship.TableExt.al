tableextension 50051 HISCDCPurchaseLineRelationship extends "CDC Purchase Line Relationship"
{
    LookupPageId = HISPurchaseLineRelationships;

    fieldgroups
    {
        addlast(DropDown; "Document Type", "Document No.", "Related Document Type", "Related Document No.") { }
    }
}