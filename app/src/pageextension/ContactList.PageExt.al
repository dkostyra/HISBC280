pageextension 50110 "HISContact List" extends "Contact List"
{
    layout
    {
        addafter("Parental Consent Received")
        {
            field(HISSystemCreatedBy; UserManagement.GetUserByID(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created By';
            }
            field(HISSystemCreatedAt; Rec.SystemCreatedAt)
            {
                ApplicationArea = All;
                Caption = 'Created On';
            }
            field(HISBlocked; Rec.HISBlocked)
            {
                ApplicationArea = All;
            }
            field(HISKVSKBAEMailAllowed; Rec.KVSKBAEMailAllowed)
            {
                ApplicationArea = All;
            }
            field("HISNo. of Job Responsibilities"; Rec."No. of Job Responsibilities")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Industry Groups"; Rec."No. of Industry Groups")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Business Relations"; Rec."No. of Business Relations")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Mailing Groups"; Rec."No. of Mailing Groups")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Interactions"; Rec."No. of Interactions")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISKVSKBANoofPurchaseQuotes; Rec.KVSKBANoofPurchaseQuotes)
            {
                ApplicationArea = All;
            }
            field("HISNo. of Arch. Purch. Quotes"; Rec."HISNo. of Arch. Purch. Quotes")
            {
                ApplicationArea = All;
            }
            field("HISNo. of Awards"; Rec."HISNo. of Awards")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISLast Job Date Purchase"; Rec."HISLast Job Date Purchase")
            {
                ApplicationArea = All;
            }
            field("HISLast Purchase Invoice No."; Rec."HISLast Purchase Invoice No.")
            {
                ApplicationArea = All;
            }
            field("HISLast Job No. Purchase"; GlobalLastJobNo)
            {
                ApplicationArea = All;
                Caption = 'Last Job No. Purchase';
                Editable = false;
                TableRelation = Job;
            }
            field("HISLast Job Descr. Purchase"; GlobalLastJobDescription)
            {
                ApplicationArea = All;
                Caption = 'Last Job Descr. Purchase';
                Editable = false;
            }
            field("HISLast Job No. Sales"; Rec."HISLast Job No. Sales")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISLast Job Name Sales"; Rec."HISLast Job Name Sales")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Arch. Sales Quotes"; Rec."HISNo. of Arch. Sales Quotes")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISAudit Result"; Rec."HISAudit Result")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
    actions
    {
        addafter("Launch &Web Source")
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;

                trigger OnAction()
                var
                    NewAuditManagment: Codeunit "HISNew Audit Management";
                begin
                    NewAuditManagment.CreateAuditFct(Enum::HISAuditType::Contact, Rec."No.", Enum::HISAuditDocumentType::Empty /**/, '', '', 0D, '');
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
        GlobalLastJobNo: Code[20];
        GlobalLastJobDescription: Text[100];

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields("HISLast Purchase Invoice No.");
        GlobalLastJobNo := GetLastJobNoPurch();
        GlobalLastJobDescription := GetJobDescription();
    end;

    local procedure GetJobDescription(): Text[100]
    var
        Job: Record Job;
    begin
        if GlobalLastJobNo = '' then
            exit('');

        if not Job.Get(GlobalLastJobNo) then
            exit('');

        exit(Job.Description)
    end;

    local procedure GetLastJobNoPurch(): Code[20]
    var
        PurchaseInvoice: Record "Purch. Inv. Header";
    begin
        if Rec."HISLast Purchase Invoice No." = '' then
            exit('');

        if not PurchaseInvoice.Get(Rec."HISLast Purchase Invoice No.") then
            exit('');

        exit(PurchaseInvoice."KVSPSAJob No.")
    end;
}
