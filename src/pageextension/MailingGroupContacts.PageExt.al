#pragma implicitwith disable
pageextension 50111 "HISMailing Group Contacts" extends "Mailing Group Contacts"
{
    // HIS.DAKO  2023-09-26  New FlowFields inserted.
    layout
    {
        addfirst(Control1)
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
            }
            field("HISMailing Group Description"; Rec."Mailing Group Description")
            {
                ApplicationArea = All;
            }
            field("HISE-Mail"; Rec."HISE-Mail")
            {
                ApplicationArea = All;
            }
            field("HISResource blocked"; Rec."HISResource blocked")
            {
                ApplicationArea = All;
            }
            field(HISAddress; Rec.HISAddress)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISAddress 2"; Rec."HISAddress 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISPost Code"; Rec."HISPost Code")
            {
                ApplicationArea = All;
            }
            field("HISCountry/Region Code"; Rec."HISCountry/Region Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISCity; Rec.HISCity)
            {
                ApplicationArea = All;
            }
            field("HISFirst Name"; Rec."HISFirst Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISSurname; Rec.HISSurname)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISJob Title"; Rec."HISJob Title")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISPhone No."; Rec."HISPhone No.")
            {
                ApplicationArea = All;
            }
            field("HISMobile Phone No."; Rec."HISMobile Phone No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISLanguage Code"; Rec."HISLanguage Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISSalesperson Code"; Rec."HISSalesperson Code")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addfirst(Creation)
        {
            action("HISAdd Contacts")
            {
                ApplicationArea = All;
                Caption = 'Add Contacts...';
                Image = AddAction;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
            }
        }
    }
}

#pragma implicitwith restore
