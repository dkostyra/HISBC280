page 50802 "HISOutline Agreement Card"
{
    ApplicationArea = All;
    Caption = 'Outline Agreement Card';
    UsageCategory = Documents;
    SourceTable = "HISOutline Agreement";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(No; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(AgreementPartnerType; Rec."Agreement Partner Type") { }
                field(CustomerNo; Rec."Customer No.") { }
                field(CustomerName; Rec."Customer Name")
                {
                    Caption = 'Partner Name';
                    Importance = Additional;
                }
            }
            group(ExternalDocumentNos)
            {
                Caption = 'External Document Nos.';
                field(AZNo; Rec."AZ No.") { }
                field(BMNo; Rec."BM No.") { }
            }
            group("Contract Details")
            {
                Caption = 'Contract Details';
                field(BudgetVolume; Rec."Budget Volume") { }
                field(CurrencyCode; Rec."Currency Code")
                {
                    Importance = Additional;
                }
                field(MaxBonusPerc; Rec."Max. Bonus %") { }
                field(EndingDate; Rec."Ending Date") { }
            }
            group(Usage)
            {
                Caption = 'Usage';
                field(TotalStockLCY; Rec."Total Stock (LCY)")
                {
                    ToolTip = 'Actually in Jobs (Level PSPLine) planned outline agreement performance';
                }
                field(TotalStockLCYInvoicedLCY; Rec."Total Stock (LCY)" - Rec."Invoiced (LCY)")
                {
                    Caption = 'Open Stock (LCY)';
                    ToolTip = 'Total Stock Minus Invoiced Value';
                }
                field(AccrualsLCY; Rec."Accruals (LCY)")
                {
                    ToolTip = 'Bereits auf Projekte getätigte Rückstellungsbuchungen für Bonuszahlungen, die bzgl. dieses Rahmenvertrags zu erwarten sind';
                }
                field(InvoicedLCY; Rec."Invoiced (LCY)")
                {
                    ToolTip = 'Bereits fakturierte Rahmenvertragsrelevante Projektleistungen';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                Visible = false;
            }
            systempart(Notes; Notes) { }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetWorkPackageFilter();
    end;
}
