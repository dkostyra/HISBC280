#pragma implicitwith disable
pageextension 50053 "HISPosted Purchase Receipt" extends "Posted Purchase Receipt"
{
    // #1..47
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS140  2020-12-01  DAKO    HIS140       New Action "New Audit"
    // 002 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    actions
    {
        addafter(Approvals)
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Description = 'HIS New';
                Image = Answers;

                trigger OnAction()
                var
                    HisMgt: Codeunit "HIS Management";
                begin
                    // HIS140.DAKO++
                    HisMgt.CreateAudit(1 /*Vendor*/, Rec."Buy-from Vendor No.", 1 /*Postedn Purchase Receipt*/, Rec."No.", '');
                    // HIS140.DAKO--
                end;
            }
        }
    }

    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    SetSecurityFilterOnRespCenter;

    ActivateFields;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3

    // HIS.DAKO++
    SetVendorFilter;
    // HIS.DAKO--
    */
    //end;

    local procedure _HISFct_()
    begin
    end;

    local procedure SetVendorFilter()
    var
        rPurchSetup: Record "Purchases & Payables Setup";
        rUserSetup: Record "User Setup";
    begin
        rUserSetup.Get(UserId);
        if rUserSetup."HISAll Vendors visible" then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            Rec.FilterGroup(0);
        end;
    end;
}

#pragma implicitwith restore
