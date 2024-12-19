reportextension 50004 HISKVSKBASalesQuote extends KVSKBASalesQuote
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
                if PrintListOfTotals then
                    SingleInstanceMgt.SetPrintListOfTotals(true);
            end;
        }
    }

    requestpage
    {
        layout
        {
            addlast(Options)
            {
                field(PrintListOfTotals; PrintListOfTotals)
                {
                    ApplicationArea = All;
                    Caption = 'Print List Of Totals', Comment = 'Titelzusammenstellung andrucken';
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalPrintListOfTotalsVisible;
                }
            }
        }
        trigger OnOpenPage()
        var
            SalesSetup: Record "Sales & Receivables Setup";
        begin
            SalesSetup.Get();
            GlobalPrintListOfTotalsVisible := SalesSetup."HISShow Proforma Caption Bool";
        end;
    }

    trigger OnPostReport()
    begin
        SingleInstanceMgt.SetPrintListOfTotals(false);
    end;

    var
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        PrintListOfTotals: Boolean;
        GlobalPrintListOfTotalsVisible: Boolean;
}