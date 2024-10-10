page 50009 "HISCompany Location Card"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Company Location Card';
    PageType = Card;
    SourceTable = "HISCompany Location";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    Importance = Promoted;
                }
                field(Name; Rec.Name) { }
                field("Name 2"; Rec."Name 2") { }
                field(Address; Rec.Address) { }
                field("Address 2"; Rec."Address 2") { }
                field("Post Code"; Rec."Post Code") { }
                field(City; Rec.City) { }
                field("Country/Region Code"; Rec."Country/Region Code") { }
                field("Letter Short Address"; Rec."Letter Short Address") { }
                field("VAT Registration No."; Rec."VAT Registration No.") { }
#pragma warning disable AW0009
                field("Footer Logo"; Rec."Footer Logo") { }
#pragma warning restore AW0009
            }
            group(Communication)
            {
                Caption = 'Communication';
                field("Phone No."; Rec."Phone No.")
                {
                    Importance = Promoted;
                }
                field("Fax No."; Rec."Fax No.") { }
                field("E-Mail"; Rec."E-Mail") { }
                field("Home Page"; Rec."Home Page") { }
            }
            group(LeftColumn)
            {
                Caption = 'Document Footer Text Left Column';
                field("Footer Text Left 1"; Rec."Footer Text Left 1") { }
                field("Footer Text Left 2"; Rec."Footer Text Left 2") { }
                field("Footer Text Left 3"; Rec."Footer Text Left 3") { }
                field("Footer Text Left 4"; Rec."Footer Text Left 4") { }
                field("Footer Text Left 5"; Rec."Footer Text Left 5") { }
                field("Footer Text Left 6"; Rec."Footer Text Left 6") { }
                field("Footer Text Left 7"; Rec."Footer Text Left 7") { }
                field("Footer Text Left 8"; Rec."Footer Text Left 8") { }
                field("Footer Text Left 9"; Rec."Footer Text Left 9") { }
            }
            group(CenterLeftColumn)
            {
                Caption = 'Document Footer Text Center Left Column';
                field("Footer Text Center-Left 1"; Rec."Footer Text Center-Left 1") { }
                field("Footer Text Center-Left 2"; Rec."Footer Text Center-Left 2") { }
                field("Footer Text Center-Left 3"; Rec."Footer Text Center-Left 3") { }
                field("Footer Text Center-Left 4"; Rec."Footer Text Center-Left 4") { }
                field("Footer Text Center-Left 5"; Rec."Footer Text Center-Left 5") { }
                field("Footer Text Center-Left 6"; Rec."Footer Text Center-Left 6") { }
                field("Footer Text Center-Left 7"; Rec."Footer Text Center-Left 7") { }
            }
            group(CenterRightColumn)
            {
                Caption = 'Document Footer Text Center Right Column';
                field("Footer Text Center-Right 1"; Rec."Footer Text Center-Right 1") { }
                field("Footer Text Center-Right 2"; Rec."Footer Text Center-Right 2") { }
                field("Footer Text Center-Right 3"; Rec."Footer Text Center-Right 3") { }
                field("Footer Text Center-Right 4"; Rec."Footer Text Center-Right 4") { }
                field("Footer Text Center-Right 5"; Rec."Footer Text Center-Right 5") { }
                field("Footer Text Center-Right 6"; Rec."Footer Text Center-Right 6") { }
                field("Footer Text Center-Right 7"; Rec."Footer Text Center-Right 7") { }
            }
            group(RightColumn)
            {
                Caption = 'Document Footer Text Right Column';
                field("Footer Text Right 1"; Rec."Footer Text Right 1") { }
                field("Footer Text Right 2"; Rec."Footer Text Right 2") { }
                field("Footer Text Right 3"; Rec."Footer Text Right 3") { }
                field("Footer Text Right 4"; Rec."Footer Text Right 4") { }
                field("Footer Text Right 5"; Rec."Footer Text Right 5") { }
                field("Footer Text Right 6"; Rec."Footer Text Right 6") { }
                field("Footer Text Right 7"; Rec."Footer Text Right 7") { }
                field("Footer Text Right 8"; Rec."Footer Text Right 8") { }
                field("Footer Text Right 9"; Rec."Footer Text Right 9") { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                Visible = false;
            }
            systempart(Notes; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Doc. Text Translation")
            {
                Caption = 'Document Text Translatiions';
                Image = Translations;

                trigger OnAction()
                var
                    rDocTextTrans: Record "HISLocation Document Text";
                    fDocTextTrans: Page "HISLocation Document Texts";
                begin
                    rDocTextTrans.SetRange("Company Location Code", Rec.Code);
                    fDocTextTrans.SetTableView(rDocTextTrans);
                    fDocTextTrans.RunModal();
                end;
            }
        }
    }
}
