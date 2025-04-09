reportextension 50003 HISKVSKBASalesProformaInvoice extends KVSKBASalesProformainvoice
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
                SingleInstanceMgt.SetPrintInvoicedPositionsOnly(PrintInvoicedPositionsOnly);
                SingleInstanceMgt.SetQuantityType(GlobalQuantityType);
                if not PrintStandardCaption then
                    SingleInstanceMgt.SetPrintCustomCaption(true);
            end;
        }
    }

    requestpage
    {
        layout
        {
            addlast(Options)
            {
                field(PrintInvoicedPositionsOnlyField; PrintInvoicedPositionsOnly)
                {
                    ApplicationArea = All;
                    Caption = 'Print invoiced positions only', Comment = 'Nur abgerechnete Positionen andrucken';
                    ToolTip = ' ', Locked = true;
                }
                field(PrintStandardCaption; PrintStandardCaption)
                {
                    ApplicationArea = All;
                    Caption = 'Print Standard Caption', Comment = 'Standard Caption andrucken';
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalPrintStandardCaptionVisible;
                }
            }
        }

        trigger OnOpenPage()
        var
            SalesSetup: Record "Sales & Receivables Setup";
        begin
            SalesSetup.Get();
            GlobalPrintStandardCaptionVisible := SalesSetup."HISShow Proforma Caption Bool";
        end;
    }

    trigger OnPostReport()
    begin
        SingleInstanceMgt.SetPrintInvoicedPositionsOnly(false);
        SingleInstanceMgt.SetPrintCustomCaption(false);
    end;

    var
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        PrintInvoicedPositionsOnly: Boolean;
        PrintStandardCaption: Boolean;
        GlobalPrintStandardCaptionVisible: Boolean;
}