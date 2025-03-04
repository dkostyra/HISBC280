page 50085 "HISNonstock Item Import Sheet"
{
    ApplicationArea = All;
    Caption = 'Nonstock Item Import Sheet';
    PageType = List;
    SourceTable = HISNonstockItemImport;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                }
                field("HISDescription 2"; Rec."HISDescription 2")
                {
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    Editable = false;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("HISQty. per Unit of Measure"; Rec."HISQty. per Unit of Measure")
                {
                }
                field("Negotiated Cost"; Rec."Negotiated Cost")
                {
                    Editable = false;
                }
                field("Published Cost"; Rec."Published Cost")
                {
                    Editable = false;
                }
                field("Bar Code"; Rec."Bar Code")
                {
                    Editable = false;
                }
                field(HISGTIN; Rec.HISGTIN)
                {
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Manufacturer Code"; Rec."Manufacturer Code")
                {
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    Editable = false;
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    Editable = false;
                }
            }
        }
    }
}
