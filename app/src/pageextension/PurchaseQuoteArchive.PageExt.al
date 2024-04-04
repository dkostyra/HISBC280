pageextension 50116 "HISPurchase Quote Archive" extends "Purchase Quote Archive"
{
    layout
    {
        addafter("Interaction Exist")
        {
            field(HISSystemCreatedBy; GlobalUserManagement.GetUserByID(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created By';
            }
            field(HISSystemCreatedAt; Rec.SystemCreatedAt)
            {
                Caption = 'Created On';
                ApplicationArea = All;
            }
            field(HISSystemModifiedBy; GlobalUserManagement.GetUserByID(Rec.SystemModifiedBy))
            {
                Caption = 'Last Modification By';
                ApplicationArea = All;
            }
            field(HISSystemModifiedAt; Rec.SystemModifiedAt)
            {
                Caption = 'Last Modification On';
                ApplicationArea = All;
            }
        }
    }

    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;

    var
        GlobalUserManagement: Codeunit HISUserManagement;
}

