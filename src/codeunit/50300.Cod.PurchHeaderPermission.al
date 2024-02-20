codeunit 50300 "HISPurch. Header Permission"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     80           Created
    //                         105          Check For Dummy Vendor before Post

    Permissions = tabledata "Access Control" = r;

    var
        C_KVS_NoPostingWithDummyVendorErr: Label 'The dummy vendor must not be posted.';
        C_KVS_PurchHeaderCrErr: Label 'You are only allowed to create a purchase %1 as a SUPER-User or as a member of group %2.';

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeInsertEvent', '', false, false)]
    local procedure CheckPermissionBeforeInsertPurchHeaderOrder(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    var
        PurchSetupLoc: Record "Purchases & Payables Setup";
        PermSetLoc: Code[20];
    begin
        PurchSetupLoc.Get();
        case Rec."Document Type" of
            Rec."Document Type"::Quote:

                PermSetLoc := PurchSetupLoc.HISCrPurchQuoPermRoleID;
            Rec."Document Type"::Order:

                PermSetLoc := PurchSetupLoc.HISCrPurchOrdPermRoleID;
            Rec."Document Type"::Invoice:

                PermSetLoc := PurchSetupLoc.HISCrPurchInvPermRoleID;
            Rec."Document Type"::"Credit Memo":

                PermSetLoc := PurchSetupLoc.HISCrPurchCrMePermRoleID;
            Rec."Document Type"::"Blanket Order":

                PermSetLoc := PurchSetupLoc.HISCrPurchBlOrdPermRoleID;
            Rec."Document Type"::"Return Order":

                PermSetLoc := PurchSetupLoc.HISCrPurchRetOPermRoleID;
            else
                Rec.FieldError("Document Type");
        end;
        if not UserHasPermission(PermSetLoc) then
            Error(C_KVS_PurchHeaderCrErr, Rec."Document Type", PurchSetupLoc.HISCrPurchQuoPermRoleID);
    end;

    local procedure UserHasPermission(PermSetPar: Code[20]): Boolean
    begin
        if PermSetPar = '' then
            exit(true);

        if UserIsSuper() then
            exit(true);

        if UserIsInRole(PermSetPar) then
            exit(true);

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
        AccessControlLoc.Reset();
        AccessControlLoc.SetRange("User Security ID", UserSecurityId());
        AccessControlLoc.SetRange("Role ID", PermSetPar);
        AccessControlLoc.SetFilter("Company Name", '%1|%2', '', CompanyName);
        exit(not AccessControlLoc.IsEmpty);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Permission Set", 'OnAfterRenameEvent', '', false, false)]
    local procedure UpdatePurchSetupsOnRenamePermissionSet(var Rec: Record "Permission Set"; var xRec: Record "Permission Set"; RunTrigger: Boolean)
    var
        CompanyLoc: Record Company;
        PurchasesPayablesSetup2Loc: Record "Purchases & Payables Setup";
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
    begin
        // Rename of Permission Sets is not allowed by the system, but who knows :D
        CompanyLoc.FindSet();
        repeat
            Clear(PurchasesPayablesSetupLoc);
            PurchasesPayablesSetupLoc.ChangeCompany(CompanyLoc.Name);
            if PurchasesPayablesSetupLoc.Get() then begin
                PurchasesPayablesSetup2Loc := PurchasesPayablesSetupLoc;
                if PurchasesPayablesSetupLoc.HISCrPurchQuoPermRoleID = xRec."Role ID" then
                    PurchasesPayablesSetupLoc.HISCrPurchQuoPermRoleID := Rec."Role ID";
                if PurchasesPayablesSetupLoc.HISCrPurchOrdPermRoleID = xRec."Role ID" then
                    PurchasesPayablesSetupLoc.HISCrPurchOrdPermRoleID := Rec."Role ID";
                if PurchasesPayablesSetupLoc.HISCrPurchInvPermRoleID = xRec."Role ID" then
                    PurchasesPayablesSetupLoc.HISCrPurchInvPermRoleID := Rec."Role ID";
                if PurchasesPayablesSetupLoc.HISCrPurchCrMePermRoleID = xRec."Role ID" then
                    PurchasesPayablesSetupLoc.HISCrPurchCrMePermRoleID := Rec."Role ID";
                if PurchasesPayablesSetupLoc.HISCrPurchBlOrdPermRoleID = xRec."Role ID" then
                    PurchasesPayablesSetupLoc.HISCrPurchBlOrdPermRoleID := Rec."Role ID";
                if PurchasesPayablesSetupLoc.HISCrPurchRetOPermRoleID = xRec."Role ID" then
                    PurchasesPayablesSetupLoc.HISCrPurchRetOPermRoleID := Rec."Role ID";
                if Format(PurchasesPayablesSetupLoc) <> Format(PurchasesPayablesSetup2Loc) then
                    PurchasesPayablesSetupLoc.Modify(false);
            end;
        until CompanyLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostPurchaseDoc', '', false, false)]
    local procedure CheckForDummyVendorBeforePostPurch(var PurchaseHeader: Record "Purchase Header")
    var
        PurchSetupLoc: Record "Purchases & Payables Setup";
    begin
        PurchSetupLoc.Get();
        if PurchSetupLoc."HISDummy Vendor No." = '' then
            exit;
        PurchSetupLoc.TestField("HISDummy Vendor No.");
        if (PurchaseHeader."Buy-from Vendor No." = PurchSetupLoc."HISDummy Vendor No.") or
           (PurchaseHeader."Pay-to Vendor No." = PurchSetupLoc."HISDummy Vendor No.")
        then
            Error(C_KVS_NoPostingWithDummyVendorErr);
    end;
}
