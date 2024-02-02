#pragma implicitwith disable
pageextension 50111 HISpageextension50111 extends "Mailing Group Contacts"
{
    // HIS.DAKO  2023-09-26  New FlowFields inserted.
    layout
    {
        addfirst(Control1)
        {
            field("HISMailing Group Code"; Rec."Mailing Group Code")
            {
                Visible = false;
            }
        }
        addafter("Contact Name")
        {
            field("HISSalesperson Name"; Rec."HISSalesperson Name")
            {
            }
            field("HISMailing Group Description"; Rec."Mailing Group Description")
            {
            }
            field("HISE-Mail"; Rec."HISE-Mail")
            {
            }
            field("HISResource blocked"; Rec."HISResource blocked")
            {
            }
            field(HISAddress; Rec.HISAddress)
            {
                Visible = false;
            }
            field("HISAddress 2"; Rec."HISAddress 2")
            {
                Visible = false;
            }
            field("HISPost Code"; Rec."HISPost Code")
            {
            }
            field("HISCountry/Region Code"; Rec."HISCountry/Region Code")
            {
                Visible = false;
            }
            field(HISCity; rec.HISCity)
            {
            }
            field("HISFirst Name"; Rec."HISFirst Name")
            {
                Visible = false;
            }
            field(HISSurname; Rec.HISSurname)
            {
                Visible = false;
            }
            field("HISJob Title"; Rec."HISJob Title")
            {
                Visible = false;
            }
            field("HISPhone No."; Rec."HISPhone No.")
            {
            }
            field("HISMobile Phone No."; Rec."HISMobile Phone No.")
            {
                Visible = false;
            }
            field("HISLanguage Code"; Rec."HISLanguage Code")
            {
                Visible = false;
            }
            field("HISSalesperson Code"; Rec."HISSalesperson Code")
            {
            }
        }
    }
    actions
    {

        addfirst(creation)
        {
            action("HISAdd Contacts")
            {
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

