pageextension 50111 HISMailingGroupContacts extends "Mailing Group Contacts"
{
    layout
    {
        addafter("Contact No.")
        {
            field("HISMailing Group Code"; Rec."Mailing Group Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Contact Name")
        {
            field("HISSalesperson Name"; Rec."HISSalesperson Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISMailing Group Description"; Rec."Mailing Group Description")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISE-Mail"; Rec."HISE-Mail")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISResource blocked"; Rec."HISResource blocked")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field(HISAddress; Rec.HISAddress)
            {
                ApplicationArea = All;
                DrillDown = false;
                Visible = false;
            }
            field("HISAddress 2"; Rec."HISAddress 2")
            {
                ApplicationArea = All;
                DrillDown = false;
                Visible = false;
            }
            field("HISPost Code"; Rec."HISPost Code")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISCountry/Region Code"; Rec."HISCountry/Region Code")
            {
                ApplicationArea = All;
                DrillDown = false;
                Visible = false;
            }
            field(HISCity; Rec.HISCity)
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISFirst Name"; Rec."HISFirst Name")
            {
                ApplicationArea = All;
                DrillDown = false;
                Visible = false;
            }
            field(HISSurname; Rec.HISSurname)
            {
                ApplicationArea = All;
                DrillDown = false;
                Visible = false;
            }
            field("HISJob Title"; Rec."HISJob Title")
            {
                ApplicationArea = All;
                DrillDown = false;
                Visible = false;
            }
            field("HISPhone No."; Rec."HISPhone No.")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISMobile Phone No."; Rec."HISMobile Phone No.")
            {
                ApplicationArea = All;
                DrillDown = false;
                Visible = false;
            }
            field("HISLanguage Code"; Rec."HISLanguage Code")
            {
                ApplicationArea = All;
                DrillDown = false;
                Visible = false;
            }
            field("HISSalesperson Code"; Rec."HISSalesperson Code")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
    actions
    {
        addfirst(Processing)
        {
            action(HISAddContacts)
            {
                ApplicationArea = All;
                Caption = 'Add Contacts';
                Ellipsis = true;
                Image = AddAction;
                trigger OnAction()
                var
                    AddContactsToMailingGroup: Report HISAddContactsToMailingGroup;
                begin
#pragma warning disable AA0139        
                    AddContactsToMailingGroup.SetMailingList(Rec.GetFilter("Mailing Group Code"));
#pragma warning restore AA0139                        
                    AddContactsToMailingGroup.RunModal();
                end;
            }
        }
        addfirst(Promoted)
        {
            actionref(HISAddContactsPromoted; HISAddContacts) { }
        }
    }
}
