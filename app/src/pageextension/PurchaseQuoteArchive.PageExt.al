pageextension 50116 "HISPurchase Quote Archive" extends "Purchase Quote Archive"
{
    layout
    {
        addafter("Interaction Exist")
        {
            field(HISSystemCreatedBy; UserManagement.GetUserByID(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created By';
            }
            field(HISSystemCreatedAt; Rec.SystemCreatedAt)
            {
                Caption = 'Created On';
                ApplicationArea = All;
            }
            field(HISSystemModifiedBy; UserManagement.GetUserByID(Rec.SystemModifiedBy))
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
    begin
        SetVendorFilter;
    end;

    var
        UserManagement: Codeunit HISUserManagement;

    local procedure SetVendorFilter()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        if UserSetup."HISAll Vendors visible" then
            exit;
        PurchasesPayablesSetup.Get();
        if PurchasesPayablesSetup."HISVendor Filter" <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("Buy-from Vendor No.", PurchasesPayablesSetup."HISVendor Filter");
            Rec.FilterGroup(0);
        end;
    end;
}

