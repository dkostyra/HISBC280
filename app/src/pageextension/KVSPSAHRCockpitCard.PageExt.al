pageextension 50238 HISKVSPSAHRCockpitCard extends "KVSPSAHR Cockpit Card"
{
    layout
    {
        modify("User ID")
        {
            Editable = true;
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

        addafter("E-Mail Business")
        {
            field("HISE-Mail Purchaser/Salespers."; Rec."HISE-Mail Purchaser/Salespers.") { ApplicationArea = All; }
        }
        addafter("Grounds for Term. Code")
        {
            field("HISCompany Location Code"; Rec."HISCompany Location Code") { ApplicationArea = All; }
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
            field("HISVendor Background Release"; Rec."HISVendor Background Release") { ApplicationArea = All; }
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
            field("Handyman Mobile"; Rec."Handyman Mobile")
            {
                ApplicationArea = All;
                Visible = true;
            }
            field("Handyman Office"; Rec."Handyman Office")
            {
                ApplicationArea = all;
                Visible = true;
            }
        }
        addafter(Blocked)
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode) { ApplicationArea = All; }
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

    local procedure CheckSAPInterfaceActive()
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
    begin
        SAPInterfaceSetupLoc.Get();
        EditSAPFields := not SAPInterfaceSetupLoc."SAP Interface active";
        CurrPage.Update(true);
    end;
}