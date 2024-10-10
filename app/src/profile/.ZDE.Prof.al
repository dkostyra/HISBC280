profile HISZDE
{
    Caption = 'Hörmann Projekttest';
    Description = 'Hörmann Projekttest';
    RoleCenter = KVSPSAProjectManagerRoleCenter;
    Customizations = HISJobListCust;
}

pagecustomization HISJobListCust customizes "Job List"
{
    layout
    {
        addfirst(Control1)
        {
            field(HISBilltoName2; Rec."Bill-to Name 2")
            {
                ApplicationArea = All;
            }
        }
    }

    views
    {
        addfirst
        {
            view(HIISZDE)
            {
                Caption = 'VW - Projekte', Locked = true;
                Filters = where(Description = filter('*VW*'));
                SharedLayout = false;

                layout
                {
                    Modify("No.")
                    {
                        Visible = false;
                    }
                    moveafter(Description; "KVSPSA Responsibility Center")
                }
            }
        }

    }


    //Variables, procedures and triggers are not allowed on Page Customizations
}