pageextension 50117 "HISPurchase List Archive" extends "Purchase List Archive"
{
    layout
    {
        addafter("Interaction Exist")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter("Location Code")
        {
            field("HISPurchase Order Type"; Rec.KVSKBAPurchaseOrderType)
            {
                ApplicationArea = All;
            }
        }
        addafter("Currency Code")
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
