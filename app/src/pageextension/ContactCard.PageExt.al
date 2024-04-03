pageextension 50109 "HISContact Card" extends "Contact Card"
{

    layout
    {

        addlast(General)
        {
            field(HISBlocked; Rec.HISBlocked)
            {
                ApplicationArea = All;
            }
            field(HISSystemCreatedBy; UserManagement.GetUserByID(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created By';
            }
            field(HISSystemCreatedAt; Rec.SystemCreatedAt)
            {
                Caption = 'Created On';
                ApplicationArea = All;
            }
        }
        addlast(content)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;
                field("HISNo. of Arch. Purch. Quotes"; Rec."HISNo. of Arch. Purch. Quotes")
                {
                    ApplicationArea = All;
                }
                field("HISNo. of Awards"; Rec."HISNo. of Awards")
                {
                    ApplicationArea = All;
                }
                field("HISLast Job No. Sales"; Rec."HISLast Job No. Sales")
                {
                    ApplicationArea = All;
                }
                field("HISLast Job Name Sales"; Rec."HISLast Job Name Sales")
                {
                    ApplicationArea = All;
                }
                field("HISLast Job No. Purchase"; Rec."HISLast Job Date Purchase")
                {
                    ApplicationArea = All;
                }
                field("HISLast Job Name Purchase"; Rec."HISLast Date Purchase")
                {
                    ApplicationArea = All;
                }
                field("HISNo. of Arch. Sales Quotes"; Rec."HISNo. of Arch. Sales Quotes")
                {
                    ApplicationArea = All;
                }
                field("HISAudit Result"; Rec."HISAudit Result")
                {
                    ApplicationArea = All;
                }
                field("HISOptional Audit Result"; Rec."HISOptional Audit Result")
                {
                    ApplicationArea = All;
                }
                field("HISLast opt. Audit No."; Rec."HISLast opt. Audit No.")
                {
                    ApplicationArea = All;
                }
                field("HISLast opt. Audit Result"; Rec."HISLast opt. Audit Result")
                {
                    ApplicationArea = All;
                }
            }
        }
        addbefore("Profile Questionnaire")
        {
            part("HISContactIndustryGroupSub"; "HISContact Industry Group Sub")
            {
                ApplicationArea = All;
                Caption = 'Industry Groups';
                Enabled = Rec.Type = Enum::"Contact Type"::company;
                Visible = Rec.Type = Enum::"Contact Type"::company;
                SubPageLink = "Contact No." = field("No.");
            }
        }
    }
    actions
    {
        addafter("Print Cover &Sheet")
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;

                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin
                    AuditMgt.CreateAudit(enum::HISAuditTypes::Contact, Rec."No.", Enum::HISAuditDocumentTypes::Empty, '', '', WorkDate(), '');
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;

    var
        UserManagement: Codeunit HISUserManagement;
}

