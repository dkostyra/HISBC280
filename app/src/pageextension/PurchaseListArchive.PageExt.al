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

