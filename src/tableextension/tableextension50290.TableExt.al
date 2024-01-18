tableextension 50290 HIStableextension50290 extends "CRK Day Table"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     0217         New Fields:
    //                                       - "Lodging fixe rate"
    //                                       - "Lodging fix rate taxable"
    //                                       - "Lodging fix rate taxed"
    fields
    {


        //Unsupported feature: Code Modification on ""Cost Hotel"(Field 4).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TESetup.Get;
        TETravel.Get("Account No","Part Account No");
        if Number = 1 then
        #4..22
          Error(Errortext);
        if "Flat Rate Accomodation" and  ("Cost Hotel" <> 0) then
            Error(Text003);
        CalculateBetragMW;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25
        HotelandMealsHooks.CalculateBetragMW(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on ""Cost Breakfast"(Field 5).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if ("Cost Breakfast" <> 0) and  "Flat Rate Accomodation" then
            Error(Text003);

        #4..6
          if "Type Breakfast" <> "Type Breakfast"::" " then
            Breakfast := true;
        end;
        CalculateBetragMW;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..9
        HotelandMealsHooks.CalculateBetragMW(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on "Currency(Field 14).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if ((Currency <> '') and ("Currency Rate" = 1)) or
          ((Currency <> xRec.Currency) and (Currency <> ''))  then begin
          "Currency Rate" := CurrExchRate.ExchangeRate(Day,Currency);
        #4..24
        TELine.CheckMaximumAmount(TETravel."Departure Date",TETravel."Expenses Group",TETravel."Country Code",VoucherType,Errortext);
        if Errortext <> '' then
          Error(Errortext);
        CalculateBetragMW;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..27
        HotelandMealsHooks.CalculateBetragMW(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on ""Currency Rate"(Field 15).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalculateBetragMW;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        HotelandMealsHooks.CalculateBetragMW(Rec);
        */
        //end;


        //Unsupported feature: Code Insertion on "OtherCosts1(Field 40)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        HotelandMealsHooks.CalculateBetragMW(Rec);
        */
        //end;


        //Unsupported feature: Code Insertion on "OtherCosts2(Field 41)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        HotelandMealsHooks.CalculateBetragMW(Rec);
        */
        //end;


        //Unsupported feature: Code Insertion on "OtherCosts3(Field 42)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        HotelandMealsHooks.CalculateBetragMW(Rec);
        */
        //end;
        field(50000; "HISLodging fix rate"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lodging fix rate Freileitung';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50001; "HISLodging fix rate taxable"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lodging fix rate taxable Freileitung';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50002; "HISLodging fix rate taxed"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lodging fix rate taxed Freileitung';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
    }

    var
        HotelandMealsHooks: Codeunit "CRK Hotel and Meals Hooks";
}

