#pragma implicitwith disable
page 50203 "Incoming HR Cockpit Data Subf."
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     131          Created

    AutoSplitKey = true;
    Caption = 'Incoming HR Cockpit Data Subform';
    DelayedInsert = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Incoming HR Cockpit Data Line";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.") { }
                field("Employee No."; Rec."Employee No.") { }
                field(Abbreviation; Rec.Abbreviation) { }
                field(County; Rec.County) { }
                field(Sex; Rec.Sex) { }
                field("First Name"; Rec."First Name") { }
                field("Last Name"; Rec."Last Name") { }
                field(Address; Rec.Address) { }
                field("Address 2"; Rec."Address 2") { }
                field("Post Code"; Rec."Post Code") { }
                field(City; Rec.City) { }
                field("Country/Region Code"; Rec."Country/Region Code") { }
                field("Birth Date"; Rec."Birth Date") { }
                field("Employment Date"; Rec."Employment Date") { }
                field("Bank Name"; Rec."Bank Name") { }
                field(IBAN; Rec.IBAN) { }
                field("Inactive Date"; Rec."Inactive Date") { }
                field("Cost Center Code"; Rec."Cost Center Code") { }
            }
        }
    }
}

#pragma implicitwith restore
