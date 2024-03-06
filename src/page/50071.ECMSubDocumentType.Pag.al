#pragma implicitwith disable
page 50071 "HISECM-Sub Document Type"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION AG  KVS
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001         2022-02-17  HHX24   1596       Page created

    Caption = 'ECM-Sub Document Type';
    PageType = List;
    SourceTable = "HISECM-Sub Document Type";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type") { }
                field("Document Subtype"; Rec."Document Subtype") { }
                field(Description; Rec.Description) { }
            }
        }
    }
}

#pragma implicitwith restore
