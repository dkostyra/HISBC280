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
            field("HISBlocked Since"; "Blocked Since")
            {
                Description = 'HIS New';
            }
        }
        addafter("Time Sheet Approver User ID")
        {
            field("HISResponsibility Center"; "Responsibility Center")
            {
            }
            field("HISResp. Center Name"; "Resp. Center Name")
            {
            }
            field("HISJob No."; "Job No.")
            {
            }
            field("HISSalesperson/Purchaser Code"; "Salesperson/Purchaser Code")
            {
            }
            field("HISE-Mail Salesperson/Purchaser"; "E-Mail Salesperson/Purchaser")
            {
            }
            field("HISUser ID"; "User ID")
            {
            }
            field("HISUser E-Mail"; "User E-Mail")
            {
            }
            field("HISEmployee No."; "Employee No.")
            {
            }
            field("HISEmployee Job Title"; "Employee Job Title")
            {
            }
            field("HISAgiles Substitute No."; "Agiles Substitute No.")
            {
            }
            field("HISAgiles Substitute Name"; "Agiles Substitute Name")
            {
            }
            field("HISRetired Employee"; "Retired Employee")
            {
            }
            field("HISSupervisor No."; "Supervisor No.")
            {
            }
            field("HISSupervisor Name"; "Supervisor Name")
            {
            }
            field("HISOrganizationally respons. Code"; "Organizationally respons. Code")
            {
            }
            field("HISOrganizationally respons. Name"; "Organizationally respons. Name")
            {
            }
        }
        addafter("Product Comm. Grp. Code")
        {
            field("HISGlobal Dimension 1 Code"; "Global Dimension 1 Code")
            {
                Description = 'KVS New';
            }
            field("HISGlobal Dimension 2 Code"; "Global Dimension 2 Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISRelease Limit Code"; "HISRelease Limit Code")
            {
                Description = 'HIS New';
            }
            field("HISRelease Limit Amount"; "HISRelease Limit Amount")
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
                field("HISEffort Type Code"; "Effort Type Code")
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
                    rEq.SetRange("No.", "No.");
                    if not rEq.FindFirst then begin
                        if Confirm(txtConfEqNew, true, rEq.Type::Resource, "No.") then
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
                    rEquipment.SetRange(Responsible, "No.");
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

