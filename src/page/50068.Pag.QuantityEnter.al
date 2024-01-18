page 50068 "HISQuantity Enter"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Quantity Enter';

    layout
    {
        area(content)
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

    actions
    {
    }

    var
        QtyToCreate: Decimal;
        InputText: Text[250];
        txtInputText: Label 'Please enter a Quantity';

    internal procedure SetQuantity(pQuantity: Decimal; pInputText: Text[250])
    begin
        QtyToCreate := pQuantity;
        InputText := pInputText;
        if InputText = '' then
            InputText := txtInputText;
    end;

    internal procedure GetQuantity(): Decimal
    begin
        exit(QtyToCreate);
    end;
}

