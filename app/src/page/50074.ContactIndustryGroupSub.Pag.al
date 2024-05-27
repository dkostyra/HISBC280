page 50074 "HISContact Industry Group Sub"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Contact Industry Group Sub';
    Editable = true;
    PageType = ListPart;
    SourceTable = "Contact Industry Group";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Industry Group Code"; Rec."Industry Group Code") { }
                field("Industry Group Description"; Rec."Industry Group Description") { }
                field(HISDescription; Rec.HISDescription) { }
                field("Contact Name"; Rec."Contact Name") { }
                field("Contact No."; Rec."Contact No.")
                {
                    Visible = false;
                }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.TestField("Contact No.");
    end;
}
