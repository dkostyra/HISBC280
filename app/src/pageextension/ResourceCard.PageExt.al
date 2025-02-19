pageextension 50035 "HISResource Card" extends "Resource Card"
{
    layout
    {
        modify(Type)
        {
            Visible = false;
            Enabled = false;
        }
        addafter(type)
        {
            field(KVSType; Rec.Type)
            {
                ValuesAllowed = Person, Machine;
                ApplicationArea = Jobs;
                Importance = Promoted;
                ToolTip = 'Specifies whether the resource is a person or a machine.';
            }
        }
        modify("Personal Data")
        {
            Description = 'KVS Enabled, visible FALSE';
            Enabled = false;
            Visible = false;
        }

        addafter(Blocked)
        {
            field("HISBlocked Since"; Rec."HISBlocked Since")
            {
                ApplicationArea = All;
            }
        }
        addafter("Time Sheet Approver User ID")
        {
            field("HISResponsibility Center"; Rec."HISResponsibility Center")
            {
                ApplicationArea = All;
            }
            field("HISResp. Center Name"; Rec."HISResp. Center Name")
            {
                ApplicationArea = All;
            }
            field("HISJob No."; Rec."HISJob No.")
            {
                ApplicationArea = All;
            }
            field("HISSalesperson/Purchaser Code"; Rec."HISSalesperson/Purchaser Code")
            {
                ApplicationArea = All;
            }
            field("HISE-Mail Salesperson/Purchaser"; Rec."HISE-MailSalesperson/Purchaser")
            {
                ApplicationArea = All;
            }
            field("HISUser ID"; Rec."HISUser ID")
            {
                ApplicationArea = All;
            }
            field("HISUser E-Mail"; Rec."HISUser E-Mail")
            {
                ApplicationArea = All;
            }
            field("HISEmployee No."; Rec."KVSPSAEmployee No.")
            {
                ApplicationArea = All;
            }
            field("HISEmployee Job Title"; Rec."HISEmployee Job Title")
            {
                ApplicationArea = All;
            }
            field("HISAgiles Substitute No."; Rec."HISAgiles Substitute No.")
            {
                ApplicationArea = All;
            }
            field("HISAgiles Substitute Name"; Rec."HISAgiles Substitute Name")
            {
                ApplicationArea = All;
            }
            field("HISRetired Employee"; Rec."HISRetired Employee")
            {
                ApplicationArea = All;
            }
            field("HISSupervisor No."; Rec."HISSupervisor No.")
            {
                ApplicationArea = All;
            }
            field("HISSupervisor Name"; Rec."HISSupervisor Name")
            {
                ApplicationArea = All;
            }
            field("HISOrganizationally respons. Code"; Rec.HISOrganizationallyResponsCode)
            {
                ApplicationArea = All;
            }
            field("HISOrganizationally respons. Name"; Rec.HISOrganizationallyResponsName)
            {
                ApplicationArea = All;
            }
            field("HISGlobal Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
            }
            field("HISGlobal Dimension 2 Code"; Rec."Global Dimension 2 Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISRelease Limit Code"; Rec."HISRelease Limit Code")
            {
                ApplicationArea = All;
            }
            field("HISRelease Limit Amount"; Rec."HISRelease Limit Amount")
            {
                ApplicationArea = All;
            }
        }
        addafter("Personal Data")
        {
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';
                field("HISEffort Type Code"; Rec."HISEffort Type Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        addafter(Action69)
        {
            action("HISEquipment Card")
            {
                ApplicationArea = All;
                Caption = 'Equipment Card';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    rEq: Record HISEquipment;
                    fEq: Page "HISEquipment Card";
                    txtConfEqNew: Label 'Do you want to create a new Equipment Card for %1 %2?';
                begin
                    rEq.SetRange(Type, rEq.Type::Resource);
                    rEq.SetRange("No.", Rec."No.");
                    if not rEq.FindFirst() then begin
                        if Confirm(txtConfEqNew, true, rEq.Type::Resource, Rec."No.") then
                            rEq.InsertFromResource(Rec);
                    end else begin
                        fEq.SetTableView(rEq);
                        fEq.RunModal();
                    end;
                end;
            }
            action("HISEquipment Responsibility")
            {
                ApplicationArea = All;
                Caption = 'Equipment Responsibility';
                Image = EmployeeAgreement;

                trigger OnAction()
                var
                    rEquipment: Record HISEquipment;
                    fEquipmentList: Page "HISEquipment List";
                begin
                    rEquipment.SetRange(Responsible, Rec."No.");
                    rEquipment.SetFilter(Status_old, '<>%1&<>%2', rEquipment.Status_old::scrapped, rEquipment.Status_old::lost);
                    fEquipmentList.SetTableView(rEquipment);
                    fEquipmentList.RunModal();
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("HISEquipment Card_Promoted"; "HISEquipment Card")
            {
            }
        }
    }
}
