codeunit 50300 "HISPurch. Header Permission"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     80           Created
    //                         105          Check For Dummy Vendor before Post

    Permissions = TableData "Access Control" = r;

    trigger OnRun()
    begin
    end;

    var
        C_KVS_PurchHeaderCrErr: Label 'You are only allowed to create a purchase %1 as a SUPER-User or as a member of group %2.';
        C_KVS_NoPostingWithDummyVendorErr: Label 'The dummy vendor must not be posted.';

    [EventSubscriber(ObjectType::Table, 38, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CheckPermissionBeforeInsertPurchHeaderOrder(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    var
        PurchSetupLoc: Record "Purchases & Payables Setup";
        PermSetLoc: Code[20];
    begin
        PurchSetupLoc.Get;
        case Rec."Document Type" of
            Rec."Document Type"::Quote:
                begin
                    PermSetLoc := PurchSetupLoc."HISCr. Purch. Quo. Perm. RoleID";
                end;
            Rec."Document Type"::Order:
                begin
                    PermSetLoc := PurchSetupLoc."HISCr. Purch. Ord. Perm. RoleID";
                end;
            Rec."Document Type"::Invoice:
                begin
                    PermSetLoc := PurchSetupLoc."HISCr. Purch. Inv. Perm. RoleID";
                end;
            Rec."Document Type"::"Credit Memo":
                begin
                    PermSetLoc := PurchSetupLoc."HISCr. Purch. CrMe. Perm. RoleID";
                end;
            Rec."Document Type"::"Blanket Order":
                begin
                    PermSetLoc := PurchSetupLoc."HISCr. Purch. BlOrd. Perm. RoleID";
                end;
            Rec."Document Type"::"Return Order":
                begin
                    PermSetLoc := PurchSetupLoc."HISCr. Purch. RetO. Perm. RoleID";
                end;
            else
                Rec.FieldError("Document Type");
        end;
        if not UserHasPermission(PermSetLoc) then begin
            Error(C_KVS_PurchHeaderCrErr, Rec."Document Type", PurchSetupLoc."HISCr. Purch. Quo. Perm. RoleID");
        end;
    end;

    local procedure UserHasPermission(PermSetPar: Code[20]): Boolean
    begin
        if PermSetPar = '' then begin
            exit(true);
        end;

        if UserIsSuper then begin
            exit(true);
        end;

        if UserIsInRole(PermSetPar) then begin
            exit(true);
        end;

        exit(false);
    end;

    local procedure UserIsSuper(): Boolean
    begin
        exit(UserIsInRole('SUPER'));
    end;

    local procedure UserIsInRole(PermSetPar: Code[20]): Boolean
    var
        AccessControlLoc: Record "Access Control";
    begin
        AccessControlLoc.Reset;
        AccessControlLoc.SetRange("User Security ID", UserSecurityId);
        AccessControlLoc.SetRange("Role ID", PermSetPar);
        AccessControlLoc.SetFilter("Company Name", '%1|%2', '', CompanyName);
        exit(not AccessControlLoc.IsEmpty);
    end;

    [EventSubscriber(ObjectType::Table, 2000000004, 'OnAfterRenameEvent', '', false, false)]
    local procedure UpdatePurchSetupsOnRenamePermissionSet(var Rec: Record "Permission Set"; var xRec: Record "Permission Set"; RunTrigger: Boolean)
    var
        CompanyLoc: Record Company;
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
        PurchasesPayablesSetup2Loc: Record "Purchases & Payables Setup";
    begin
        // Rename of Permission Sets is not allowed by the system, but who knows :D
        CompanyLoc.FindSet;
        repeat
            Clear(PurchasesPayablesSetupLoc);
            PurchasesPayablesSetupLoc.ChangeCompany(CompanyLoc.Name);
            if PurchasesPayablesSetupLoc.Get then begin
                PurchasesPayablesSetup2Loc := PurchasesPayablesSetupLoc;
                if PurchasesPayablesSetupLoc."HISCr. Purch. Quo. Perm. RoleID" = xRec."Role ID" then begin
                    PurchasesPayablesSetupLoc."HISCr. Purch. Quo. Perm. RoleID" := Rec."Role ID";
                end;
                if PurchasesPayablesSetupLoc."HISCr. Purch. Ord. Perm. RoleID" = xRec."Role ID" then begin
                    PurchasesPayablesSetupLoc."HISCr. Purch. Ord. Perm. RoleID" := Rec."Role ID";
                end;
                if PurchasesPayablesSetupLoc."HISCr. Purch. Inv. Perm. RoleID" = xRec."Role ID" then begin
                    PurchasesPayablesSetupLoc."HISCr. Purch. Inv. Perm. RoleID" := Rec."Role ID";
                end;
                if PurchasesPayablesSetupLoc."HISCr. Purch. CrMe. Perm. RoleID" = xRec."Role ID" then begin
                    PurchasesPayablesSetupLoc."HISCr. Purch. CrMe. Perm. RoleID" := Rec."Role ID";
                end;
                if PurchasesPayablesSetupLoc."HISCr. Purch. BlOrd. Perm. RoleID" = xRec."Role ID" then begin
                    PurchasesPayablesSetupLoc."HISCr. Purch. BlOrd. Perm. RoleID" := Rec."Role ID";
                end;
                if PurchasesPayablesSetupLoc."HISCr. Purch. RetO. Perm. RoleID" = xRec."Role ID" then begin
                    PurchasesPayablesSetupLoc."HISCr. Purch. RetO. Perm. RoleID" := Rec."Role ID";
                end;
                if Format(PurchasesPayablesSetupLoc) <> Format(PurchasesPayablesSetup2Loc) then begin
                    PurchasesPayablesSetupLoc.Modify(false);
                end;
            end;
        until CompanyLoc.Next = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, 90, 'OnBeforePostPurchaseDoc', '', false, false)]
    local procedure CheckForDummyVendorBeforePostPurch(var PurchaseHeader: Record "Purchase Header")
    var
        PurchSetupLoc: Record "Purchases & Payables Setup";
    begin
        PurchSetupLoc.Get;
        if PurchSetupLoc."HISDummy Vendor No." = '' then begin
            exit;
        end;
        PurchSetupLoc.TestField("HISDummy Vendor No.");
        if (PurchaseHeader."Buy-from Vendor No." = PurchSetupLoc."HISDummy Vendor No.") or
           (PurchaseHeader."Pay-to Vendor No." = PurchSetupLoc."HISDummy Vendor No.")
        then begin
            Error(C_KVS_NoPostingWithDummyVendorErr);
        end;
    end;
}

