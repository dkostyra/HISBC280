page 50068 "HISQuantity Enter"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Quantity Enter';

    layout
    {
        area(Content)
        {
            field(InputText; InputText)
            {
                Editable = false;
                ShowCaption = false;
            }
            field(QtyToCreate; QtyToCreate)
            {
                ShowCaption = false;
            }
        }
    }

    var
        QtyToCreate: Decimal;
        InputLabel: Label 'Please enter a Quantity';
        InputText: Text[250];

    internal procedure GetQuantity(): Decimal
    begin
        exit(QtyToCreate);
    end;

    internal procedure SetQuantity(pQuantity: Decimal; pInputText: Text[250])
    begin
        QtyToCreate := pQuantity;
        InputText := pInputText;
        if InputText = '' then
            InputText := InputLabel;
    end;
}
