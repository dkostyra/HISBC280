pageextension 50011 "HISVendor Card" extends "Vendor Card"
{
    layout
    {
        addafter(Blocked)
        {
            field("HISSanction Check Status"; Rec."HISSanction Check Status")
            {
                ApplicationArea = All;
            }
            field(HISSanctionBlocked; Rec.HISSanctionBlocked)
            {
                ApplicationArea = All;
            }
        }
        addafter(Blocked)
        {
            field("HISNo. of Attributes"; Rec."HISNo. of Attributes")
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
            field(HISCalcNoOfAgreements; CalcNoOfAgreements())
            {
                ApplicationArea = All;
                Caption = 'No. of valid Agreements';
                Editable = false;
                Importance = Additional;

                trigger OnLookup(var Text: Text): Boolean
                var
                    rOutlAgree: Record "HISOutline Agreement";
                    pOutlAgree: Page "HISOutline Agreements";
                begin
                    rOutlAgree.SetRange("Agreement Partner Type", Enum::HISPartnerType::Vendor);
                    rOutlAgree.SetRange("Customer No.", Rec."No.");
                    rOutlAgree.SetFilter("Ending Date", '>%1|%2', WorkDate(), 0D);
                    pOutlAgree.SetTableView(rOutlAgree);
                    pOutlAgree.RunModal();
                end;
            }
        }
        addafter(General)
        {
            field("HISMin. Order Value"; Rec."HISMin. Order Value")
            {
                ApplicationArea = All;
            }
        }
        addafter("Creditor No.")
        {
            field("HISOPP Advice Shipping Type"; Rec."OPP Advice Shipping Type")
            {
                ApplicationArea = All;
            }
        }
        addlast(Receiving)
        {
            field("HISNACE Code"; Rec."HISNACE Code")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter(PayVendor)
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
                    NewAuditManagment.CreateAuditFct(Enum::HISAuditType::Vendor, Rec."No.", Enum::HISAuditDocumentType::Empty, '', '', WorkDate(), '');
                end;
            }
            action("HISAudit Sequence Setup")
            {
                ApplicationArea = All;
                Caption = 'Audit Sequence Setup';
                Image = SetPriorities;

                trigger OnAction()
                var
                    NewAuditManagment: Codeunit "HISNew Audit Management";
                begin
                    NewAuditManagment.CreateSequence(Enum::HISAuditType::Vendor);
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        HISVendorFilter: Codeunit HISVendorFilter;
    begin
        HISVendorFilter.SetVendorFilter(Rec)
    end;

    local procedure CalcNoOfAgreements(): Integer
    var
        OutlineAgreement: Record "HISOutline Agreement";
    begin
        OutlineAgreement.SetRange("Agreement Partner Type", Enum::HISPartnerType::Vendor);
        OutlineAgreement.SetRange("Customer No.", Rec."No.");
        OutlineAgreement.SetFilter("Ending Date", '>%1|%2', WorkDate(), 0D);
        exit(OutlineAgreement.Count);
    end;
}
