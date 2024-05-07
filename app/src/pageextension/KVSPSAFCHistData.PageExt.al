#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
pageextension 50236 HISKVSPSAFCHistData extends "KVSPSAFC Hist. Data"
{
    layout
    {
        addafter(PSPVersionNo)
        {
            field("HISBudget Line No."; Rec."HISBudget Line No.")
            {
                ApplicationArea = All;
            }
        }
        addlast(RepeaterControl)
        {
            field("HISJob Forecast Line No."; Rec."Job Forecast Line No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
    actions
    {
        addlast(Navigation)
        {
            action(HISJobLedgerEntryAdd)
            {
                ApplicationArea = All;
                Caption = 'Forecast Historical Addition Data';
                Image = AdjustEntries;
                RunObject = page HISFCHistoricalAdditionData;
                RunPageLink = EntryNo = field("Entry No.");
            }
        }
    }
}
#pragma warning disable AL0432 // TODO: - // ToDo : Forecast