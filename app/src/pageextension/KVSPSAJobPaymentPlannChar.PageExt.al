pageextension 50190 HISKVSPSAJobPaymPlanningChart extends KVSPSAJobPaymentPlanningChart
{
    layout
    {
        addlast(FactBoxes)
        {
            part(KVSDMSDocuments; KVSDMSDocumentsFactbox)
            {
                ApplicationArea = All;
            }

        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."HISDescription 2")
            {
                ApplicationArea = All;
            }
        }
        addafter(WorkPackageCode)
        {
            field("HISG/L Account No."; Rec."HISG/L Account No.")
            {
                ApplicationArea = All;
            }
            field("HISCustomer Reference No."; Rec."HISCustomer Reference No.")
            {
                ApplicationArea = All;
            }
            field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.")
            {
                ApplicationArea = All;
            }
            field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
            {
                ApplicationArea = All;
            }
            field("HISDate of Invoice"; Rec."HISDate of Invoice")
            {
                ApplicationArea = All;
            }
            field("HISMilestone Date"; Rec."HISMilestone Date")
            {
                ApplicationArea = All;
            }
            field("HISMilestone UserID"; Rec."HISMilestone UserID")
            {
                ApplicationArea = All;
            }
            field("HISPosting Date"; Rec."HISPosting Date")
            {
                ApplicationArea = All;
            }
            field("HISPurch. Inv. Posting Date"; Rec."HISPurch. Inv. Posting Date")
            {
                ApplicationArea = All;
            }
            field("HISPurchase Remaining Amount"; Rec."HISPurchase Remaining Amount")
            {
                ApplicationArea = All;
            }
            field("HISRemaining Amount"; Rec."HISRemaining Amount")
            {
                ApplicationArea = All;
            }
        }
    }
    trigger OnAfterGetCurrRecord()
    var
    begin
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);
    end;


}