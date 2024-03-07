pageextension 50238 "HISKVSPSAHR Cockpit Card" extends "KVSPSAHR Cockpit Card"
{
    layout
    {
        modify("User ID")
        {
            Editable = (Rec.Type = Rec.Type::New) and not EditSAPFields;
        }
        modify(Gender)
        {
            Editable = EditSAPFields;
        }
        modify("First Name")
        {
            Editable = EditSAPFields;
        }
        modify("Last Name")
        {
            Editable = EditSAPFields;
        }
        modify(Address)
        {
            Editable = EditSAPFields;
        }
        modify("Post Code")
        {
            Editable = EditSAPFields;
        }
        modify(City)
        {
            Editable = EditSAPFields;
        }
        modify(County)
        {
            Editable = EditSAPFields;
        }
        modify("Country/Region Code")
        {
            Editable = EditSAPFields;
        }
        modify("Employment Date")
        {
            Editable = EditSAPFields;
        }
        modify(ShortcutDimCode1)
        {
            Editable = EditSAPFields;
        }

        modify("Employee No.")
        {
            trigger OnAssistEdit()
            begin
                if Rec.HISAssistEdit(xRec) then
                    CurrPage.Update();
                CheckSAPInterfaceActive();
            end;
        }
        addafter(Type)
        {
            field("HISEmployee Type"; Rec."HISEmployee Type")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("E-Mail Business")
        {
            field("HISE-Mail Purchaser/Salespers."; Rec."HISE-Mail Purchaser/Salespers.")
            {
                ApplicationArea = All;
            }
        }
        addafter("Grounds for Term. Code")
        {
            field("HISCompany Location Code"; Rec."HISCompany Location Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISAdministration Project No."; Rec."HISAdministration Project No.")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
        }
        addafter("Create Resource")
        {
            field("HISVendor Background Release"; Rec."HISVendor Background Release")
            {
                ApplicationArea = All;
            }
        }
        addafter("Resource No.")
        {
            field("HISCreate aWF Employee"; Rec."HISCreate aWF Employee")
            {
                ApplicationArea = All;
                Visible = ShowAWFFields;
            }
            field("HISaWF Employee No."; Rec."HISaWF Employee No.")
            {
                ApplicationArea = All;
                Visible = ShowAWFFields;
            }
        }
        addafter(Blocked)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        modify(TransferData)
        {
            trigger OnAfterAction()
            var
                Vendor: Record Vendor;
                KBAMandatoryFieldsLib: Codeunit KVSKBAMandatoryFieldsLib;
            begin
                if (Rec."KVSPSATC Vendor No." <> '') and
                   (Rec."HISVendor Background Release")
                then begin
                    Commit();
                    if Vendor.Get(Rec."KVSPSATC Vendor No.") then
                        KBAMandatoryFieldsLib.FinishVend(Vendor);
                end;
            end;
        }
        modify(CreateData)
        {
            trigger OnAfterAction()
            begin
                CurrPage.Update(true);
            end;
        }
    }

    trigger OnOpenPage()
    var
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        HumanResourcesSetup.Get();
        ShowAWFFields := HumanResourcesSetup."HISUse Agiles Workflow";
        CheckSAPInterfaceActive();
    end;

    var

        EditSAPFields: Boolean;
        ShowAWFFields: Boolean;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        CreateExternalUserQst: Label 'Do you want to create or modify an external employee?';
    begin
        if Confirm(CreateExternalUserQst) then
            Rec."HISEmployee Type" := Rec."HISEmployee Type"::External;
    end;

    local procedure CheckSAPInterfaceActive()
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
    begin
        SAPInterfaceSetupLoc.Get();
        if SAPInterfaceSetupLoc."SAP Interface active" then
            EditSAPFields := false
        else
            EditSAPFields := true;
        CurrPage.Update(true);
    end;
}