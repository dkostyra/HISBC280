codeunit 50115 "HISExt. HR Cockpit"
{
    var
        GlobalHRCockpitSetup: Record "KVSPSAHR Cockpit Setup";
        C_KVS_AwfEmployeeNameQst: Label 'AWF employee name';
        C_KVS_ConnectionLossQst: Label 'If you delete this field the corresponding data will not be updated any more. The connection will be deleted with the data update function. Are you sure to do so?';
        C_KVS_EffortTypesDifferingMsg: Label 'In %1 %2 %3 %4 is entered, this differs from %3 %5 from %6 %7.';
        C_KVS_ModuleAwF: Label 'Agiles Workflow';
        C_KVS_ModuleDeactivatedErr: Label 'The usage of the module %2 is not defined in %1.';
        C_KVS_NameChangeQst: Label '%1 is different to the employee name. The employee name will be used as %1. Do you want to go on with your selection?';

    // TODO - New PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSATVHRCockpitMgt, KVSPSATVOnBeforeModifyEmployeeFieldLineTVXInInitTempVisionEmployeeWorkTimes, '', false, false)]
    local procedure ChangeValidationSequencenBeforeModifyEmployeeFieldLineTVXInInitTempVisionEmployeeWorkTimes(var KVSPSAHRCockpit: Record "KVSPSAHR Cockpit"; var EmployeeFieldLineTVX: Record EmployeeFieldLineTVX)
    begin
        EmployeeFieldLineTVX."Superior No. 1 mandatory" := false;
        EmployeeFieldLineTVX."Superior No. 1 optional" := true;

        EmployeeFieldLineTVX.Validate("Superior No. 1", KVSPSAHRCockpit."KVSPSATVSuperiorNo.1");

        EmployeeFieldLineTVX."Superior No. 2 mandatory" := false;
        EmployeeFieldLineTVX."Superior No. 2 optional" := true;
        EmployeeFieldLineTVX.Validate("Superior No. 2", KVSPSAHRCockpit."KVSPSATVSuperiorNo.2");
    end;

    local procedure CheckAWFActivated()
    var
        HumanResourcesSetupLoc: Record "Human Resources Setup";
    begin
        HumanResourcesSetupLoc.Get();
        if not HumanResourcesSetupLoc."HISUse Agiles Workflow" then
            Error(C_KVS_ModuleDeactivatedErr, HumanResourcesSetupLoc.TableCaption, C_KVS_ModuleAwF);
        HumanResourcesSetupLoc.CheckAWFSetup();
    end;

    local procedure CheckEffortTypeCombination(var HRCockpitVar: Record "KVSPSAHR Cockpit")
    var
        ResourceGroupLoc: Record "Resource Group";
    begin
        if HRCockpitVar."Resource Group No." = '' then
            exit;
        ResourceGroupLoc.Get(HRCockpitVar."Resource Group No.");
        if ResourceGroupLoc."HISEffort Type Code" = '' then
            exit;
        if HRCockpitVar."HISEffort Type Code" = '' then
            HRCockpitVar."HISEffort Type Code" := ResourceGroupLoc."HISEffort Type Code"
        else
            if HRCockpitVar."HISEffort Type Code" <> ResourceGroupLoc."HISEffort Type Code" then
                Message(C_KVS_EffortTypesDifferingMsg,
                  ResourceGroupLoc.TableCaption, ResourceGroupLoc."No.",
                  ResourceGroupLoc.FieldCaption("HISEffort Type Code"), ResourceGroupLoc."HISEffort Type Code",
                  HRCockpitVar."HISEffort Type Code", HRCockpitVar.TableCaption, HRCockpitVar."Employee No.");
    end;

    local procedure GetAWfEmployee(var HRCockpitVar: Record "KVSPSAHR Cockpit")
    var
        AWFEmployeeLoc: Record "aWF - Employee";
        HumanResourcesSetupLoc: Record "Human Resources Setup";
    begin
        HumanResourcesSetupLoc.Get();
        if not HumanResourcesSetupLoc."HISUse Agiles Workflow" then
            exit;
        HumanResourcesSetupLoc.CheckAWFSetup();
        if AWFEmployeeLoc.Get(HRCockpitVar."Employee No.") then begin
            HRCockpitVar."HISaWF Employee No." := AWFEmployeeLoc.Code;
            exit;
        end;
        HRCockpitVar."HISaWF Employee No." := HRCockpitVar."Employee No.";
    end;

    local procedure GetCreateHRCockpitSetups();
    var
        SetupMissingErr: Label 'No %1 for USER-ID %2 has been found. No general setting exists, too.';
    begin
        if not GlobalHRCockpitSetup.Get(UserId) then
            if not GlobalHRCockpitSetup.Get('') then
                Error(SetupMissingErr, GlobalHRCockpitSetup.TableCaption, UserId);
    end;

    // TODO - New PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSATC HR Cockpit", KVSPSATCOnAfterUpsertCRKEmployee, '', false, false)]
    local procedure KVSPSATCOnAfterUpsertCRKEmployee(var CRKEmployee: Record "CRK Employee"; var KVSPSAHRCockpit: Record "KVSPSAHR Cockpit")
    begin
        if KVSPSAHRCockpit."Country/Region Code" <> '' then
            CRKEmployee.Validate("Country Code", KVSPSAHRCockpit."Country/Region Code");
    end;

    local procedure TestAWFEmployeeName(var HRCockpitVar: Record "KVSPSAHR Cockpit"): Boolean
    var
        AWFEmployeeLoc: Record "aWF - Employee";
    begin
        AWFEmployeeLoc.Get(HRCockpitVar."HISaWF Employee No.");
        if AWFEmployeeLoc.Name <> HRCockpitVar.GetFullName(MaxStrLen(AWFEmployeeLoc.Name)) then
            exit(Confirm(C_KVS_NameChangeQst, false, C_KVS_AwfEmployeeNameQst));
        exit(true);
    end;

    local procedure UpsertAWFEmployee(var HRCockpitVar: Record "KVSPSAHR Cockpit")
    var
        aWFEmployeeLoc: Record "aWF - Employee";
        HumanResourcesSetupLoc: Record "Human Resources Setup";
        CockpitSetup: Record "KVSPSAHR Cockpit Setup";
    begin
        HumanResourcesSetupLoc.Get();
        if not HumanResourcesSetupLoc."HISUse Agiles Workflow" then
            exit;
        HumanResourcesSetupLoc.CheckAWFSetup();
        if HRCockpitVar.Type = HRCockpitVar.Type::New then begin
            aWFEmployeeLoc.Init();
            aWFEmployeeLoc.Code := HRCockpitVar."Employee No.";
            aWFEmployeeLoc.Insert(false);
        end else
            if not aWFEmployeeLoc.Get(HRCockpitVar."Employee No.") then begin
                aWFEmployeeLoc.Init();
                aWFEmployeeLoc.Code := HRCockpitVar."Employee No.";
                aWFEmployeeLoc.Insert(false);
            end;
        if not CockpitSetup.Get(UserId) then
            if not CockpitSetup.Get('') then
                CockpitSetup.Init();

        if CockpitSetup."Name Format" = CockpitSetup."Name Format"::"First Last Name" then
            aWFEmployeeLoc.Name := HRCockpitVar."First Name" + ' ' + DelStr(HRCockpitVar."Last Name", MaxStrLen(aWFEmployeeLoc.Name) - StrLen(HRCockpitVar."First Name") + 1)
        else
            aWFEmployeeLoc.Name := HRCockpitVar."Last Name" + ', ' + DelStr(HRCockpitVar."First Name", MaxStrLen(aWFEmployeeLoc.Name) - StrLen(HRCockpitVar."Last Name") + 1);
        aWFEmployeeLoc.Validate("E-Mail", HRCockpitVar."E-Mail Business");
        aWFEmployeeLoc.Validate("Salesperson/Purchaser Code", HRCockpitVar."Salesperson Code");
        aWFEmployeeLoc.Validate("Resource No.", HRCockpitVar."Resource No.");
        aWFEmployeeLoc.Validate("User ID", HRCockpitVar."User ID");
        aWFEmployeeLoc.Validate("Employee No.", HRCockpitVar."Employee No.");
        aWFEmployeeLoc.Modify(true);

        HRCockpitVar.CopyDefaultDim(Database::"KVSPSAHR Cockpit", HRCockpitVar."Employee No.", Database::"aWF - Employee", HRCockpitVar."Employee No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", OnBeforeValidateEvent, "HISCreate aWF Employee", false, false)]
    local procedure CheckAWFActivatedOnBeforeValidateCreateAWFEmployee(var Rec: Record "KVSPSAHR Cockpit"; var xRec: Record "KVSPSAHR Cockpit"; CurrFieldNo: Integer)
    begin
        if Rec."HISCreate aWF Employee" then begin
            CheckAWFActivated();
            Rec."HISaWF Employee No." := Rec."Employee No.";
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", OnAfterValidateEvent, "HISEffort Type Code", false, false)]
    local procedure CheckEffortTypeCombinationAfterValidateEffortType(var Rec: Record "KVSPSAHR Cockpit"; var xRec: Record "KVSPSAHR Cockpit"; CurrFieldNo: Integer)
    begin
        CheckEffortTypeCombination(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", OnAfterValidateEvent, "Resource Group No.", false, false)]
    local procedure CheckEffortTypeCombinationAfterValidateResGroupNo(var Rec: Record "KVSPSAHR Cockpit"; var xRec: Record "KVSPSAHR Cockpit"; CurrFieldNo: Integer)
    begin
        CheckEffortTypeCombination(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnUpsertUserSetupAfterModifySetup, '', false, false)]
    local procedure CopyCompanyLocationOnUpsertUserSetup(var HRCockpit: Record "KVSPSAHR Cockpit"; var UserSetup: Record "User Setup")
    begin
        if HRCockpit."HISEmployee Type" <> HRCockpit."HISEmployee Type"::Internal then
            UserSetup."KVSPSAEmployee No." := '';
        UserSetup."HISCompany Location Code" := HRCockpit."HISCompany Location Code";
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnInitNewEmployee, '', false, false)]
    local procedure FillEffortTypeOnInitNewEmployee(var HRCockpit: Record "KVSPSAHR Cockpit"; var HRCockpitSetup: Record "KVSPSAHR Cockpit Setup")
    begin
        HRCockpit."HISEffort Type Code" := HRCockpitSetup."HISDefault Effort Type Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSATVHRCockpitMgt, KVSPSATVOnUpsertEmployeeT, '', false, false)]
    local procedure FillOwnFieldsOnUpsertTVEmployee(var KVSPSAHRCockpit: Record "KVSPSAHR Cockpit"; var EmployeeTVX: Record EmployeeTVX)
    begin
        EmployeeTVX.Validate("Date of Birth", KVSPSAHRCockpit."Birth Date");
        EmployeeTVX.Validate("Employment Date", KVSPSAHRCockpit."Employment Date");
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnInitExistingEmployee, '', false, false)]
    local procedure GetAWfEmployeeOnInitExistingAWFEmployee(var HRCockpit: Record "KVSPSAHR Cockpit"; var HRCockpitSetup: Record "KVSPSAHR Cockpit Setup")
    begin
        GetAWfEmployee(HRCockpit);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnFillFieldsFromResource, '', false, false)]
    local procedure TransferOwnFieldsOnFillFieldsFromResource(var HRCockpit: Record "KVSPSAHR Cockpit"; Resource: Record Resource)
    begin
        HRCockpit."HISEffort Type Code" := Resource."HISEffort Type Code";
        if HRCockpit."HISEmployee Type" = HRCockpit."HISEmployee Type"::External then begin
            HRCockpit."First Name" := Resource.Name;
            HRCockpit."Last Name" := Resource."Name 2";
            HRCockpit.Address := Resource.Address;
            HRCockpit."Address 2" := Resource."Address 2";
            HRCockpit."Post Code" := Resource."Post Code";
            HRCockpit.City := Resource.City;
            HRCockpit."Country/Region Code" := Resource."Country/Region Code";
            HRCockpit.County := Resource.County;
        end;
    end;

    // Todo mit PSA 23.5 oder später, nutzung von  KVSPSATCOnFillFieldsFromVendorBeforeGetVendorBankAccount2 - mit VAR
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSATCOnFillFieldsFromVendorBeforeGetVendorBankAccount, '', false, false)]
    // local procedure TransferOwnFieldsOnFillFieldsFromVendor(Vendor: Record Vendor; var KVSPSAHRCockpit: Record "KVSPSAHR Cockpit")
    local procedure TransferOwnFieldsOnFillFieldsFromVendor(Vendor: Record Vendor; KVSPSAHRCockpit: Record "KVSPSAHR Cockpit")
    var
        ContactLoc: Record Contact;
    begin
        if KVSPSAHRCockpit."HISEmployee Type" = KVSPSAHRCockpit."HISEmployee Type"::External then begin
            if KVSPSAHRCockpit."E-Mail Business" = '' then
                KVSPSAHRCockpit."E-Mail Business" := Vendor."E-Mail";
            if KVSPSAHRCockpit."Phone No. Business" = '' then
                KVSPSAHRCockpit."Phone No. Business" := Vendor."Phone No.";
            if ContactLoc.Get(Vendor."Primary Contact No.") then begin
                KVSPSAHRCockpit.Validate("First Name", ContactLoc."First Name");
                KVSPSAHRCockpit.Validate("Last Name", ContactLoc.Surname);
                KVSPSAHRCockpit.Abbreviation := ContactLoc.Initials;
                KVSPSAHRCockpit."Phone No. Business" := ContactLoc."Phone No.";
                KVSPSAHRCockpit.Address := ContactLoc.Address;
                KVSPSAHRCockpit."Address 2" := ContactLoc."Address 2";
                KVSPSAHRCockpit."Post Code" := ContactLoc."Post Code";
                KVSPSAHRCockpit.City := ContactLoc.City;
                KVSPSAHRCockpit."E-Mail Business" := ContactLoc."E-Mail";
                KVSPSAHRCockpit."E-Mail Private" := ContactLoc."E-Mail 2";
                KVSPSAHRCockpit."Country/Region Code" := ContactLoc."Country/Region Code";
                KVSPSAHRCockpit."Mobile Phone No." := ContactLoc."Mobile Phone No.";
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnUpsertEmployeeAfterModifyEmployee, '', false, false)]
    local procedure TransferOwnFieldsOnUpsertEmployee(var HRCockpit: Record "KVSPSAHR Cockpit"; var Employee: Record Employee)
    var
        ShortCutDimArrLoc: array[8] of Code[20];
    begin
        Clear(ShortCutDimArrLoc);
        HRCockpit.ShowShortcutDimCode(ShortCutDimArrLoc);
        Employee.Validate("Global Dimension 1 Code", ShortCutDimArrLoc[1]);
        Employee.Validate("Global Dimension 2 Code", ShortCutDimArrLoc[2]);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnUpsertResourceAfterModifyResource, '', false, false)]
    local procedure TransferOwnFieldsOnUpsertResource(var HRCockpit: Record "KVSPSAHR Cockpit"; var Resource: Record Resource)
    var
        ShortCutDimArrLoc: array[8] of Code[20];
    begin
        Resource.Validate("HISEffort Type Code", HRCockpit."HISEffort Type Code");
        Clear(ShortCutDimArrLoc);
        HRCockpit.ShowShortcutDimCode(ShortCutDimArrLoc);
        Resource.Validate("Global Dimension 1 Code", ShortCutDimArrLoc[1]);
        Resource.Validate("Global Dimension 2 Code", ShortCutDimArrLoc[2]);
        if HRCockpit."HISEmployee Type" = HRCockpit."HISEmployee Type"::External then
            Resource.Type := Enum::"Resource Type"::KVSPSAExtern;
        if HRCockpit."KVSPSATC Vendor No." <> '' then
            Resource.Validate("Vendor No.", HRCockpit."KVSPSATC Vendor No.");
    end;

    // Todo mit PSA 23.5 oder später, nutzung von  KVSPSATCOnFillFieldsAfterGetCRKEmployee2 - mit VAR
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSATCOnFillFieldsAfterGetCRKEmployee, '', false, false)]
    local procedure TransferOwnFieldsOnUpsertTEEmployee(KVSPSAHRCockpit: Record "KVSPSAHR Cockpit"; CRKEmployee: Record "CRK Employee");
    var
        ShortCutDimArrLoc: array[8] of Code[20];
    begin
        Clear(ShortCutDimArrLoc);
        KVSPSAHRCockpit.ShowShortcutDimCode(ShortCutDimArrLoc);
        CRKEmployee.Validate("Shortcut Dimension 1 Code", ShortCutDimArrLoc[1]);
        CRKEmployee.Validate("Shortcut Dimension 2 Code", ShortCutDimArrLoc[2]);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSATC HR Cockpit", KVSPSATCOnBeforeCheckCreateVendorAndTypeIsUpdateForValidatingVendorFields, '', false, false)]
    local procedure UpdateContactOnUpsertVendor(var Vendor: Record Vendor; var KVSPSAHRCockpit: Record "KVSPSAHR Cockpit")
    var
        Contact: Record Contact;
    begin
        if KVSPSAHRCockpit."HISEmployee Type" = KVSPSAHRCockpit."HISEmployee Type"::External then
            if KVSPSAHRCockpit."KVSPSATC Create Vendor" then
                Vendor.Validate(Contact, KVSPSAHRCockpit.GetFullName(50));
        if Contact.Get(Vendor."Primary Contact No.") then begin
            Contact.Validate("First Name", KVSPSAHRCockpit."First Name");
            Contact.Validate(Surname, KVSPSAHRCockpit."Last Name");
            Contact.Validate(Contact.Initials, KVSPSAHRCockpit.Abbreviation);
            Contact."Phone No." := KVSPSAHRCockpit."Phone No. Business";
            Contact.Address := KVSPSAHRCockpit.Address;
            Contact."Address 2" := KVSPSAHRCockpit."Address 2";
            Contact."Post Code" := KVSPSAHRCockpit."Post Code";
            Contact.City := KVSPSAHRCockpit.City;
            Contact."E-Mail" := KVSPSAHRCockpit."E-Mail Business";
            Contact."E-Mail 2" := KVSPSAHRCockpit."E-Mail Private";
            Contact."Country/Region Code" := KVSPSAHRCockpit."Country/Region Code";
            Contact."Mobile Phone No." := KVSPSAHRCockpit."Mobile Phone No.";
            Contact.Modify(true);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnUpsertData, '', false, false)]
    local procedure UpsertAWFEmployeeOnUpsertData(var HRCockpit: Record "KVSPSAHR Cockpit"; Employee: Record Employee)
    begin
        UpsertAWFEmployee(HRCockpit);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSATVHRCockpitMgt, KVSPSATVOnUpsertEmployeeT, '', false, false)]
    local procedure ValidateSearchItemDateOfBirthOnUpsertEmployeeT(var EmployeeTVX: Record EmployeeTVX; var KVSPSAHRCockpit: Record "KVSPSAHR Cockpit")
    begin
        if EmployeeTVX."Search Item" <> KVSPSAHRCockpit.GetFullName(MaxStrLen(EmployeeTVX."Search Item")) then
            EmployeeTVX.ValidateHistory(KVSPSAHRCockpit."KVSPSATVEmployee No. TVX", EmployeeTVX.FieldName("Search Item"), KVSPSAHRCockpit.GetFullName(MaxStrLen(EmployeeTVX."Search Item")), '', 0D, 0);
        EmployeeTVX.Validate("Search Item", KVSPSAHRCockpit.GetFullName(MaxStrLen(EmployeeTVX."Search Item")));

        if EmployeeTVX."Date of Birth" <> KVSPSAHRCockpit."Birth Date" then
            EmployeeTVX.ValidateHistory(KVSPSAHRCockpit."KVSPSATVEmployee No. TVX", EmployeeTVX.FieldName("Date of Birth"), '', '', KVSPSAHRCockpit."Birth Date", 0);
        EmployeeTVX.Validate("Date of Birth", KVSPSAHRCockpit."Birth Date");
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", OnBeforeValidateEvent, "HISaWF Employee No.", false, false)]
    local procedure ValidationOfBeforeValidateAWFEmployeENo(var Rec: Record "KVSPSAHR Cockpit"; var xRec: Record "KVSPSAHR Cockpit"; CurrFieldNo: Integer)
    begin
        if Rec.Type = Rec.Type::New then begin
            if Rec."HISaWF Employee No." <> '' then
                CheckAWFActivated();
            if not TestAWFEmployeeName(Rec) then
                Rec."HISaWF Employee No." := '';
        end else
            if (Rec."HISaWF Employee No." = '') and
               (xRec."HISaWF Employee No." <> '')
            then begin
                if not Confirm(C_KVS_ConnectionLossQst, false) then
                    Rec."HISaWF Employee No." := xRec."HISaWF Employee No.";
            end else
                if Rec."HISaWF Employee No." <> '' then
                    if not TestAWFEmployeeName(Rec) then
                        Rec."HISaWF Employee No." := xRec."HISaWF Employee No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSATC HR Cockpit", KVSPSATCOnAfterInitVendorInInitAndInsertVendor, '', false, false)]
    local procedure CreateVendorWithEmployeeNo(var Vendor: Record Vendor; var KVSPSAHRCockpit: Record "KVSPSAHR Cockpit"; var IsHandled: Boolean)
    begin
        GetCreateHRCockpitSetups();
        if not GlobalHRCockpitSetup.HISUseNofromEmployeeVendor then
            exit;
        Vendor."No." := KVSPSAHRCockpit."Employee No.";
        Vendor.Insert(true);
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSATCOnUpsertVendorBeforeModifyVendor, '', false, false)]
    local procedure WriteVendorNoToResource(var Vendor: Record Vendor; var KVSPSAHRCockpit: Record "KVSPSAHR Cockpit")
    var
        Resource: Record Resource;
    begin
        KVSPSAHRCockpit."KVSPSATC Vendor No." := Vendor."No.";
        if not Resource.Get(KVSPSAHRCockpit."Resource No.") then
            exit;
        if Resource."Vendor No." = Vendor."No." then
            exit;
        Resource."Vendor No." := Vendor."No.";
        Resource.Modify(false)
    end;
}
