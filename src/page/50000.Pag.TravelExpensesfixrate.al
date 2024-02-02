#pragma implicitwith disable
page 50000 "HISTravel Expenses fix rate"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-30  stw     217          Copied from Page 5050298
    //                         0217         Logic added to optimize fix rate
    // 001 2023-04-17  YZH     HOER46-21    use differen rate for "Arrival Date", "Departure Date" and "during the travel"

    Caption = 'Travel Expenses fix rate Freileitung';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPlus;
    SourceTable = "CRK Day Table";
    SourceTableView = SORTING(Number, "Account No", "Part Account No");

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Day; Rec.Day)
                {
                    Caption = 'Day';
                    Editable = false;
                }
                field("Flat Rate Accomodation"; Rec."Flat Rate Accomodation")
                {
                    Caption = 'Private Übernachtung';
                    Editable = FlatRateEditable;

                    trigger OnValidate()
                    begin
                        if Rec.Number = 1 then
                            if FlatRate then
                                Error(Text001);
                    end;
                }
                field("HISLodging fix rate"; Rec."HISLodging fix rate") { }
                field("HISLodging fix rate taxable"; Rec."HISLodging fix rate taxable") { }
                field("HISLodging fix rate taxed"; Rec."HISLodging fix rate taxed") { }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Flat rate Accommodation Allocate")
                {
                    Caption = '&Flat rate Accommodation Allocate';
                    Image = AddToHome;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        TESetup.Get;
                        if Rec.FindFirst then
                            repeat
                                if Rec.Number <> 1 then begin
                                    Rec.Validate("Flat Rate Accomodation", true);
                                    Rec.Modify;
                                end;
                            until Rec.Next = 0;
                    end;
                }
                action("Form &empty")
                {
                    Caption = 'Form &empty';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if Rec.FindFirst then
                            repeat
                                Rec."Cost Hotel" := 0;
                                Rec."Cost Breakfast" := 0;
                                Rec."Type Breakfast" := Rec."Type Breakfast"::" ";
                                Rec.Breakfast := false;
                                Rec."Type Dinner" := Rec."Type Dinner"::" ";
                                Rec.Dinner := false;
                                Rec."Type Lunch" := Rec."Type Lunch"::" ";
                                Rec.Lunch := false;
                                Rec."Flat Rate Accomodation" := false;
                                Rec."Hotel Description" := '';
                                Rec.Currency := '';
                                Rec."Currency Rate" := 1;
                                Rec.Modify;
                            until Rec.Next = 0;
                    end;
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';
                    Visible = true;

                    trigger OnAction()
                    begin
                        //This functionality was copied from page #5050290. Unsupported part was commented. Please check it.
                        /*CurrPage.subformcontroltetravel.FORM.*/
                        Rec.ShowDimensions;

                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        //c/szi/01.10.2018 Start
        SetfieldstoEditable();
        //c/szi/01.10.2018 Stop

        Rec.ShowShortcutDimCode(Shortcutdimcode);
    end;

    trigger OnClosePage()
    begin
        //Abspeichern;
    end;

    trigger OnOpenPage()
    begin
        //NoAlt := 0;
        //Berechnung(FALSE);

        //IF Rec.FINDFIRST THEN
        //  Berechnung(FALSE);

        //ChangeLog ID CRK6.12.140.17 -- START
        TESetup.Get;
        Clear(WithBreakTableLine);
        Clear(LunchTableLine);
        Clear(DinnerTableLine);
        Clear(BreakfastAmountTableLine);
        TESetup.TestField("Voucher Type PIK Breakfast");
        TESetup.TestField("Voucher Type PIK Lunch");
        TESetup.TestField("Voucher Type PIK Dinner");
        TESetup.TestField("Voucher Type Hotel w/o Breakf.");
        TESetup.TestField("Voucher Type Hotel w. Breakf.");
        TESetup.TestField("Voucher Type Htl. w. Brkf. abr");
        TESetup.TestField("VoucherType Htl. w/o Brkf. ab.");
        TESetup.TestField("Voucher Type Breakfast Amount");
        //Standard sollte Wizard Meals Tickmark sein => Mahlzeiten Eingabe mit Häkchen
        //Im Spaltenlayout sieht man alle felder
        if TESetup."Wizard Meals Tickmark" then begin
            MealTickmark := true;
        end else begin
            MealTickmark := false;
        end;
        //ChangeLog ID CRK6.12.140.17 -- STOP
    end;

    var
        TEDay: Record "CRK Day Table";
        TELine: Record "CRK Part Account Line";
        TELine3: Record "CRK Part Account Line";
        TETravelType: Record "CRK Travel Type";
        TETravel: Record "CRK Part Account";
        TESetup: Record "CRK Setup";
        TECountry: Record "CRK Country";
        TEVouchtype: Record "CRK Voucher Type";
        TEPartTravel: Record "CRK Splitting";
        CurrExchRate: Record "Currency Exchange Rate";
        TEAccount: Record "CRK Account";
        No1: Integer;
        NoAlt: Integer;
        No1Copy: Integer;
        FromDate: Date;
        UntilDate: Date;
        RNo: Integer;
        RANo: Code[20];
        ABrNo: Code[20];
        TextTable: array[150] of Text[50];
        TextInput: Text[50];
        BreakfastTable: array[150] of Option " ",Sachbezug,Pauschalabzug,Komplettabzug;
        DinnerTable: array[150] of Option " ",Sachbezug,Pauschalabzug;
        LunchTable: array[150] of Option " ",Sachbezug,Pauschalabzug;
        FlatTable: array[150] of Boolean;
        FlatRate: Boolean;
        DayTable: array[150] of Date;
        DinnerTableLine: array[150] of Integer;
        LunchTableLine: array[150] of Integer;
        LastLine: Integer;
        "No.": Integer;
        Boarding: Decimal;
        BreakfastAmount: Decimal;
        WithBreakfast: Option " ",Sachbezug,Pauschalabzug,Komplettabzug;
        BoardingTable: array[150] of Decimal;
        BreakfastAmountTable: array[150] of Decimal;
        WithBreakfastTable: array[150] of Option " ",Sachbezug,Pauschalabzug,Komplettabzug;
        BoardingTableLine: array[150] of Integer;
        BreakfastAmountTableLine: array[150] of Integer;
        WithBreakTableLine: array[150] of Integer;
        CurrencyCode: Code[10];
        CurrencyFactor: Decimal;
        CurrencyFactorTable: array[150] of Decimal;
        PayedBy: Option Privat,Arbeitgeber,"Kreditkarte 1","Kreditkarte 2";
        CurrencyCodeTable: array[150] of Code[10];
        "Vouch No.": Text[20];
        PayedByTable: array[150] of Option Privat,Arbeitgeber,"Kreditkarte 1","Kreditkarte 2";
        Text001: Label 'Please insert costs for lodging starting with the second day. Otherwise you cannot allocate the breakfast costs.';
        Text002: Label 'You entered in voucher type %1 valid in %2 the quantity %3.\';
        Text003: Label 'It is not allowed to insert a flat rate for lodging and also costs for accomodation.';
        Text004: Label 'In case of confirmation the quantity will be reduced to 1';
        Text005: Label 'Process terminated';
        Errortext: Text[80];
        Text006: Label 'You have inserted more than one amount. The rest will be overwritten.';
        Flatrate2: Boolean;
        FlatRate2Table: array[150] of Boolean;
        DailyKM: Boolean;
        DailyKMTable: array[150] of Boolean;
        Abzug: Option " ",Sachbezug,"Pauschale Versteuerung",Komplettabzug;
        DefaultBreakfast: Option " ",Sachbezug,"Pauschale Versteuerung",Komplettabzug;
        DefaultBreakfastAB: Option " ",Sachbezug,"Pauschale Versteuerung",Komplettabzug;
        SDay: Date;

        DinnerVisible: Boolean;

        LunchVisible: Boolean;

        "Type BreakfastVisible": Boolean;

        "Type DinnerVisible": Boolean;

        "Type LunchVisible": Boolean;
        ChangeExchangeRate: Page "Change Exchange Rate";
        MealTickmark: Boolean;
        Text007: Label 'Percentage Breakfast';
        Text008: Label 'Breakfast complete';
        Text009: Label 'Boarding Flatrate combined with breakfast is impossible';
        i: Integer;
        Shortcutdimcode: array[8] of Code[20];
        "----------------": Integer;
        CostBreakfastEditable: Boolean;
        TypeBreakfastEditable: Boolean;
        BreakfastEditable: Boolean;
        FlatRateEditable: Boolean;
        CostHotelEditable: Boolean;
        HotelDescriptionEditable: Boolean;

    internal procedure Parameter(Date1: Date; Date2: Date; AccountNo: Code[20]; TravelNo: Integer; TravelType: Code[20])
    begin

        FromDate := Date1;
        UntilDate := Date2;
        ABrNo := AccountNo;
        RNo := TravelNo;
        RANo := TravelType;
    end;

    internal procedure Berechnung(Wizard: Boolean)
    begin
        Frühstücksabzugberechnen;
        if (UntilDate <> 0D) and (FromDate <> 0D) then
            No1 := UntilDate - FromDate + 1
        else
            No1 := 0;
        Abzug := Abzug::Sachbezug;
        //IF NOT Wizard THEN BEGIN
        if ABrNo <> '' then begin

            TEDay.Reset;
            TEDay.SetRange("Account No", ABrNo);
            TEDay.SetRange("Part Account No", RNo);
            Rec.SetRange("Account No", ABrNo);
            Rec.SetRange("Part Account No", RNo);
        end;

        //END;
        TESetup.Get;
        Clear(WithBreakTableLine);
        Clear(LunchTableLine);
        Clear(DinnerTableLine);
        Clear(BreakfastAmountTableLine);
        TESetup.TestField("Voucher Type PIK Breakfast");
        TESetup.TestField("Voucher Type PIK Lunch");
        TESetup.TestField("Voucher Type PIK Dinner");
        TESetup.TestField("Voucher Type Hotel w/o Breakf.");
        TESetup.TestField("Voucher Type Hotel w. Breakf.");
        TESetup.TestField("Voucher Type Htl. w. Brkf. abr");
        TESetup.TestField("VoucherType Htl. w/o Brkf. ab.");
        TESetup.TestField("Voucher Type Breakfast Amount");
        //IF TESetup."Wizard Meals Tickmark"  THEN BEGIN
        DinnerVisible := true;
        LunchVisible := true;
        DinnerVisible := true;
        if TEDay.FindFirst then begin
            if No1 <> 0 then begin
                SDay := CalcDate('<-1D>', FromDate);


                for i := 1 to No1 do begin
                    TEDay.Get(i, TEDay."Account No", TEDay."Part Account No");
                    //ChangeLogID CRK6.12.140.3
                    if TEAccount.Get(TEDay."Account No") then
                        TEAccount.CheckChangeAuthorization;
                    //ChangeLogID CRK6.12.140.3
                    TETravel.Get(TEDay."Account No", TEDay."Part Account No");
                    if TETravel."Travel-Type" <> '' then begin
                        TETravelType.Get(TETravel."Travel-Type");
                        if TETravelType."Complete Meals" =
                          TETravelType."Complete Meals"::"Vollverpflegung ohne Mahlzeitenabzug" then begin
                        end;

                    end;
                    SDay := CalcDate('<+1D>', SDay);
                    TEDay.Day := SDay;
                    TELine.Reset;

                    TELine.SetRange("Account No.", TEDay."Account No");
                    TELine.SetRange("Part Account No.", TEDay."Part Account No");
                    TELine.SetRange(Date, TEDay.Day);
                    TEVouchtype.Get(TESetup."Voucher Type Hotel w. Breakf.");
                    if TEVouchtype."Payed By" <> TEVouchtype."Payed By"::" " then
                        if TEVouchtype."Payed By" = TEVouchtype."Payed By"::Private then
                            TEDay."Paid By" := TEDay."Paid By"::Privat
                        else
                            TEDay."Paid By" := PayedByTable::Arbeitgeber;
                    TEDay."Type Breakfast" := Rec."Type Breakfast"::" ";
                    TEDay."Type Lunch" := Rec."Type Lunch"::" ";
                    TEDay."Type Dinner" := Rec."Type Dinner"::" ";
                    TEDay.Breakfast := false;
                    TEDay.Lunch := false;
                    TEDay.Dinner := false;
                    TEDay."Full Accomodation" := false;
                    TEDay."Flat Rate Accomodation" := false;
                    TEDay."Daily Kilometer Flat" := false;
                    //CRK8.13.00.03 Beginn
                    TEDay."Cost Hotel" := 0;
                    TEDay."Cost Breakfast" := 0;

                    //CRK8.13.00.03 Ende

                    if TELine.Find('-') then
                        repeat
                            if TEVouchtype.Get(TELine."Voucher Type") then;
                            if not TEVouchtype."Vouchertype Distance" then begin
                                if TELine.Quantity <> 1 then
                                    if not Confirm
                                    (StrSubstNo(Text002,
                                    TELine."Voucher Type", TELine.Date, TELine.Quantity) +
                                    Text004) then
                                        Error(Text005);
                            end;
                            TELine.CheckMaximumAmount(TELine.Date, TELine."Expenses Group", TELine."Country Code", TELine."Voucher Type", Errortext);
                            if Errortext <> '' then
                                Error(Errortext);
                            if TELine."Voucher Type" <> '' then begin
                                if TECountry.Get(TELine."Country Code") then;
                                if TELine."Voucher Type" = TESetup."Voucher Type PIK Lunch" then begin
                                    if TELine."Percentage Substraction" <> 0 then begin
                                        TEDay."Type Lunch" := Rec."Type Lunch"::"Flat Rate";
                                        TEDay.Lunch := true;
                                        Abzug := Abzug::"Pauschale Versteuerung";
                                    end else begin
                                        TEDay."Type Lunch" := Rec."Type Lunch"::PIK;
                                        TEDay.Lunch := true;
                                    end;
                                    TEDay."Line No. Lunch" := TELine."Line No.";
                                end;
                                if TELine."Voucher Type" = TESetup."Voucher Type PIK Dinner" then begin
                                    if TELine."Percentage Substraction" <> 0 then begin
                                        TEDay."Type Dinner" := Rec."Type Dinner"::"Flat Rate";
                                        TEDay.Dinner := true;
                                        Abzug := Abzug::"Pauschale Versteuerung";
                                    end else begin
                                        TEDay."Type Dinner" := Rec."Type Dinner"::PIK;
                                        TEDay.Dinner := true;
                                    end;
                                    TEDay."Line No. Dinner" := TELine."Line No.";
                                end;
                                if (TELine."Voucher Type" = TESetup."Voucher Type Hotel w/o Breakf.") then begin

                                    TEDay."Cost Hotel" := TELine.Amount * TELine.Quantity;
                                    TEDay."Line No. Hotel" := TELine."Line No.";
                                    TEDay.Currency := TELine."Currency Code";
                                    TEDay."Currency Rate" := TELine."Currency Factor";
                                    TEDay."Paid By" := TELine."Paid By";
                                    TEDay."Hotel Description" := TELine.Description;
                                end;
                                if (TELine."Voucher Type" = TESetup."Voucher Type Hotel w. Breakf.") then begin
                                    TEDay."Cost Hotel" := TELine.Amount * TELine.Quantity;
                                    TEDay."Line No. Hotel" := TELine."Line No.";
                                    TEDay.Currency := TELine."Currency Code";
                                    TEDay."Currency Rate" := TELine."Currency Factor";
                                    TEDay."Paid By" := TELine."Paid By";
                                    TEDay."Hotel Description" := TELine.Description;
                                end;
                                if (TELine."Voucher Type" = TESetup."Voucher Type Htl. w. Brkf. abr") then begin
                                    TEDay."Cost Hotel" := TELine.Amount * TELine.Quantity;
                                    TEDay."Line No. Hotel" := TELine."Line No.";
                                    TEDay.Currency := TELine."Currency Code";
                                    TEDay."Currency Rate" := TELine."Currency Factor";
                                    TEDay."Paid By" := TELine."Paid By";
                                    TEDay."Hotel Description" := TELine.Description;
                                end;
                                if (TELine."Voucher Type" = TESetup."VoucherType Htl. w/o Brkf. ab.") then begin
                                    TEDay."Cost Hotel" := TELine.Amount * TELine.Quantity;
                                    TEDay."Line No. Hotel" := TELine."Line No.";
                                    TEDay.Currency := TELine."Currency Code";
                                    TEDay."Currency Rate" := TELine."Currency Factor";
                                    TEDay."Paid By" := TELine."Paid By";
                                    TEDay."Hotel Description" := TELine.Description;
                                end;
                                if (TELine."Voucher Type" = TESetup."Voucher Type Breakfast Amount") then begin
                                    TEDay."Cost Breakfast" := TELine.Amount * TELine.Quantity;
                                    TEVouchtype.Get(TELine."Voucher Type");
                                    if TEVouchtype."Amount as Tax" then
                                        TEDay."Cost Breakfast" := TELine."Total Liable Tax (LCY)";
                                    TEDay."Line No. Hotel 2" := TELine."Line No.";
                                    TEDay."Paid By" := TELine."Paid By";
                                end;
                                if (TELine."Voucher Type" = TETravel."Voucher Type Boarding") then begin
                                    TEDay."Flat Rate Accomodation" := true;
                                end;
                                if (TELine."Voucher Type" = TETravel."Voucher Type Lodging") and (TELine."Time From" = 0T) then begin
                                    TEDay."Full Accomodation" := true;
                                end;
                                if TELine."Voucher Type" = TESetup."Voucher Type PIK Breakfast" then begin
                                    if (TELine."Percentage Substraction" <> 0) and (TELine."Percentage Substraction" <> 100) then begin
                                        TEDay."Type Breakfast" := Rec."Type Breakfast"::"Flat Rate";
                                        Abzug := Abzug::"Pauschale Versteuerung";
                                        TEDay.Breakfast := true;
                                    end else begin
                                        TEDay."Type Breakfast" := Rec."Type Breakfast"::PIK;
                                        TEDay.Breakfast := true;
                                        if TELine."Percentage Substraction" = 100 then
                                            TEDay."Type Breakfast" := Rec."Type Breakfast"::Complete;

                                    end;
                                    TEDay."Line No. Breakfast Deduction" := TELine."Line No.";
                                end;
                                // Start KVS001.LUDU
                                if i <> 1 then begin
                                    TEDay.Validate("Flat Rate Accomodation", true);
                                end;

                                //Start KVSxxx.YZH
                                if (TELine.Date = TETravel."Arrival Date")
                                  or (TELine.Date = TETravel."Departure Date")
                                then begin
                                    //Stop KVSxxx.YZH
                                    if TELine."Voucher Type" = TESetup."HISVoucher Type Lodging fix rate" then begin// Verpfl. Pauschale Freileitung
                                        TEDay."HISLodging fix rate" := TELine."Amount (LCY)";
                                    end;
                                    if TELine."Voucher Type" = TESetup."HISVoucher Type Lodging taxable" then begin// Verpfl. Pauschale steuerpfl. Freileitung
                                        TEDay."HISLodging fix rate taxable" := TELine."Amount (LCY)";
                                    end;
                                    //Start KVSxxx.YZH
                                end else begin
                                    if TELine."Voucher Type" = TESetup."HISVouch. Type Lodging fix rate 2" then begin// Verpfl. Pauschale Freileitung
                                        TEDay."HISLodging fix rate" := TELine."Amount (LCY)";
                                    end;
                                    if TELine."Voucher Type" = TESetup."HISVoucher Type Lodging taxable 2" then begin// Verpfl. Pauschale steuerpfl. Freileitung
                                        TEDay."HISLodging fix rate taxable" := TELine."Amount (LCY)";
                                    end;
                                end;
                                //Stop KVSxxx.YZH
                                CalcLodgFixRateTaxedFromDayTable(TEDay, TELine);
                                // Stop KVS001.LUDU

                            end;
                            if TELine."Voucher Type" <> TETravel."Voucher Type Lodging" then
                                TELine.Delete;
                            if TELine."Voucher Type" = TETravel."Voucher Type Lodging" then
                                if TELine.Source = TELine.Source::Manual then begin
                                    TETravel.SetShowCheckMessage(TETravel);
                                    TETravel.Modify;
                                end;
                        until TELine.Next = 0;

                    //    TELine.RESET;
                    //    TELine.SETFILTER("Voucher Type",'%1|%2',
                    //             TETravel."Voucher Type Driving",TETravel."Voucher Type Lodging");
                    //    TELine.SETRANGE("Account No.",TEDay."Account No");
                    //    TELine.SETRANGE("Part Account No.","Part Account No");
                    //    TELine.SETRANGE(TELine.Date,TEDay.Day);
                    //    IF TETravel."Kilometers Balanced" = TETravel."Kilometers Balanced"::Daily THEN BEGIN
                    //      IF TELine.FIND('-') THEN
                    //        REPEAT
                    //          IF TETravel."Kilometers Balanced" = TETravel."Kilometers Balanced"::Daily THEN BEGIN
                    //            IF (TELine."Voucher Type" = TETravel."Voucher Type Driving") THEN BEGIN
                    //              TEDay."Daily Kilometer Flat" := TRUE;
                    //              TEDay."Daily Kilometer" := TELine.Quantity;
                    //              TELine.DELETE(TRUE);
                    //            END;
                    //          END;
                    //
                    //            IF (TELine."Voucher Type" = TETravel."Voucher Type Lodging") AND (TELine."Time From" = 0T) THEN BEGIN
                    //              TEDay."Full Accomodation" := TRUE;
                    //
                    //            END;
                    //
                    //
                    //        UNTIL TELine.NEXT = 0;
                    //    END;
                    //    IF TEDay."Currency Rate" = 0 THEN
                    //      TEDay."Currency Rate" := 1;
                    //    TEDay."Amount (LCY)" := (TEDay."Cost Hotel" + TEDay."Cost Breakfast") / TEDay."Currency Rate";
                    TEDay.Modify;
                end;
            end else
                TEDay.Day := 0D;
        end;
        if Wizard and (No1 <> NoAlt) then
            CurrPage.Update;
        NoAlt := No1;
    end;

    internal procedure Abspeichern()
    var
        TELine2: Record "CRK Part Account Line";
        TELine4: Record "CRK Part Account Line";
        AccountType: Option NotTaxable,Taxable,PartlyTaxable,Undefined;
    begin
        //WITH TEDay DO BEGIN
        if No1 <> 0 then begin
            //Day := CALCDATE('<-1D>',FromDate);
            if not TETravel.Get(TEDay."Account No", TEDay."Part Account No") then
                exit;
            for i := 1 to No1 do begin
                TEDay.Get(i, TEDay."Account No", TEDay."Part Account No");
                if TETravel."Travel-Type" <> '' then begin
                    TETravelType.Get(TETravel."Travel-Type");
                end;
                if (TETravel."Voucher Type Lodging" <> '') and (TETravel."Voucher Type Boarding" <> '') then
                    TELine.SetFilter("Voucher Type", StrSubstNo('%1|%2|%3|%4|%5|', TESetup."Voucher Type PIK Breakfast",
                                    TESetup."Voucher Type PIK Lunch", TESetup."Voucher Type PIK Dinner",
                                    TESetup."Voucher Type Hotel w/o Breakf.", TESetup."Voucher Type Hotel w. Breakf.") +
                                    StrSubstNo('%1|%2|%3|%4|%5',
                                    TESetup."Voucher Type Htl. w. Brkf. abr", TESetup."VoucherType Htl. w/o Brkf. ab.",
                                    TETravel."Voucher Type Boarding", TESetup."Voucher Type Breakfast Amount",
                                    TETravel."Voucher Type Lodging"))
                else
                    if TETravel."Voucher Type Boarding" <> '' then
                        TELine.SetFilter("Voucher Type", StrSubstNo('%1|%2|%3|%4|%5|', TESetup."Voucher Type PIK Breakfast",
                                      TESetup."Voucher Type PIK Lunch", TESetup."Voucher Type PIK Dinner",
                                      TESetup."Voucher Type Hotel w/o Breakf.", TESetup."Voucher Type Hotel w. Breakf.") +
                                      StrSubstNo('%1|%2|%3|%4',
                                      TESetup."Voucher Type Htl. w. Brkf. abr", TESetup."VoucherType Htl. w/o Brkf. ab.",
                                      TETravel."Voucher Type Boarding", TESetup."Voucher Type Breakfast Amount"))
                    else
                        if (TETravel."Voucher Type Lodging" <> '') then
                            TELine.SetFilter("Voucher Type", StrSubstNo('%1|%2|%3|%4|%5|', TESetup."Voucher Type PIK Breakfast",
                                        TESetup."Voucher Type PIK Lunch", TESetup."Voucher Type PIK Dinner",
                                        TESetup."Voucher Type Hotel w/o Breakf.", TESetup."Voucher Type Hotel w. Breakf.") +
                                        StrSubstNo('%1|%2|%3|%4',
                                        TESetup."Voucher Type Htl. w. Brkf. abr", TESetup."VoucherType Htl. w/o Brkf. ab.",
                                        TESetup."Voucher Type Breakfast Amount", TETravel."Voucher Type Lodging"))

                        else
                            TELine.SetFilter("Voucher Type", StrSubstNo('%1|%2|%3|%4|%5|', TESetup."Voucher Type PIK Breakfast",
                                        TESetup."Voucher Type PIK Lunch", TESetup."Voucher Type PIK Dinner",
                                        TESetup."Voucher Type Hotel w/o Breakf.", TESetup."Voucher Type Hotel w. Breakf.") +
                                        StrSubstNo('%1|%2|%3',
                                        TESetup."Voucher Type Htl. w. Brkf. abr", TESetup."VoucherType Htl. w/o Brkf. ab.",
                                        TESetup."Voucher Type Breakfast Amount"));



                TELine.SetRange("Account No.", TEDay."Account No");
                TELine.SetRange("Part Account No.", TEDay."Part Account No");
                TELine.SetRange(Date, TEDay.Day);
                if TELine.Find('-') then
                    repeat
                        if TELine."Voucher Type" <> '' then
                            TELine.Delete(true);
                    until TELine.Next = 0;
            end;
        end;
        TELine3.Reset;
        TELine3.SetRange("Account No.", TEDay."Account No");
        TELine3.SetRange("Part Account No.", TEDay."Part Account No");
        if TELine3.Find('+') then
            LastLine := TELine3."Line No." + 20000
        else
            LastLine := 10000;

        for i := 1 to No1 do begin
            TEDay.Get(i, TEDay."Account No", TEDay."Part Account No");
            if (TEDay."Cost Hotel" <> 0) then begin
                TELine."Account No." := TEDay."Account No";
                TELine."Part Account No." := TEDay."Part Account No";
                TELine."Line No." := 0;
                TELine.Init;
                if TECountry.Get(TETravel."Country Code") then;
                TEPartTravel.Reset;
                TEPartTravel.SetCurrentKey
                   ("Table No.", "Account No.", "Part Account No.", "Line No.", "Date From", "Time From");
                TEPartTravel.SetRange("Table No.", 5050275);
                TEPartTravel.SetRange("Account No.", TEDay."Account No");
                TEPartTravel.SetRange("Part Account No.", TEDay."Part Account No");
                TEPartTravel.SetRange("Line No.", 0);
                TEPartTravel.SetFilter("Date From", '<=%1', CalcDate('<-1D>', TEDay.Day));
                TEPartTravel.SetFilter("Date Until", '>=%1', CalcDate('<-1D>', TEDay.Day));
                if TEPartTravel.Find('+') then begin
                    if TECountry.Get(TEPartTravel."Country Code") then;
                end;
                if TECountry.Abroad = false then begin
                    if not TEDay.Breakfast then
                        TELine."Voucher Type" := TESetup."Voucher Type Hotel w/o Breakf."
                    else
                        TELine."Voucher Type" := TESetup."Voucher Type Hotel w. Breakf.";
                end else begin
                    if not TEDay.Breakfast then
                        TELine."Voucher Type" := TESetup."VoucherType Htl. w/o Brkf. ab."
                    else
                        TELine."Voucher Type" := TESetup."Voucher Type Htl. w. Brkf. abr";


                end;

                TELine.Date := TEDay.Day;
                if TEDay."Hotel Description" <> '' then
                    TELine.Description := TEDay."Hotel Description";
                TELine3.Reset;
                TELine3.SetCurrentKey("Account No.", "Part Account No.", "Voucher No.");

                TELine3.SetRange("Account No.", TELine."Account No.");
                TELine3.SetRange("Part Account No.", TELine."Part Account No.");
                if TELine3.Find('+') then
                    TELine."Voucher No." := IncStr(TELine3."Voucher No.")
                else
                    TELine."Voucher No." := '1';
                TELine.Insert(true);
                TELine."Country Code" := TECountry.Code;
                TELine.Wizard := true;
                TELine.Validate("Voucher Type");
                TELine.Quantity := 1;
                TELine."Paid By" := TEDay."Paid By";
                TELine."Offset-Account" := '';
                TELine.Validate("Paid By");
                TELine."Currency Code" := TEDay.Currency;
                TELine."Currency Factor" := TEDay."Currency Rate";
                TELine.Validate("Currency Code");
                TELine.Validate(Quantity);
                TELine.Amount := TEDay."Cost Hotel";
                TELine."Source Of Amount" := TELine."Source Of Amount"::Manual;
                TELine.Validate(Amount);
                TELine.Validate(TELine."Shortcut Dimension 1 Code", TEDay."Shortcut Dimension 1 Code");
                TELine.Validate(TELine."Shortcut Dimension 2 Code", TEDay."Shortcut Dimension 2 Code");
                TELine.Modify(true);

            end;
            if (TEDay."Cost Breakfast" <> 0) then begin
                TELine.Reset;
                TELine."Account No." := TEDay."Account No";
                TELine."Part Account No." := TEDay."Part Account No";
                TELine."Line No." := 0;
                "Vouch No." := IncStr(TELine."Voucher No.");
                TELine.Init;
                TELine."Voucher No." := "Vouch No.";
                TELine.Date := TEDay.Day;
                TELine."Voucher Type" := TESetup."Voucher Type Breakfast Amount";
                TELine.Validate("Voucher Type");
                TELine2.Reset;
                TELine2.SetRange("Account No.", TELine."Account No.");
                TELine2.SetRange("Part Account No.", TELine."Part Account No.");
                TELine2.SetRange(Date, TEDay.Day);
                TELine2.SetRange("Voucher Type", TESetup."Voucher Type Breakfast Amount");
                if TELine2.FindFirst then begin
                    TELine := TELine2;

                end else begin
                    TELine.Insert(true);

                end;
                TELine.Date := TEDay.Day;
                TELine.Quantity := 1;
                TELine."Paid By" := TEDay."Paid By";

                TELine."Offset-Account" := '';

                TELine.Validate("Paid By");
                TEPartTravel.Reset;
                TEPartTravel.SetCurrentKey
                   ("Table No.", "Account No.", "Part Account No.", "Line No.", "Date From", "Time From");
                TEPartTravel.SetRange("Table No.", 5050275);
                TEPartTravel.SetRange("Account No.", Rec."Account No");
                TEPartTravel.SetRange("Part Account No.", Rec."Part Account No");
                TEPartTravel.SetRange("Line No.", 0);
                TEPartTravel.SetFilter("Date From", '<=%1', CalcDate('<-1D>', TEDay.Day));
                TEPartTravel.SetFilter("Date Until", '>=%1', CalcDate('<-1D>', TEDay.Day));

                if TEPartTravel.Find('+') then begin
                    if TECountry.Get(TEPartTravel."Country Code") then;
                end else
                    if TECountry.Get(TETravel."Country Code") then;


                TELine."Currency Code" := TEDay.Currency;
                TELine."Currency Factor" := TEDay."Currency Rate";
                TELine.Validate("Currency Code");

                TELine.Validate(Quantity);
                TELine.Validate("Shortcut Dimension 1 Code", TEDay."Shortcut Dimension 1 Code");
                TELine.Validate("Shortcut Dimension 2 Code", TEDay."Shortcut Dimension 2 Code");

                TELine.Amount := TEDay."Cost Breakfast";
                TELine."Source Of Amount" := TELine."Source Of Amount"::Manual;
                TELine.Validate(Amount);
                TELine.Modify(true);
            end;

            if ((TEDay."Type Breakfast" <> Rec."Type Breakfast"::" ") or TEDay.Breakfast) and
              not (TEDay."Full Accomodation") then begin
                TELine."Account No." := Rec."Account No";
                TELine."Part Account No." := Rec."Part Account No";
                TELine."Line No." := 0;
                "Vouch No." := IncStr(TELine."Voucher No.");
                TELine.Init;
                TEPartTravel.Reset;
                TEPartTravel.SetCurrentKey
                   ("Table No.", "Account No.", "Part Account No.", "Line No.", "Date From", "Time From");
                TEPartTravel.SetRange("Table No.", 5050275);
                TEPartTravel.SetRange("Account No.", Rec."Account No");
                TEPartTravel.SetRange("Part Account No.", Rec."Part Account No");
                TEPartTravel.SetRange("Line No.", 0);
                TEPartTravel.SetFilter("Date From", '<=%1', CalcDate('<-1D>', TEDay.Day));
                TEPartTravel.SetFilter("Date Until", '>=%1', CalcDate('<-1D>', TEDay.Day));
                if TEPartTravel.Find('+') then begin
                    if TECountry.Get(TEPartTravel."Country Code") then;

                end else
                    if TECountry.Get(TETravel."Country Code") then;

                //IF (TECountry.Abroad AND (TEDay."Type Breakfast" <> DefaultBreakfastAB)) OR
                //(NOT TECountry.Abroad AND (TEDay."Type Breakfast" <> DefaultBreakfast)) OR (TEDay."Cost Hotel" <> 0)  THEN BEGIN
                TELine3.Reset;

                TELine3.SetRange("Account No.", TELine."Account No.");
                TELine3.SetRange("Part Account No.", TELine."Part Account No.");
                TELine3.SetRange("Voucher Type", TESetup."Voucher Type PIK Breakfast");
                TELine3.SetRange(Date, TEDay.Day);
                if not TELine3.Find('-') then
                    TELine.Insert(true)
                else
                    TELine := TELine3;

                TELine."Voucher No." := "Vouch No.";
                TELine.Date := TEDay.Day;
                TELine."Voucher Type" := TESetup."Voucher Type PIK Breakfast";
                if TEDay."Type Breakfast" = Rec."Type Breakfast"::"Flat Rate" then begin
                    //TELine.Description := Text007;
                    TELine."Percentage Substraction" := 20;
                    //TELine.VALIDATE("Liable To Tax",FALSE);

                end;
                if TEDay."Type Breakfast" = Rec."Type Breakfast"::Complete then begin
                    //TELine.Description := Text008;
                    TELine."Percentage Substraction" := 100;
                    // TELine.VALIDATE("Liable To Tax",FALSE);
                end;

                TELine.Wizard := true;
                TELine.Validate("Voucher Type");
                TELine.Date := TEDay.Day;
                TEVouchtype.Get(TELine."Voucher Type");
                // TELine."Liable To Tax" := TEVouchtype."Liable To Tax";


                if TEDay."Type Breakfast" = Rec."Type Breakfast"::"Flat Rate" then begin
                    //TELine.Description := Text007;
                    TELine."Percentage Substraction" := 20;
                    //   TELine.VALIDATE("Liable To Tax",FALSE);

                end;
                if TEDay."Type Breakfast" = Rec."Type Breakfast"::Complete then begin
                    //TELine.Description := Text008;
                    TELine."Percentage Substraction" := 100;

                end;
                TELine."Voucher No." := '0';
                TELine.Modify(true);
            end;

            if ((TEDay."Type Dinner" <> Rec."Type Dinner"::" ") or (TEDay.Dinner)) and not (TEDay."Full Accomodation") then begin
                TELine."Account No." := Rec."Account No";
                TELine."Part Account No." := Rec."Part Account No";
                TELine."Line No." := 0;
                "Vouch No." := IncStr(TELine."Voucher No.");
                TELine.Init;
                TEPartTravel.Reset;
                TEPartTravel.SetCurrentKey
                   ("Table No.", "Account No.", "Part Account No.", "Line No.", "Date From", "Time From");
                TEPartTravel.SetRange("Table No.", 5050275);
                TEPartTravel.SetRange("Account No.", Rec."Account No");
                TEPartTravel.SetRange("Part Account No.", Rec."Part Account No");
                TEPartTravel.SetRange("Line No.", 0);
                TEPartTravel.SetFilter("Date From", '<=%1', CalcDate('<-1D>', TEDay.Day));
                TEPartTravel.SetFilter("Date Until", '>=%1', CalcDate('<-1D>', TEDay.Day));

                if TEPartTravel.Find('+') then begin
                    if TECountry.Get(TEPartTravel."Country Code") then;
                end else
                    if TECountry.Get(TETravel."Country Code") then;
                TELine."Voucher No." := "Vouch No.";
                TELine."Voucher Type" := TESetup."Voucher Type PIK Dinner";
                if TEDay."Type Dinner" = Rec."Type Dinner"::"Flat Rate" then begin
                    //TELine."Percentage Substraction" := 40;
                    //TELine.Description := 'Pauschale Abend';
                end;
                TELine.Insert(true);
                TELine.Date := TEDay.Day;
                TEVouchtype.Get(TELine."Voucher Type");
                TELine."Liable To Tax" := TEVouchtype."Liable To Tax";
                TELine.Validate("Shortcut Dimension 1 Code", TEDay."Shortcut Dimension 1 Code");
                TELine.Validate("Shortcut Dimension 2 Code", TEDay."Shortcut Dimension 2 Code");

                TELine.Wizard := true;
                TELine.Validate("Voucher Type");


                if TEDay."Type Dinner" = Rec."Type Dinner"::"Flat Rate" then begin
                    //TELine."Percentage Substraction" := 40;
                    //TELine.Description := 'Pauschale Abend';
                end;
                TELine."Voucher No." := '0';
                TELine.Modify(true);


            end;
            if ((TEDay."Type Lunch" <> Rec."Type Lunch"::" ") or (TEDay.Lunch)) and not (TEDay."Full Accomodation") then begin
                TELine."Account No." := Rec."Account No";
                TELine."Part Account No." := Rec."Part Account No";
                TELine."Line No." := 0;
                "Vouch No." := IncStr(TELine."Voucher No.");
                TELine.Init;
                TELine."Voucher Type" := TESetup."Voucher Type PIK Lunch";
                TELine."Voucher No." := "Vouch No.";
                TELine.Insert(true);
                TELine.Date := TEDay.Day;
                TEPartTravel.Reset;
                TEPartTravel.SetCurrentKey
                   ("Table No.", "Account No.", "Part Account No.", "Line No.", "Date From", "Time From");
                TEPartTravel.SetRange("Table No.", 5050275);
                TEPartTravel.SetRange("Account No.", Rec."Account No");
                TEPartTravel.SetRange("Part Account No.", Rec."Part Account No");
                TEPartTravel.SetRange("Line No.", 0);
                TEPartTravel.SetFilter("Date From", '<=%1', CalcDate('<-1D>', TEDay.Day));
                TEPartTravel.SetFilter("Date Until", '>=%1', CalcDate('<-1D>', TEDay.Day));

                if TEPartTravel.Find('+') then begin
                    if TECountry.Get(TEPartTravel."Country Code") then;
                end else
                    if TECountry.Get(TETravel."Country Code") then;

                if TEDay."Type Lunch" = Rec."Type Lunch"::"Flat Rate" then begin
                    //TELine."Percentage Substraction" := 40;
                    //TELine.Description := 'Pauschale Mittag';
                end;
                TEVouchtype.Get(TELine."Voucher Type");
                TELine."Liable To Tax" := TEVouchtype."Liable To Tax";
                TELine.Validate("Shortcut Dimension 1 Code", TEDay."Shortcut Dimension 1 Code");
                TELine.Validate("Shortcut Dimension 2 Code", TEDay."Shortcut Dimension 2 Code");

                TELine.Wizard := true;
                TELine.Validate("Voucher Type");

                if TEDay."Type Lunch" = Rec."Type Lunch"::"Flat Rate" then begin
                    //TELine."Percentage Substraction" := 40;
                    //TELine.Description := 'Pauschale Mittag';
                end;
                TELine."Voucher No." := '0';
                TELine.Modify(true);
            end;
            if (TEDay."Flat Rate Accomodation" = true) then begin
                if TETravel."Voucher Type Boarding" <> '' then begin
                    TELine."Account No." := Rec."Account No";
                    TELine."Part Account No." := Rec."Part Account No";
                    TELine."Line No." := 0;
                    "Vouch No." := IncStr(TELine."Voucher No.");
                    TELine.Init;
                    TELine."Voucher Type" := TETravel."Voucher Type Boarding";
                    TELine."Voucher No." := "Vouch No.";
                    TELine.Insert(true);
                    TELine.Date := TEDay.Day;
                    TEVouchtype.Get(TELine."Voucher Type");
                    TELine."Liable To Tax" := TEVouchtype."Liable To Tax";
                    TELine.Validate("Shortcut Dimension 1 Code", TEDay."Shortcut Dimension 1 Code");
                    TELine.Validate("Shortcut Dimension 2 Code", TEDay."Shortcut Dimension 2 Code");

                    TELine.Wizard := true;
                    TELine.Validate("Voucher Type");

                    TELine.Modify(true);
                end;
            end;

            if (TEDay."Daily Kilometer Flat" = true) then begin
                if TETravel."Voucher Type Driving" <> '' then begin
                    TELine."Account No." := Rec."Account No";
                    TELine."Part Account No." := Rec."Part Account No";
                    TELine."Line No." := 0;
                    "Vouch No." := IncStr(TELine."Voucher No.");
                    TELine.Init;
                    TELine."Voucher Type" := TETravel."Voucher Type Driving";
                    TELine."Voucher No." := "Vouch No.";
                    TELine.Insert(true);
                    TELine.Date := TEDay.Day;
                    TELine.Quantity := TETravel.Kilometers;
                    TELine.Wizard := true;
                    TELine.Validate("Voucher Type");
                    TELine.Validate("Shortcut Dimension 1 Code", TEDay."Shortcut Dimension 1 Code");
                    TELine.Validate("Shortcut Dimension 2 Code", TEDay."Shortcut Dimension 2 Code");

                    TELine.Modify(true);
                end;
            end;
            // Start KVS001.LUDU
            if (TEDay."HISLodging fix rate taxed" <> 0) then begin
                TELine.Reset;
                TELine."Account No." := TEDay."Account No";
                TELine."Part Account No." := TEDay."Part Account No";
                TELine."Line No." := 0;
                "Vouch No." := IncStr(TELine."Voucher No.");
                TELine.Init;
                TELine."Voucher No." := "Vouch No.";
                TELine.Date := TEDay.Day;
                //Start KVSxxx.YZH
                if (TELine.Date = TETravel."Arrival Date")
                  or (TELine.Date = TETravel."Departure Date")
                then begin
                    //Stop KVSxxx.YZH
                    TELine."Voucher Type" := TESetup."HISVoucher Type Lodging taxed";
                    //Start KVSxxx.YZH
                end else begin
                    TELine."Voucher Type" := TESetup."HISVoucher Type Lodging taxed 2";
                end;
                //Stop KVSxxx.YZH
                TELine.Validate("Voucher Type");
                TELine2.Reset;
                TELine2.SetRange("Account No.", TELine."Account No.");
                TELine2.SetRange("Part Account No.", TELine."Part Account No.");
                TELine2.SetRange(Date, TEDay.Day);
                //Start KVSxxx.YZH
                if (TELine.Date = TETravel."Arrival Date")
                  or (TELine.Date = TETravel."Departure Date")
                then begin
                    //Stop KVSxxx.YZH
                    TELine2.SetRange("Voucher Type", TESetup."HISVoucher Type Lodging taxed");
                    //Start KVSxxx.YZH
                end else begin
                    TELine2.SetRange("Voucher Type", TESetup."HISVoucher Type Lodging taxed 2");
                end;
                //Stop KVSxxx.YZH

                if TELine2.FindFirst then begin
                    TELine := TELine2;
                end else begin
                    TELine.Insert(true);
                end;
                TELine.Date := TEDay.Day;
                TELine.Quantity := 1;
                TELine."Paid By" := TEDay."Paid By";
                TELine."Offset-Account" := '';
                TELine.Validate("Paid By");
                TEPartTravel.Reset;
                TEPartTravel.SetCurrentKey
                   ("Table No.", "Account No.", "Part Account No.", "Line No.", "Date From", "Time From");
                TEPartTravel.SetRange("Table No.", 5050275);
                TEPartTravel.SetRange("Account No.", Rec."Account No");
                TEPartTravel.SetRange("Part Account No.", Rec."Part Account No");
                TEPartTravel.SetRange("Line No.", 0);
                TEPartTravel.SetFilter("Date From", '<=%1', CalcDate('<-1D>', TEDay.Day));
                TEPartTravel.SetFilter("Date Until", '>=%1', CalcDate('<-1D>', TEDay.Day));
                if TEPartTravel.Find('+') then begin
                    if TECountry.Get(TEPartTravel."Country Code") then;
                end else
                    if TECountry.Get(TETravel."Country Code") then;
                TELine."Currency Code" := TEDay.Currency;
                TELine."Currency Factor" := TEDay."Currency Rate";
                TELine.Validate("Currency Code");
                TELine.Validate(Quantity);
                TELine.Validate("Shortcut Dimension 1 Code", TEDay."Shortcut Dimension 1 Code");
                TELine.Validate("Shortcut Dimension 2 Code", TEDay."Shortcut Dimension 2 Code");
                TELine.Amount := TEDay."HISLodging fix rate taxed";
                TELine."Source Of Amount" := TELine."Source Of Amount"::Manual;
                TELine.Validate(Amount);
                TELine.Modify(true);
            end;
            // Stop KVS001.LUDU
        end;
        //CRK712143_25 Start
        AccountType := AccountType::Undefined;
        if TETravel.Get(Rec."Account No", Rec."Part Account No") then
            TETravel.Automatism(TETravel, TETravel, 1);
        for "No." := 1 to No1 do begin
            if TEDay.FindFirst then begin
                repeat
                    if (AccountType = AccountType::NotTaxable) and TEDay."Three Month Travel" then
                        AccountType := AccountType::PartlyTaxable;
                    if (AccountType = AccountType::Taxable) and not TEDay."Three Month Travel" then
                        AccountType := AccountType::PartlyTaxable;

                    if TEDay."Three Month Travel" and (AccountType = AccountType::Undefined) then
                        AccountType := AccountType::Taxable;
                    if not TEDay."Three Month Travel" and (AccountType = AccountType::Undefined) then
                        AccountType := AccountType::NotTaxable;


                until TEDay.Next = 0;
                TETravel."Account Type" := AccountType;
                if TETravel."Account Type" = TETravel."Account Type"::" " then
                    TETravel.Validate("Account Type");
                TETravel.Modify;
            end;
        end;

        TELine.Checkboarding(true, Rec."Account No", Rec."Part Account No");

        TELine.RecalculateCountrycode(Rec."Account No", Rec."Part Account No", TETravel."Country Code", TETravel);
        TELine3.Reset;
        TELine3.SetFilter("Account No.", Rec."Account No");
        TELine3.SetRange("Part Account No.", Rec."Part Account No");
        TELine3.SetRange("Voucher Type", TETravel."Voucher Type Lodging");

        for "No." := 1 to No1 do begin
            if TEDay.FindFirst then begin
                repeat
                    TELine3.SetRange(TELine3.Date, TEDay.Day);
                    if TELine3.Find('-') then
                        repeat
                            if TEDay."Full Accomodation" then begin
                                TELine3."Time From" := 0T;
                                TELine3."Time Until" := 0T;
                                TELine3.Duration := -1;
                                TELine3.Validate(Amount);
                                TELine3.Modify;
                            end;
                        until TELine3.Next = 0;
                until TEDay.Next = 0;
            end;
        end;
        //CRK712143_25 End
    end;

    internal procedure "Frühstücksabzugberechnen"()
    var
        TEVouchtype1: Record "CRK Voucher Type";
        TEVouchtype2: Record "CRK Voucher Type";
    begin
        TESetup.Get;
        if TEVouchtype1.Get(TESetup."Voucher Type Hotel w. Breakf.") then begin
            if TEVouchtype2.Get(TEVouchtype1."Additional Voucher Type") then begin
                if TEVouchtype2."Legal Voucher Type" = TEVouchtype2."Legal Voucher Type"::"Breakfast Deduction" then
                    DefaultBreakfast := DefaultBreakfast::"Pauschale Versteuerung"
                else
                    DefaultBreakfast := DefaultBreakfast::Sachbezug;

            end;
        end;
        if TEVouchtype1.Get(TESetup."Voucher Type Htl. w. Brkf. abr") then begin
            if TEVouchtype2.Get(TEVouchtype1."Additional Voucher Type") then begin
                if TEVouchtype2."Legal Voucher Type" = TEVouchtype2."Legal Voucher Type"::"Breakfast Deduction" then
                    DefaultBreakfastAB := DefaultBreakfastAB::"Pauschale Versteuerung"
                else
                    DefaultBreakfastAB := DefaultBreakfastAB::Sachbezug;
            end;
        end;
    end;

    internal procedure SetfieldstoEditable()
    begin
        if Rec.Number = 1 then begin
            CostBreakfastEditable := true;
            TypeBreakfastEditable := true;
            FlatRateEditable := false;
            BreakfastEditable := true;
            CostHotelEditable := false;
            HotelDescriptionEditable := false;
        end else begin
            FlatRateEditable := true;
            CostHotelEditable := true;
            CostBreakfastEditable := true;
            TypeBreakfastEditable := true;
            BreakfastEditable := true;
            HotelDescriptionEditable := true;
        end;
    end;

    local procedure _KVSF_()
    begin
    end;

    internal procedure CalcLodgFixRateTaxedFromDayTable(CRKDayPar: Record "CRK Day Table"; CRKLinePar: Record "CRK Part Account Line")
    var
        CRKRateLoc: Record "CRK Rate";
        TaxfreeAmtLoc: Decimal;
        _KVSVL_: Boolean;
        CRKPartAccountLoc: Record "CRK Part Account";
    begin
        CRKRateLoc.SetRange("Voucher Type", TESetup."Voucher Type Boarding");
        CRKRateLoc.SetRange(Display, true);
        CRKRateLoc.SetRange(Country, CRKLinePar."Country Code");
        // CRKRateLoc.SETRANGE("Expenses Group",CRKLinePar."Expenses Group");
        CRKRateLoc.SetFilter("Valid From", '<%1', CRKLinePar.Date);
        if CRKRateLoc.FindFirst then begin
            if not CRKDayPar."Flat Rate Accomodation" then begin
                TaxfreeAmtLoc := 0;
            end else begin
                TaxfreeAmtLoc := CRKRateLoc."Taxfree Amount";
            end;
            //Start KVSxxx.YZH
            CRKPartAccountLoc.Get(CRKLinePar."Account No.", CRKLinePar."Part Account No.");
            if (CRKDayPar.Day = CRKPartAccountLoc."Departure Date")
              or (CRKDayPar.Day = CRKPartAccountLoc."Arrival Date")
            then begin
                //Stop KVSxxx.YZH
                TEDay."HISLodging fix rate taxed" := TESetup."HISDaily Total" - (TEDay."HISLodging fix rate" + TEDay."HISLodging fix rate taxable" + TaxfreeAmtLoc);
                //Start KVSxxx.YZH
            end else begin
                TEDay."HISLodging fix rate taxed" := TESetup."HISDaily Total 2" - (TEDay."HISLodging fix rate" + TEDay."HISLodging fix rate taxable" + TaxfreeAmtLoc);
            end;
            //Stop KVSxxx.YZH

        end;
    end;
}

#pragma implicitwith restore

