pageextension 50111 HISpageextension50111 extends "Mailing Group Contacts"
{
    // HIS.DAKO  2023-09-26  New FlowFields inserted.
    layout
    {
        addfirst(Control1)
        {
            field("HISMailing Group Code"; "Mailing Group Code")
            {
                Visible = false;
            }
        }
        addafter("Contact Name")
        {
            field("HISSalesperson Name"; "Salesperson Name")
            {
            }
            field("HISMailing Group Description"; "Mailing Group Description")
            {
            }
            field("HISE-Mail"; "E-Mail")
            {
            }
            field("HISResource blocked"; "Resource blocked")
            {
            }
            field(HISAddress; Address)
            {
                Visible = false;
            }
            field("HISAddress 2"; "Address 2")
            {
                Visible = false;
            }
            field("HISPost Code"; "Post Code")
            {
            }
            field("HISCountry/Region Code"; "Country/Region Code")
            {
                Visible = false;
            }
            field(HISCity; City)
            {
            }
            field("HISFirst Name"; "First Name")
            {
                Visible = false;
            }
            field(HISSurname; Surname)
            {
                Visible = false;
            }
            field("HISJob Title"; "Job Title")
            {
                Visible = false;
            }
            field("HISPhone No."; "Phone No.")
            {
            }
            field("HISMobile Phone No."; "Mobile Phone No.")
            {
                Visible = false;
            }
            field("HISLanguage Code"; "Language Code")
            {
                Visible = false;
            }
            field("HISSalesperson Code"; "Salesperson Code")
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

