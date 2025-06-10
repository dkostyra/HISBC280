pageextension 50265 HISSalesQuotes extends "Sales Quotes"
{
    layout
    {
        addafter("KVSPSA Job No.")
        {
            field("Responsibility Center"; Rec."Responsibility Center")
            { ApplicationArea = All; }
        }
        addafter(Status)
        {
            field("HISFinish Entry"; Rec."HISFinish Entry")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }
}
