pageextension 50036 HISpageextension50036 extends "Resource List"
{
    // #1..6
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     51           New Field Effort Type
    //                                      Fields "Global Dimension 1/2 Code" added
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS354  2021-11-04  DAKO    200060142    New Fields "Blocked", "Blocked since"
    // 002 HIS389  2022-02-07  DAKO    200065501    New page Actions "Equipment Responsibilities","Equipment Card"
    layout
    {
        addafter("Default Deferral Template Code")
        {
            field("HISEffort Type Code"; "Effort Type Code")
            {
                Description = 'KVS New';
            }
            field("HISGlobal Dimension 1 Code"; "Global Dimension 1 Code")
            {
                Description = 'KVS New';
            }
            field("HISGlobal Dimension 2 Code"; "Global Dimension 2 Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field(HISBlocked; Blocked)
            {
                Description = 'HIS New';
            }
            field("HISBlocked Since"; "Blocked Since")
            {
                Description = 'HIS New';
            }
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
    }
    actions
    {
        addafter(Translations)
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
                    rEquipment.SetFilter(Status_old, '<>%1', rEquipment.Status_old::scrapped);
                    fEquipmentList.SetTableView(rEquipment);
                    fEquipmentList.RunModal;
                end;
            }
        }
        addafter("Create Time Sheets")
        {
            action("HISRecord Count")
            {
                Caption = 'Record Count';
                Image = Questionaire;

                trigger OnAction()
                var
                    NoOfRecordsMsg: Label 'No. of Records in Filter %1: %2';
                begin
                    Message(NoOfRecordsMsg, GetFilters, Count);
                end;
            }
        }
    }
}

