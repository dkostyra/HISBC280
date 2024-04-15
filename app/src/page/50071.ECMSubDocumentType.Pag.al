page 50071 "HISECM-Sub Document Type"
{
    ApplicationArea = All;
    Caption = 'ECM-Sub Document Type';
    PageType = List;
    SourceTable = "HISECM-Sub Document Type";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Document Type"; Rec."Document Type") { }
                field("Document Subtype"; Rec."Document Subtype") { }
                field(Description; Rec.Description) { }
            }
        }
    }
}

