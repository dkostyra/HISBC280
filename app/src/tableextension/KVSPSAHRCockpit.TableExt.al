tableextension 50143 "HISKVSPSAHR Cockpit" extends "KVSPSAHR Cockpit"
{
    fields
    {
        modify(KVSPSATVVacationExpiredDays)
        {
            trigger OnBeforeValidate()
            begin
                IF Rec.KVSPSATVVacationExpiredDays > 0 THEN
                    Rec.KVSPSATVVacationExpiredDays := -Rec.KVSPSATVVacationExpiredDays;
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
        field(50002; "HISCompany Location Code"; Code[20])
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
            OptionCaption = 'Internal,External';
            OptionMembers = Internal,External;
            ObsoleteState = Pending;
            ObsoleteReason = 'New Logic for external resources needed.';
            ObsoleteTag = '23.1';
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
        field(50111; "HISE-Mail Purchaser/Salespers."; Text[100])
        {
            Caption = 'E-Mail Purchaser/Salespers.';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;
        }
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = "HISEffort Type";
        }
    }

    trigger OnInsert()
    begin
        CheckSAPInterfaceActive();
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

    internal procedure SetInsertFromSAP(NewInsertFromSAP: Boolean)
    begin
        InsertFromSAP := NewInsertFromSAP;
    end;

    internal procedure GetInsertFromSAP(): Boolean
    begin
        exit(InsertFromSAP);
    end;

    internal procedure HISAssistEdit(HRCockpit: Record "KVSPSAHR Cockpit"): Boolean
    var
        HRCockpit2: Record "KVSPSAHR Cockpit";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        HRCockpit2 := Rec;
        HumanResourcesSetup.TestField("Employee Nos.");
        if NoSeriesManagement.SelectSeries(HumanResourcesSetup."Employee Nos.", HRCockpit."No. Series", HRCockpit2."No. Series") then begin
            HumanResourcesSetup.TestField("Employee Nos.");
            NoSeriesManagement.SetSeries(HRCockpit2."Employee No.");
            Rec := HRCockpit2;
            exit(true);
        end;
    end;

    var
        C_KVS_NotAllowedToInsertRec: Label 'You cannot insert records because the SAP interface is active.';
        InsertFromSAP: Boolean;
}
