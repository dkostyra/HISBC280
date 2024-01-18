pageextension 50323 HISpageextension50323 extends "CRK Entertainment"
{
    Caption = 'TE-Entertainment';

    //Unsupported feature: Property Insertion (InsertAllowed) on ""CRK Entertainment"(Page 5050351)".

    layout
    {
        modify("Date of Entertainment")
        {
            ApplicationArea = ALL;
        }
        modify("Reason of Entertainment")
        {
            ApplicationArea = ALL;
        }
        modify("Place Of Entertainment")
        {
            ApplicationArea = ALL;
        }
        modify(Control1113400004)
        {
            ApplicationArea = ALL;
        }
        addafter("Place Of Entertainment")
        {
            field(HISAmountLCY; AmountLCY)
            {
                ApplicationArea = ALL;
                Caption = 'Amount (LCY)';
                DecimalPlaces = 2 : 2;
                Editable = false;
            }
            field(HISAmount; Amount)
            {
                ApplicationArea = ALL;
                Caption = 'Amount';
                DecimalPlaces = 2 : 2;
                Editable = false;
            }
            field(HISCurrency; Currency)
            {
                ApplicationArea = ALL;
                Caption = 'Currency code';
                Editable = false;
            }
        }
    }

    var
        OtherTableHooks: Codeunit "CRK Other Table Hooks";
        AmountLCY: Decimal;
        Amount: Decimal;
        Currency: Code[10];


        //Unsupported feature: Code Insertion on "OnOpenPage".

        //trigger OnOpenPage()
        //begin
        /*
        CurrPage.Editable := "Table ID" <> DATABASE::"CRK Posted Part Account Line";
        OtherTableHooks.GetEntertainmentAmounts(Rec,AmountLCY,Amount,Currency);
        */
        //end;
}

