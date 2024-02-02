#pragma implicitwith disable
pageextension 50035 HISpageextension50035 extends "Resource Card"
{
    // #1..26
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     51           New Field Effort Type
    //                         107          Register Personal Data deleted
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS091  2020-06-18  DAKO    100056228    New Fields "HISRelease Limit Code", "HISRelease Limit Amount"
    // 002 HIS215  2021-02-25  DAKO    200045601    New Page Action "Equipment Card"
    // 003 HIS354  2021-11-04  DAKO    200060142    New Field "Blocked since"
    // 004 HIS389  2022-02-07  DAKO    200065501    NEW Page Action "Equipment Responsibility"
    // 005 HIS     2023-04-28  DAKO                 New Fields regarding Supervisor and Orga Responsibility
    layout
    {
        modify("Personal Data")
        {
            Description = 'KVS Enabled, visible FALSE';
            Visible = false;
            Enabled = false;
        }
        addafter(Blocked)
        {
            field("HISBlocked Since"; Rec."HISBlocked Since")
            {
                Description = 'HIS New';
            }
        }
        addafter("Time Sheet Approver User ID")
        {
            field("HISResponsibility Center"; Rec."HISResponsibility Center")
            {
            }
            field("HISResp. Center Name"; Rec."HISResp. Center Name")
            {
            }
            field("HISJob No."; Rec."HISJob No.")
            {
            }
            field("HISSalesperson/Purchaser Code"; Rec."HISSalesperson/Purchaser Code")
            {
            }
            field("HISE-Mail Salesperson/Purchaser"; Rec."HISE-MailSalesperson/Purchaser")
            {
            }
            field("HISUser ID"; Rec."HISUser ID")
            {
            }
            field("HISUser E-Mail"; Rec."HISUser E-Mail")
            {
            }
            field("HISEmployee No."; Rec."KVSPSAEmployee No.")
            {
            }
            field("HISEmployee Job Title"; Rec."HISEmployee Job Title")
            {
            }
            field("HISAgiles Substitute No."; Rec."HISAgiles Substitute No.")
            {
            }
            field("HISAgiles Substitute Name"; Rec."HISAgiles Substitute Name")
            {
            }
            field("HISRetired Employee"; Rec."HISRetired Employee")
            {
            }
            field("HISSupervisor No."; Rec."HISSupervisor No.")
            {
            }
            field("HISSupervisor Name"; Rec."HISSupervisor Name")
            {
            }
            field("HISOrganizationally respons. Code"; Rec.HISOrganizationallyResponsCode)
            {
            }
            field("HISOrganizationally respons. Name"; Rec.HISOrganizationallyResponsName)
            {
            }

            field("HISGlobal Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                Description = 'KVS New';
            }
            field("HISGlobal Dimension 2 Code"; Rec."Global Dimension 2 Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISRelease Limit Code"; Rec."HISRelease Limit Code")
            {
                Description = 'HIS New';
            }
            field("HISRelease Limit Amount"; Rec."HISRelease Limit Amount")
            {
                Description = 'HIS New';
            }
        }
        addafter("Personal Data")
        {
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';
                Description = 'KVS New';
                field("HISEffort Type Code"; Rec."HISEffort Type Code")
                {
                    Description = 'KVS New';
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
                Caption = 'Equipment Card';
                Image = MaintenanceRegistrations;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    rEq: Record HISEquipment;
                    fEq: Page "HISEquipment Card";
                    txtConfEqNew: Label 'Do you want to create a new Equipment Card for %1 %2?';
                begin
                    // HIS215.DAKO++
                    rEq.SetRange(Type, rEq.Type::Resource);
                    rEq.SetRange("No.", Rec."No.");
                    if not rEq.FindFirst then begin
                        if Confirm(txtConfEqNew, true, rEq.Type::Resource, Rec."No.") then
                            rEq.InsertFromResource(Rec);
                    end else begin
                        fEq.SetTableView(rEq);
                        fEq.RunModal;
                    end;
                    // HIS215.DAKO--
                end;
            }
            action("HISEquipment Responsibility")
            {
                Caption = 'Equipment Responsibility';
                Image = EmployeeAgreement;

                trigger OnAction()
                var
                    fEquipmentList: Page "HISEquipment List";
                    rEquipment: Record HISEquipment;
                begin
                    rEquipment.SetRange(Responsible, Rec."No.");
                    rEquipment.SetFilter(Status_old, '<>%1&<>%2', rEquipment.Status_old::scrapped, rEquipment.Status_old::lost);
                    fEquipmentList.SetTableView(rEquipment);
                    fEquipmentList.RunModal;
                end;
            }
        }
    }

    var
        HISCreateEquipmentQst: Label 'Do you want to create a new Equipment Card for %1 %2?';
}

#pragma implicitwith restore

