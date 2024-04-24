tableextension 50037 "HISResource" extends Resource
{
    fields
    {
        modify(Blocked)
        {
            trigger OnAfterValidate()
            begin
                if Rec.blocked then
                    Rec."HISBlocked Since" := WorkDate()
                else
                    Rec."HISBlocked Since" := 0D;
            end;
        }
        modify("Indirect Cost %")
        {
            trigger OnBeforeValidate()
            begin
                Rec.Testfield("Indirect Cost %", 0); // prevent double addition 1
            end;
        }
        modify("Resource Group No.")
        {
            trigger OnAfterValidate()
            begin
                CheckEffortTypeCombination(CurrFieldNo);
            end;
        }
        // TODO: HIS internal resources are allocated to a vendor. This is not possible anymore as check is done in OnBeforeValidate of vendor no. and base unit of measure
        // It seems like the vendor no. was only used in the HR cockpit, to allocate and create a vendor based on a resource. This has to be done manually in this case or a new solution has to be 
        // specified and implemented
        /*
        modify("Vendor No.") / modify("Base Unit of Measure")
        {
            trigger OnBeforeValidate()
            begin
                WITH Rec DO BEGIN
                    // Start psa001.mr
                    IF ("Vendor No." <> '') AND
                       (Type <> Type::Extern)
                    THEN
                        //ERROR(C_PSA_VendorOnlyWithExternalResErr);
                        MESSAGE(C_PSA_VendorOnlyWithExternalResErr);
                    ...
                    // Stop psa001.mr
                END;
            end;
        }
        */

        field(50000; "HISRelease Limit Code"; Code[10])
        {
            Caption = 'Release Limit Code';
            DataClassification = CustomerContent;
            Description = 'HIS091.dako';
            TableRelation = "HISRelease Limit".Code;

            trigger OnValidate()
            var
                rReleaseLimit: Record "HISRelease Limit";
            begin

                if rReleaseLimit.Get("HISRelease Limit Code") then
                    "HISRelease Limit Amount" := rReleaseLimit.Limit
                else
                    "HISRelease Limit Amount" := 0;
            end;
        }
        field(50001; "HISRelease Limit Amount"; Decimal)
        {
            Caption = 'Release Limit Amount';
            DataClassification = CustomerContent;
            Description = 'HIS091.dako';
        }
        field(50002; "HISRetired Employee"; Boolean)
        {
            Caption = 'Retired Employee';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                ApplyDeleteRessourceName: Report HISApplyDeleteRessourceName;
            begin
                if "HISRetired Employee" then
                    ApplyDeleteRessourceName.DeleteRessourceName(Rec)
                else
                    ApplyDeleteRessourceName.ApplyRessourceName(Rec);
            end;
        }
        field(50010; "HISBlocked Since"; Date)
        {
            Caption = 'Blocked Since';
            DataClassification = CustomerContent;
            Description = 'HIS354.dako';
        }
        field(50038; "HISSupervisor No."; Code[20])
        {
            Caption = 'Supervisor No.';
            DataClassification = CustomerContent;
        }
        field(50039; "HISSupervisor Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISSupervisor No.")));
            Caption = 'Supervisor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; HISOrganizationallyResponsCode; Code[20])
        {
            Caption = 'Organizationally respons. No.';
            DataClassification = CustomerContent;
        }
        field(50041; HISOrganizationallyResponsName; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field(HISOrganizationallyResponsCode)));
            Caption = 'Organizationally respons. Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50500; "HISAgiles Substitute No."; Code[50])
        {
            Caption = 'Agiles Superior No.';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "aWF - Employee".Code;
        }
        field(50501; "HISAgiles Substitute Name"; Text[90])
        {
            CalcFormula = lookup("aWF - Employee".Name where(Code = field("HISAgiles Substitute No.")));
            Caption = 'Agiles Substitute Name';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50502; "HISResponsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "Responsibility Center".Code;
        }
        field(50503; "HISResp. Center Name"; Text[50])
        {
            CalcFormula = lookup("Responsibility Center"."Name 2" where(Code = field("HISResponsibility Center")));
            Caption = 'Resp. Center Name';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50504; "HISUser ID"; Code[50])
        {
            CalcFormula = lookup("User Setup"."User ID" where("KVSPSAResource No." = field("No.")));
            Caption = 'User ID';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50505; "HISSalesperson/Purchaser Code"; Code[20])
        {
            CalcFormula = lookup("User Setup"."Salespers./Purch. Code" where("KVSPSAResource No." = field("No.")));
            Caption = 'Salesperson/Purchaser Code';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50506; "HISUser E-Mail"; Text[100])
        {
            CalcFormula = lookup("User Setup"."E-Mail" where("KVSPSAResource No." = field("No.")));
            Caption = 'User E-Mail';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50507; "HISJob No."; Code[20])
        {
            Caption = 'Job No.';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            FieldClass = Normal;
            TableRelation = Job."No.";
        }
        field(50508; "HISEmployee Job Title"; Text[30])
        {
            CalcFormula = lookup(Employee."Job Title" where("Resource No." = field("No.")));
            Caption = 'Employee Job Title';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50509; "HISE-MailSalesperson/Purchaser"; Text[100])
        {
            CalcFormula = lookup("Salesperson/Purchaser"."E-Mail" where(Code = field("HISSalesperson/Purchaser Code")));
            Caption = 'E-Mail Salesperson/Purchaser';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = "HISEffort Type";

            trigger OnValidate()
            begin
                CheckEffortTypeCombination(CurrFieldNo);
            end;
        }
    }

    local procedure CheckEffortTypeCombination(CurrFieldNoPar: Integer)
    var
        ResourceGroup: Record "Resource Group";
        EffortTypesDifferingMsg: Label 'In %1 %2 %3 %4 is entered, this differs from %3 %5 from %6 %7.';
    begin
        if Rec."Resource Group No." = '' then
            exit;
        ResourceGroup.Get(Rec."Resource Group No.");
        if ResourceGroup."HISEffort Type Code" = '' then
            exit;
        if Rec."HISEffort Type Code" = '' then
            Rec."HISEffort Type Code" := ResourceGroup."HISEffort Type Code"
        else
            if Rec."HISEffort Type Code" <> ResourceGroup."HISEffort Type Code" then
                if CurrFieldNoPar in [Rec.FieldNo("Resource Group No."), Rec.FieldNo("HISEffort Type Code")] then
                    Message(EffortTypesDifferingMsg,
                      ResourceGroup.TableCaption, ResourceGroup."No.",
                      ResourceGroup.FieldCaption("HISEffort Type Code"), ResourceGroup."HISEffort Type Code",
                      Rec."HISEffort Type Code", Rec.TableCaption, Rec."No.");
    end;

}
