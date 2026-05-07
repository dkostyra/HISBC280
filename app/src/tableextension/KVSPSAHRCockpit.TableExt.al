tableextension 50143 "HISKVSPSAHR Cockpit" extends "KVSPSAHR Cockpit"
{
    fields
    {
        modify("KVSPSATC Create Vendor")
        {
            trigger OnAfterValidate()
            var
                EmployeeCRKRec: Record "CRK Employee";
                VendorRec: Record Vendor;
                NoSeries: Codeunit "No. Series";
                VendorExists: Boolean;
            begin
                GetCreateHRCockpitSetups();
                VendorExists := false;
                if Rec."KVSPSATC Create Vendor" then
                    if GlobalHRCockpitSetup.HISUseNofromEmployeeVendor then begin
                        Rec."KVSPSATC Vendor No." := Rec."Employee No.";
                        if VendorRec.Get(Rec."Employee No.") then
                            VendorExists := true;
                    end else
                        if EmployeeCRKRec.Get(Rec."Employee No.") then
                            if EmployeeCRKRec."Vendor No." <> '' then begin
                                Rec.Validate("KVSPSATC Vendor No.", EmployeeCRKRec."Vendor No.");
                                VendorExists := true;
                            end;
                if not VendorExists then begin
                    GlobalHRCockpitSetup.TestField("KVSPSATC No. Series Vendor");
                    Rec."KVSPSATC Vendor No." := NoSeries.GetNextNo(GlobalHRCockpitSetup."KVSPSATC No. Series Vendor", 0D);
                end else
                    Rec."KVSPSATC Create Vendor" := false;
            end;
        }
        modify("KVSPSATC Vendor No.")
        {
            trigger OnAfterValidate()
            var
                KVSPSATCHRCockpit: Codeunit "KVSPSATC HR Cockpit";
            begin
                if Rec.Type <> Rec.Type::New then
                    if Rec."KVSPSATC Vendor No." <> '' then
                        KVSPSATCHRCockpit.FillFieldsFromVendor(Rec);
            end;
        }
        modify(KVSPSATVVacationExpiredDays)
        {
            trigger OnBeforeValidate()
            begin
                if Rec.KVSPSATVVacationExpiredDays > 0 then
                    Rec.KVSPSATVVacationExpiredDays := -Rec.KVSPSATVVacationExpiredDays;
            end;
        }
        modify("Resource Group No.")
        {
            trigger OnAfterValidate()
            begin
                CheckEffortTypeCombination(Rec);
            end;
        }
        field(50000; "HISCreate aWF Employee"; Boolean)
        {
            Caption = 'Create aWF Employee';
            DataClassification = CustomerContent;
        }
        field(50001; "HISaWF Employee No."; Code[50])
        {
            Caption = 'aWF Employee No.';
            DataClassification = CustomerContent;
            TableRelation = "aWF - Employee";
        }
        field(50002; "HISCompany Location Code"; Code[10])
        {
            Caption = 'Company Location Code';
            DataClassification = CustomerContent;
            TableRelation = "HISCompany Location";
        }
        field(50010; "HISVendor Background Release"; Boolean)
        {
            Caption = 'Vendor Background Release';
            DataClassification = CustomerContent;
        }
        field(50100; "HISEmployee Type"; Option)
        {
            Caption = 'Employee Type';
            DataClassification = CustomerContent;
            ObsoleteReason = 'New Logic for external resources needed.';
            ObsoleteState = Pending;
            ObsoleteTag = '23.1';
            OptionCaption = 'Internal,External';
            OptionMembers = Internal,External;
        }
        field(50110; "HISAdministration Project No."; Code[20])
        {
            Caption = 'Administration Project No.';
            DataClassification = CustomerContent;
            TableRelation = Job."No.";

            trigger OnValidate()
            var
                Job: Record Job;
                ResponsibilityCenter: Record "Responsibility Center";
                DimensionManagement: Codeunit DimensionManagement;
            begin
                if Job.Get("HISAdministration Project No.") then
                    if ResponsibilityCenter.Get(Job."KVSPSAResponsibility Center") then begin
                        DimensionManagement.ValidateDimValueCode(1, ResponsibilityCenter."Global Dimension 1 Code");
                        DimensionManagement.SaveDefaultDim(Database::"KVSPSAHR Cockpit", "Employee No.", 1, ResponsibilityCenter."Global Dimension 1 Code");
                        Rec.Modify();
                    end;
            end;
        }
        field(50120; "Handyman Mobile"; Boolean)
        {
            Caption = 'Handyman Mobile';
            DataClassification = CustomerContent;
        }
        field(50121; "Handyman Office"; Boolean)
        {
            Caption = 'Handyman Office';
            DataClassification = CustomerContent;
        }
        field(50111; "HISE-Mail Purchaser/Salespers."; Text[100])
        {
            Caption = 'E-Mail Purchaser/Salespers.';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;
        }
        field(50610; HISEffortTypeCode; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = HISEffortType;

            trigger OnValidate()
            begin
                CheckEffortTypeCombination(Rec);
            end;
        }
    }

    trigger OnInsert()
    begin
        if Rec.Type = Rec.Type::New then
            CheckSAPInterfaceActive();
    end;

    var
        GlobalHRCockpitSetup: Record "KVSPSAHR Cockpit Setup";
        InsertFromSAP: Boolean;
        C_KVS_NotAllowedToInsertRec: Label 'You cannot insert records because the SAP interface is active.';

    internal procedure GetInsertFromSAP(): Boolean
    begin
        exit(InsertFromSAP);
    end;

    internal procedure HISAssistEdit(HRCockpit: Record "KVSPSAHR Cockpit"): Boolean
    var
        HumanResourcesSetup: Record "Human Resources Setup";
        KVSPSAHRCockpit: Record "KVSPSAHR Cockpit";
        NoSeries: Codeunit "No. Series";
    begin
        KVSPSAHRCockpit := Rec;
        HumanResourcesSetup.TestField("Employee Nos.");
        if NoSeries.LookupRelatedNoSeries(HumanResourcesSetup."Employee Nos.", KVSPSAHRCockpit."No. Series") then begin
            KVSPSAHRCockpit."Employee No." := NoSeries.GetNextNo(KVSPSAHRCockpit."No. Series");
            Rec := KVSPSAHRCockpit;
            exit(true);
        end;
    end;

    internal procedure SetInsertFromSAP(NewInsertFromSAP: Boolean)
    begin
        InsertFromSAP := NewInsertFromSAP;
    end;

    local procedure CheckEffortTypeCombination(var HRCockpitVar: Record "KVSPSAHR Cockpit")
    var
        ResourceGroupLoc: Record "Resource Group";
        EffortTypesDifferingMsg: Label 'In %1 %2 %3 %4 is entered, this differs from %3 %5 from %6 %7.';
    begin
        if HRCockpitVar."Resource Group No." = '' then
            exit;
        ResourceGroupLoc.Get(HRCockpitVar."Resource Group No.");
        if ResourceGroupLoc.HISEffortTypeCode = '' then
            exit;
        if HRCockpitVar.HISEffortTypeCode = '' then
            HRCockpitVar.HISEffortTypeCode := ResourceGroupLoc.HISEffortTypeCode
        else
            if HRCockpitVar.HISEffortTypeCode <> ResourceGroupLoc.HISEffortTypeCode then
                Message(EffortTypesDifferingMsg,
                  ResourceGroupLoc.TableCaption, ResourceGroupLoc."No.",
                  ResourceGroupLoc.FieldCaption(HISEffortTypeCode), ResourceGroupLoc.HISEffortTypeCode,
                  HRCockpitVar.HISEffortTypeCode, HRCockpitVar.TableCaption, HRCockpitVar."Employee No.");
    end;

    local procedure CheckSAPInterfaceActive()
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
    begin
        if InsertFromSAP then
            exit;
        SAPInterfaceSetupLoc.Get();
        if SAPInterfaceSetupLoc."SAP Interface active" then
            Error(C_KVS_NotAllowedToInsertRec);
    end;

    local procedure GetCreateHRCockpitSetups();
    var
        SetupMissingErr: Label 'No %1 for USER-ID %2 has been found. No general setting exists, too.';
    begin
        if not GlobalHRCockpitSetup.Get(UserId) then
            if not GlobalHRCockpitSetup.Get('') then
                Error(SetupMissingErr, GlobalHRCockpitSetup.TableCaption, UserId);
    end;
}
