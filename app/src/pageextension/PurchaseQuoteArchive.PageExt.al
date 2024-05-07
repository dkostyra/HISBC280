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
                ApplicationArea = All;
                Caption = 'Created On';
            }
            field(HISSystemModifiedBy; GlobalUserManagement.GetUserByID(Rec.SystemModifiedBy))
            {
                ApplicationArea = All;
                Caption = 'Last Modification By';
            }
            field(HISSystemModifiedAt; Rec.SystemModifiedAt)
            {
                ApplicationArea = All;
                Caption = 'Last Modification On';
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
