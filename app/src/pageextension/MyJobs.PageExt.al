pageextension 50157 "HISMyJobs" extends "My Jobs"
{
    layout
    {
        addafter("Exclude from Business Chart")
        {
            field(HISQuoteValue; GetQuoteValue())
            {
                ApplicationArea = All;
                AutoFormatExpression = '';
                AutoFormatType = 1;
                Caption = 'Quote Value (LCY)';
                Editable = false;
            }
        }
    }

    local procedure GetQuoteValue(): Decimal
    var
        Job: Record Job;
    begin
        if not Job.Get(Rec."Job No.") then
            exit(0);
        exit(Job."HISQuote Value (LCY)");
    end;
}
