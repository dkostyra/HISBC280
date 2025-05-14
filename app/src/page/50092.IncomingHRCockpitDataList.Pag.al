page 50092 IncomingHRCockpitDataList
{
    ApplicationArea = All;
    Caption = 'IncomingHRCockpitDataList';
    PageType = List;
    SourceTable = HISSAPIncomingHRCockpitDataLin;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Abbreviation; Rec.Abbreviation) { }
                field(Address; Rec.Address) { }
                field("Address 2"; Rec."Address 2") { }
                field("Bank Name"; Rec."Bank Name") { }
                field("Birth Date"; Rec."Birth Date") { }
                field(City; Rec.City) { }
                field("Cost Center Code"; Rec."Cost Center Code") { }
                field("Country/Region Code"; Rec."Country/Region Code") { }
                field(County; Rec.County) { }
                field("Employee No."; Rec."Employee No.") { }
                field("Employment Date"; Rec."Employment Date") { }
                field("First Name"; Rec."First Name") { }
                field(IBAN; Rec.IBAN) { }
                field("Inactive Date"; Rec."Inactive Date") { }
                field("Inc. G/L Data Header Entry No."; Rec."Inc. G/L Data Header Entry No.") { }
                field("Incoming Accounting Unit"; Rec."Incoming Accounting Unit") { }
                field("Last Name"; Rec."Last Name") { }
                field("Line No."; Rec."Line No.") { }
                field("New Employee"; Rec."New Employee") { }
                field("Post Code"; Rec."Post Code") { }
                field(Sex; Rec.Sex) { }
            }
        }

    }
    actions
    {
        area(Navigation)
        {
            action(Card)
            {
                Caption = 'Card';
                Image = Card;
                RunObject = Page "Incoming HR Cockpit Data Card";
                RunPageLink = "Entry No." = field("Inc. G/L Data Header Entry No.");
                RunPageView = sorting("Entry No.") order(descending);
            }
        }
        area(Promoted)
        {
            actionref(CardPromoted; Card)
            {

            }
        }
    }
}
