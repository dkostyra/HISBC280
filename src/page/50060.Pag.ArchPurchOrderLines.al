#pragma implicitwith disable
page 50060 "HISArch. Purch. Order Lines"
{
    ApplicationArea = All;
    Caption = 'HISArch. Purch. Order Lines';
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Purchase Line Archive";
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type") { }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.") { }
                field("Document No."; Rec."Document No.") { }
                field("Line No."; Rec."Line No.") { }
                field(Type; Rec.Type) { }
                field("No."; Rec."No.") { }
                field("Location Code"; Rec."Location Code") { }
                field("Expected Receipt Date"; Rec."Expected Receipt Date") { }
                field(Description; Rec.Description) { }
                field("Description 2"; Rec."Description 2") { }
                field("Unit of Measure"; Rec."Unit of Measure") { }
                field(Quantity; Rec.Quantity) { }
                field("Outstanding Quantity"; Rec."Outstanding Quantity") { }
            }
        }
    }
}

#pragma implicitwith restore
