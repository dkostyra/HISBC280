pageextension 50310 HISpageextension50310 extends "CRK Hotel and Meals"
{
    layout
    {

        //Unsupported feature: Property Insertion (DecimalPlaces) on ""Currency Rate"(Control 1113400004)".


        //Unsupported feature: Code Insertion on ""Cost Hotel"(Control 7)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        CurrPage.Update();
        */
        //end;


        //Unsupported feature: Code Insertion on ""Cost Breakfast"(Control 1000000002)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        CurrPage.Update();
        */
        //end;


        //Unsupported feature: Code Insertion on "OtherCosts1(Control 1113400040)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        CurrPage.Update();
        */
        //end;


        //Unsupported feature: Code Insertion on "OtherCosts2(Control 1113400041)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        CurrPage.Update();
        */
        //end;


        //Unsupported feature: Code Insertion on "OtherCosts3(Control 1113400038)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        CurrPage.Update();
        */
        //end;
        addfirst(factboxes)
        {
            part("Hotel and Meals VAT"; "CRK Day Table FactBox")
            {
                ApplicationArea = All;
                Caption = 'Hotel and Meals VAT';
                SubPageLink = "Account No" = FIELD ("Account No"),
                              "Part Account No" = FIELD ("Part Account No"),
                              Number = FIELD (Number);
            }
            systempart(Control1113400039; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1113400005; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}

