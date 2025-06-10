pageextension 50290 HISSalesQuote extends "Sales Quote"
{
    layout
    {
        addafter(Status)
        {
            field("HISFinish Entry"; Rec."HISFinish Entry")
            {
                Editable = FinishEntryEditable;
                ApplicationArea = all;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        FinishEntryEditable := Rec.Status = enum::"Sales Document Status"::Open;

    end;

    var
        FinishEntryEditable: Boolean;
}
