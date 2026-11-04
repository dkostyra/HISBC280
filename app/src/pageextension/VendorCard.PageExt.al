pageextension 50011 "HISVendor Card" extends "Vendor Card"
{
    layout
    {
        addafter(Blocked)
        {
            field("HISSanction Check Status"; Rec."HISSanction Check Status") { ApplicationArea = All; }
            field(HISSanctionBlocked; Rec.HISSanctionBlocked) { ApplicationArea = All; }
        }
        addafter(Blocked)
        {
            field("HISNo. of Attributes"; Rec."HISNo. of Attributes") { ApplicationArea = All; }
            field(HISCalcNoOfAgreements; CalcNoOfAgreements())
            {
                ApplicationArea = All;
                Caption = 'No. of valid Agreements';
                Editable = false;
                Importance = Additional;

                trigger OnAssistEdit()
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
            field("HISMin. Order Value"; Rec."HISMin. Order Value") { ApplicationArea = All; }
        }
        addafter("Creditor No.")
        {
            field("HISOPP Advice Shipping Type"; Rec."OPP Advice Shipping Type") { ApplicationArea = All; }
        }

        addlast(content)
        {
            group(HISRegistrations)
            {
                Caption = 'Registrations';
                field("HISNACE Code"; Rec."HISNACE Code") { ApplicationArea = All; }
                field("HISCommercial Register No."; Rec."HISCommercial Register No.") { ApplicationArea = All; }
                field("HISWEE Registration No. DE"; Rec."HISWEE Registration No. DE") { ApplicationArea = All; }
                field("HISBattery Registration No. DE"; Rec."HISBattery Registration No. DE") { ApplicationArea = All; }
            }
            group("Hörmann Audit")
            {
                Caption = 'Hörmann Audit';
                field("HISstrategically relevant"; Rec."HISstrategically relevant") { ApplicationArea = all; }
                field("HISSkip Audit"; Rec."HISSkip Audit") { ApplicationArea = all; }
                field("HISAudit Result"; Rec."HISAudit Result") { ApplicationArea = All; }
                field("HISAverage School Grade"; Rec."HISAverage School Grade") { ApplicationArea = All; }
                field("HISOptional Audit Result"; Rec."HISOptional Audit Result") { ApplicationArea = All; }
                field(HISHisOptionalAuditValue; OptionalAuditValue)
                {
                    ApplicationArea = All;
                    Caption = 'Optional Audit Value';
                }
            }
        }
    }
    actions
    {
        addafter(PayVendor)
        {
            action(HISNewAudit)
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
            action(HISAuditSequenceSetup)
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

    trigger OnAfterGetRecord()
    begin
        OptionalAuditValue := rec.GetOptionalAuditValue();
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

    var
        OptionalAuditValue: Decimal;
}
