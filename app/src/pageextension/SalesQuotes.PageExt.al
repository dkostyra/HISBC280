pageextension 50265 HISSalesQuotes extends "Sales Quotes"
{
    layout
    {
        addafter("KVSPSA Job No.")
        {
            field("Responsibility Center"; Rec."Responsibility Center")
            { ApplicationArea = All; }
        }
    }
}
