reportextension 50003 HISKVSKBASalesProformaInvoice extends KVSKBASalesProformainvoice
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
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
        SingleInstanceMgt.SetPrintCustomCaption(false);
    end;

    var
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        PrintStandardCaption: Boolean;
        GlobalPrintStandardCaptionVisible: Boolean;
}