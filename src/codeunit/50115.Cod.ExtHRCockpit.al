codeunit 50115 "HISExt. HR Cockpit"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw                  Created
    //                         59           Effort Type Inserted
    //                         54           Moved Filling of Gen. Prod. Grp before Filling Direct Unit Cost
    //                         Mail         Transfer Birthdate, Entry Date to TV
    //                         131          Functions added:
    //                                       - HideInsertConfirm
    //                                       - InsertWithoutConfrim
    //                                       - CheckSAPInterfaceActive
    //                                       Code added in:
    //                                       - OnInsert
    //                                       - checkEmptyField
    //                                       - upsertTables
    //                                       - Employee No. - OnValidate()
    //                         193          Fill both mail-address fields in TE-Employee
    //                         208          create TV Employee
    //                         529          new Fields:
    //                                       - "Create aWF Employee"
    //                                       - "aWF Employee No."
    //                                       Code added to handle agiles workflow employee in base functionality
    //                         711          Fill Shortcutdim. on upsert resource
    //                         906          New Field: "Company Location Code"; upsert to user setup
    //                         1400         Update Vendor Always, not only on creation
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS011  2019-10-04  DAKO                 New Field "Vendor Background Release"
    // 002 HIS240  2021-04-22  DAKO    100060867    No TESTFIELD on Field "Superior No. 2"
    // 002 HIS240  2021-04-22  DAKO    100061265    New prim. Key Field "Employee Type"


    trigger OnRun()
    begin
    end;

    var
        C_KVS_EffortTypesDifferingMsg: Label 'In %1 %2 %3 %4 is entered, this differs from %3 %5 from %6 %7.';
        C_KVS_ModuleDeactivatedErr: Label 'The usage of the module %2 is not defined in %1.';
        C_KVS_ModuleAwF: Label 'Agiles Workflow';
        C_KVS_NameChangeQst: Label '%1 is different to the employee name. The employee name will be used as %1. Do you want to go on with your selection?';
        C_KVS_AwfEmployeeNameQst: Label 'AWF employee name';
        C_KVS_ConnectionLossQst: Label 'If you delete this field the corresponding data will not be updated any more. The connection will be deleted with the data update function. Are you sure to do so?';

    [EventSubscriber(ObjectType::Table, 5025891, 'OnAfterValidateEvent', 'Resource Group No.', false, false)]
    local procedure CheckEffortTypeCombinationAfterValidateResGroupNo(var Rec: Record "KVSPSAHR Cockpit"; var xRec: Record "KVSPSAHR Cockpit"; CurrFieldNo: Integer)
    begin
        CheckEffortTypeCombination(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5025891, 'OnAfterValidateEvent', 'HISEffort Type Code', false, false)]
    local procedure CheckEffortTypeCombinationAfterValidateEffortType(var Rec: Record "KVSPSAHR Cockpit"; var xRec: Record "KVSPSAHR Cockpit"; CurrFieldNo: Integer)
    begin
        CheckEffortTypeCombination(Rec);
    end;

    local procedure CheckEffortTypeCombination(var HRCockpitVar: Record "KVSPSAHR Cockpit")
    var
        ResourceGroupLoc: Record "Resource Group";
    begin
        if HRCockpitVar."Resource Group No." = '' then begin
            exit;
        end;
        ResourceGroupLoc.Get(HRCockpitVar."Resource Group No.");
        if ResourceGroupLoc."HISEffort Type Code" = '' then begin
            exit;
        end;
        if HRCockpitVar."HISEffort Type Code" = '' then begin
            HRCockpitVar."HISEffort Type Code" := ResourceGroupLoc."HISEffort Type Code";
        end else begin
            if HRCockpitVar."HISEffort Type Code" <> ResourceGroupLoc."HISEffort Type Code" then begin
                Message(C_KVS_EffortTypesDifferingMsg,
                  ResourceGroupLoc.TableCaption, ResourceGroupLoc."No.",
                  ResourceGroupLoc.FieldCaption("HISEffort Type Code"), ResourceGroupLoc."HISEffort Type Code",
                  HRCockpitVar."HISEffort Type Code", HRCockpitVar.TableCaption, HRCockpitVar."Employee No.");
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5025891, KVSPSAOnInitNewEmployee, '', false, false)]
    local procedure FillEffortTypeOnInitNewEmployee(var HRCockpit: Record "KVSPSAHR Cockpit"; var HRCockpitSetup: Record "KVSPSAHR Cockpit Setup")
    begin
        HRCockpit."HISEffort Type Code" := HRCockpitSetup."HISDefault Effort Type Code";
    end;

    [EventSubscriber(ObjectType::Table, 5025891, 'KVSPSAOnFillFieldsFromResource', '', false, false)]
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
    // ToDo : Missing Object CU 5026232
    // [EventSubscriber(ObjectType::Codeunit, 5026232, 'OnFillFieldsFromVendor', '', false, false)]
    // local procedure TransferOwnFieldsOnFillFieldsFromVendor(var HRCockpitVar: Record "KVSPSAHR Cockpit"; VendorPar: Record Vendor)
    // var
    //     ContactLoc: Record Contact;
    // begin
    //     if HRCockpitVar."HISEmployee Type" = HRCockpitVar."HISEmployee Type"::External then begin
    //         if HRCockpitVar."E-Mail Business" = '' then
    //             HRCockpitVar."E-Mail Business" := VendorPar."E-Mail";
    //         if HRCockpitVar."Phone No. Business" = '' then
    //             HRCockpitVar."Phone No. Business" := VendorPar."Phone No.";
    //         if ContactLoc.Get(VendorPar."Primary Contact No.") then begin
    //             HRCockpitVar.Validate("First Name", ContactLoc."First Name");
    //             HRCockpitVar.Validate("Last Name", ContactLoc.Surname);
    //             HRCockpitVar.Abbreviation := ContactLoc.Initials;
    //             HRCockpitVar."Phone No. Business" := ContactLoc."Phone No.";
    //             HRCockpitVar.Address := ContactLoc.Address;
    //             HRCockpitVar."Address 2" := ContactLoc."Address 2";
    //             HRCockpitVar."Post Code" := ContactLoc."Post Code";
    //             HRCockpitVar.City := ContactLoc.City;
    //             HRCockpitVar."E-Mail Business" := ContactLoc."E-Mail";
    //             HRCockpitVar."E-Mail Private" := ContactLoc."E-Mail 2";
    //             HRCockpitVar."Country/Region Code" := ContactLoc."Country/Region Code";
    //             HRCockpitVar."Mobile Phone No." := ContactLoc."Mobile Phone No.";
    //         end;
    //     end;
    // end;

    [EventSubscriber(ObjectType::Table, 5025891, KVSPSAOnUpsertUserSetupAfterModifySetup, '', false, false)]
    local procedure CopyCompanyLocationOnUpsertUserSetup(var HRCockpit: Record "KVSPSAHR Cockpit"; var UserSetup: Record "User Setup")
    begin
        if HRCockpit."HISEmployee Type" <> HRCockpit."HISEmployee Type"::Internal then begin
            UserSetup."KVSPSAEmployee No." := '';
        end;
        UserSetup."HISCompany Location Code" := HRCockpit."HISCompany Location Code";
    end;

    [EventSubscriber(ObjectType::Table, 5025891, 'KVSPSAOnUpsertResourceAfterModifyResource', '', false, false)]
    local procedure TransferOwnFieldsOnUpsertResource(var HRCockpit: Record "KVSPSAHR Cockpit"; var Resource: Record Resource)
    var
        ShortCutDimArrLoc: array[8] of Code[20];
    begin
        Resource.Validate("HISEffort Type Code", HRCockpit."HISEffort Type Code");
        Clear(ShortCutDimArrLoc);
        HRCockpit.ShowShortcutDimCode(ShortCutDimArrLoc);
        Resource.Validate("Global Dimension 1 Code", ShortCutDimArrLoc[1]);
        Resource.Validate("Global Dimension 2 Code", ShortCutDimArrLoc[2]);
        // HIS240.DAKO++
        if HRCockpit."HISEmployee Type" = HRCockpit."HISEmployee Type"::External then begin
            Resource.Type := Resource.Type::External;
        end;
        if HRCockpit."KVSPSATC Vendor No." <> '' then
            Resource.Validate("Vendor No.", HRCockpit."KVSPSATC Vendor No.");

        // HIS240.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, 5025891, KVSPSAOnUpsertEmployeeAfterModifyEmployee, '', false, false)]
    local procedure TransferOwnFieldsOnUpsertEmployee(var HRCockpit: Record "KVSPSAHR Cockpit"; var Employee: Record Employee)
    var
        ShortCutDimArrLoc: array[8] of Code[20];
    begin
        Clear(ShortCutDimArrLoc);
        HRCockpit.ShowShortcutDimCode(ShortCutDimArrLoc);
        Employee.Validate("Global Dimension 1 Code", ShortCutDimArrLoc[1]);
        Employee.Validate("Global Dimension 2 Code", ShortCutDimArrLoc[2]);
    end;
    // ToDo : Missing Object CU 5026232
    // [EventSubscriber(ObjectType::Codeunit, 5026232, 'OnUpsertCRKEmployee', '', false, false)]
    // local procedure TransferOwnFieldsOnUpsertTEEmployee(var HRCockpitVar: Record "KVSPSAHR Cockpit"; var TEEmployeeVar: Record "CRK Employee")
    // var
    //     ShortCutDimArrLoc: array[8] of Code[20];
    // begin
    //     Clear(ShortCutDimArrLoc);
    //     HRCockpitVar.ShowShortcutDimCode(ShortCutDimArrLoc);
    //     TEEmployeeVar.Validate("Shortcut Dimension 1 Code", ShortCutDimArrLoc[1]);
    //     TEEmployeeVar.Validate("Shortcut Dimension 2 Code", ShortCutDimArrLoc[2]);
    // end;
    // ToDo : Missing Object CU 5026232
    // [EventSubscriber(ObjectType::Codeunit, 5026232, 'OnUpsertVendor', '', false, false)]
    // local procedure UpdateContactOnUpsertVendor(var HRCockpitVar: Record "KVSPSAHR Cockpit"; var VendorVar: Record Vendor)
    // var
    //     ContactLoc: Record Contact;
    // begin
    //     // HIS240.DAKO++
    //     if HRCockpitVar."HISEmployee Type" = HRCockpitVar."HISEmployee Type"::External then
    //         if HRCockpitVar."KVSPSATC Create Vendor" then begin
    //             VendorVar.Validate(Contact, HRCockpitVar.GetFullName(50));
    //         end;
    //     if ContactLoc.Get(VendorVar."Primary Contact No.") then begin
    //         ContactLoc.Validate("First Name", HRCockpitVar."First Name");
    //         ContactLoc.Validate(Surname, HRCockpitVar."Last Name");
    //         ContactLoc.Validate(ContactLoc.Initials, HRCockpitVar.Abbreviation);
    //         ContactLoc."Phone No." := HRCockpitVar."Phone No. Business";
    //         ContactLoc.Address := HRCockpitVar.Address;
    //         ContactLoc."Address 2" := HRCockpitVar."Address 2";
    //         ContactLoc."Post Code" := HRCockpitVar."Post Code";
    //         ContactLoc.City := HRCockpitVar.City;
    //         ContactLoc."E-Mail" := HRCockpitVar."E-Mail Business";
    //         ContactLoc."E-Mail 2" := HRCockpitVar."E-Mail Private";
    //         ContactLoc."Country/Region Code" := HRCockpitVar."Country/Region Code";
    //         ContactLoc."Mobile Phone No." := HRCockpitVar."Mobile Phone No.";
    //         ContactLoc.Modify(true);
    //     end;
    //     // HIS240.DAKO--
    // end;
    // ToDo : Missing Object CU 5026230
    // [EventSubscriber(ObjectType::Codeunit, 5026230, 'OnUpsertEmployeeT', '', false, false)]
    // local procedure FillOwnFieldsOnUpsertTVEmployee(var HRCockpitVar: Record "KVSPSAHR Cockpit"; var EmployeeTVar: Record "EmployeeTVX")
    // begin
    //     EmployeeTVar.Validate("Date of Birth", HRCockpitVar."Birth Date");
    //     EmployeeTVar.Validate("Employment Date", HRCockpitVar."Employment Date");
    // end;

    [EventSubscriber(ObjectType::Table, 5025891, KVSPSAOnInitExistingEmployee, '', false, false)]
    local procedure GetAWfEmployeeOnInitExistingAWFEmployee(var HRCockpit: Record "KVSPSAHR Cockpit"; var HRCockpitSetup: Record "KVSPSAHR Cockpit Setup")
    begin
        GetAWfEmployee(HRCockpit);
    end;

    [EventSubscriber(ObjectType::Table, 5025891, 'KVSPSAOnUpsertData', '', false, false)]
    local procedure UpsertAWFEmployeeOnUpsertData(var HRCockpit: Record "KVSPSAHR Cockpit"; Employee: Record Employee)
    begin
        UpsertAWFEmployee(HRCockpit);
    end;

    [EventSubscriber(ObjectType::Table, 5025891, 'OnBeforeValidateEvent', 'HISCreate aWF Employee', false, false)]
    local procedure CheckAWFActivatedOnBeforeValidateCreateAWFEmployee(var Rec: Record "KVSPSAHR Cockpit"; var xRec: Record "KVSPSAHR Cockpit"; CurrFieldNo: Integer)
    begin
        if Rec."HISCreate aWF Employee" then begin
            CheckAWFActivated;
            Rec."HISaWF Employee No." := Rec."Employee No.";
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5025891, 'OnBeforeValidateEvent', 'HISaWF Employee No.', false, false)]
    local procedure ValidationOfBeforeValidateAWFEmployeENo(var Rec: Record "KVSPSAHR Cockpit"; var xRec: Record "KVSPSAHR Cockpit"; CurrFieldNo: Integer)
    begin
        if Rec.Type = Rec.Type::New then begin
            if Rec."HISaWF Employee No." <> '' then begin
                CheckAWFActivated;
            end;
            if not TestAWFEmployeeName(Rec) then begin
                Rec."HISaWF Employee No." := '';
            end;
        end else begin
            if (Rec."HISaWF Employee No." = '') and
               (xRec."HISaWF Employee No." <> '')
            then begin
                if not Confirm(C_KVS_ConnectionLossQst, false) then begin
                    Rec."HISaWF Employee No." := xRec."HISaWF Employee No.";
                end;
            end else begin
                if Rec."HISaWF Employee No." <> '' then begin
                    if not TestAWFEmployeeName(Rec) then begin
                        Rec."HISaWF Employee No." := xRec."HISaWF Employee No.";
                    end;
                end;
            end;
        end;
    end;

    local procedure CheckAWFActivated()
    var
        HumanResourcesSetupLoc: Record "Human Resources Setup";
        aWFStatusLevel: Record "aWF - Status Level";
    begin
        HumanResourcesSetupLoc.Get;
        if not HumanResourcesSetupLoc."HISUse Agiles Workflow" then begin
            Error(C_KVS_ModuleDeactivatedErr, HumanResourcesSetupLoc.TableCaption, C_KVS_ModuleAwF);
        end;
        HumanResourcesSetupLoc.CheckAWFSetup;
    end;

    local procedure TestAWFEmployeeName(var HRCockpitVar: Record "KVSPSAHR Cockpit"): Boolean
    var
        AWFEmployeeLoc: Record "aWF - Employee";
    begin
        AWFEmployeeLoc.Get(HRCockpitVar."HISaWF Employee No.");
        if AWFEmployeeLoc.Name <> HRCockpitVar.GetFullName(MaxStrLen(AWFEmployeeLoc.Name)) then begin
            exit(Confirm(C_KVS_NameChangeQst, false, C_KVS_AwfEmployeeNameQst));
        end;
        exit(true);
    end;

    local procedure GetAWfEmployee(var HRCockpitVar: Record "KVSPSAHR Cockpit")
    var
        HumanResourcesSetupLoc: Record "Human Resources Setup";
        AWFEmployeeLoc: Record "aWF - Employee";
    begin
        HumanResourcesSetupLoc.Get;
        if not HumanResourcesSetupLoc."HISUse Agiles Workflow" then begin
            exit;
        end;
        HumanResourcesSetupLoc.CheckAWFSetup;
        if AWFEmployeeLoc.Get(HRCockpitVar."Employee No.") then begin
            HRCockpitVar."HISaWF Employee No." := AWFEmployeeLoc.Code;
            exit;
        end;
        HRCockpitVar."HISaWF Employee No." := HRCockpitVar."Employee No.";
        // Stop KVS012.LUDU
    end;

    local procedure UpsertAWFEmployee(var HRCockpitVar: Record "KVSPSAHR Cockpit")
    var
        HumanResourcesSetupLoc: Record "Human Resources Setup";
        aWFEmployeeLoc: Record "aWF - Employee";
        CockpitSetup: Record "KVSPSAHR Cockpit Setup";
    begin
        // Stop KVS012.LUDU
        HumanResourcesSetupLoc.Get;
        if not HumanResourcesSetupLoc."HISUse Agiles Workflow" then begin
            exit;
        end;
        HumanResourcesSetupLoc.CheckAWFSetup;
        if HRCockpitVar.Type = HRCockpitVar.Type::New then begin
            aWFEmployeeLoc.Init;
            aWFEmployeeLoc.Code := HRCockpitVar."Employee No.";
            aWFEmployeeLoc.Insert(false);
        end else begin
            if not aWFEmployeeLoc.Get(HRCockpitVar."Employee No.") then begin
                aWFEmployeeLoc.Init;
                aWFEmployeeLoc.Code := HRCockpitVar."Employee No.";
                aWFEmployeeLoc.Insert(false);
            end;
        end;
        // HIS.DAKO++
        if not CockpitSetup.Get(UserId) then
            if not CockpitSetup.Get('') then
                CockpitSetup.Init;

        if CockpitSetup."Name Format" = CockpitSetup."Name Format"::"First Last Name" then
            // HIS.DAKO--
            aWFEmployeeLoc.Name := HRCockpitVar."First Name" + ' ' + DelStr(HRCockpitVar."Last Name", MaxStrLen(aWFEmployeeLoc.Name) - StrLen(HRCockpitVar."First Name") + 1)
        // HIS.DAKO++
        else
            aWFEmployeeLoc.Name := HRCockpitVar."Last Name" + ', ' + DelStr(HRCockpitVar."First Name", MaxStrLen(aWFEmployeeLoc.Name) - StrLen(HRCockpitVar."Last Name") + 1);
        aWFEmployeeLoc.Validate("E-Mail", HRCockpitVar."E-Mail Business");
        aWFEmployeeLoc.Validate("Salesperson/Purchaser Code", HRCockpitVar."Salesperson Code");
        aWFEmployeeLoc.Validate("Resource No.", HRCockpitVar."Resource No.");
        aWFEmployeeLoc.Validate("User ID", HRCockpitVar."User ID");
        aWFEmployeeLoc.Validate("Employee No.", HRCockpitVar."Employee No.");
        aWFEmployeeLoc.Modify(true);

        HRCockpitVar.CopyDefaultDim(DATABASE::"KVSPSAHR Cockpit", HRCockpitVar."Employee No.", DATABASE::"aWF - Employee", HRCockpitVar."Employee No.");
    end;
    // ToDo : Missing Action
    // [EventSubscriber(ObjectType::Page, 5026204, 'OnAfterActionEvent', 'Action5025864', false, false)]
    // local procedure FinishVendorAfterTransfer(var Rec: Record "KVSPSAHR Cockpit")
    // var
    //     VendorLoc: Record Vendor;
    //     MandatoryFieldsLibLoc: Codeunit "KVSPSA Mandatory Fields Lib";
    // begin
    //     // Start HIS011.DAKO
    //     if (Rec."KVSPSATC Vendor No." <> '') and
    //        (Rec."HISVendor Background Release")
    //     then begin
    //         Commit;
    //         ToDo : Missing Function FinishVend
    //         if VendorLoc.Get(Rec."KVSPSATC Vendor No.") then begin
    //             MandatoryFieldsLibLoc.FinishVend(VendorLoc);
    //         end;
    //     end;
    //     // Stop HIS011.DAKO
    // end;
}

