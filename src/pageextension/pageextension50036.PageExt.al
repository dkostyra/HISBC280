#pragma implicitwith disable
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
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISGlobal Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISGlobal Dimension 2 Code"; Rec."Global Dimension 2 Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
            field(HISBlocked; Rec.Blocked)
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISBlocked Since"; Rec."HISBlocked Since")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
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
        }
    }
    actions
    {
        addafter("&Resource")
        {
            action("HISEquipment Card")
            {
                ApplicationArea = All;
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
                    if not rEq.FindFirst() then begin
                        if Confirm(txtConfEqNew, true, rEq.Type::Resource, Rec."No.") then
                            rEq.InsertFromResource(Rec);
                    end else begin
                        fEq.SetTableView(rEq);
                        fEq.RunModal();
                    end;
                    // HIS215.DAKO--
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
                    rEquipment.SetFilter(Status_old, '<>%1', rEquipment.Status_old::scrapped);
                    fEquipmentList.SetTableView(rEquipment);
                    fEquipmentList.RunModal();
                end;
            }
        }
        addafter("Create Time Sheets")
        {
            action("HISRecord Count")
            {
                ApplicationArea = All;
                Caption = 'Record Count';
                Image = Questionaire;

                trigger OnAction()
                var
                    NoOfRecordsMsg: Label 'No. of Records in Filter %1: %2';
                begin
                    Message(NoOfRecordsMsg, Rec.GetFilters, Rec.Count);
                end;
            }
        }
    }
}

#pragma implicitwith restore
