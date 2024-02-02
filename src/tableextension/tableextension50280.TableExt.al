tableextension 50280 HIStableextension50280 extends "CRK Part Account Line"
{
    fields
    {
        modify(AdditionalVoucherTypeNotActive)
        {
            Description = 'wird in der Preisberechnung dazu verwendet, den Steuerfreibetrag in der Folgebelegart auf 0 zu setzen, wenn der Haken in der Parent-Belegart gesetzt ist';
        }

        //Unsupported feature: Code Modification on ""Voucher Type"(Field 10).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestField("Voucher Type");
        TESetup.Get;
        CallTravel;
        CallAccount;
        CallVouchtype;

        Checkboarding(false,"Account No.","Part Account No.");
        if TEEmployee.Get(TETravel."Employee No.") then begin
          if TEEmployee."Voucher Type Priority" <> 0 then begin
            if TEVouchType.Priority > TEEmployee."Voucher Type Priority" then
              Error(Text042);
          end else begin
            if TEExpenses.Get(TEEmployee."Expenses Group") then begin
               if TEVouchType.Priority > TEExpenses."Vouch Type Priority" then
                 Error(Text042);
            end;
          end;
        end;

        "Vouch-Type Category" := TEVouchType.Category;
        "Voucher Type Distance" := TEVouchType."Vouchertype Distance";
        if (TEVouchType."Date Check") and (TETravel.Type = TETravel.Type::Journey)  and not TETravel."Lodging Exception" then begin
          if (Date <> 0D) then begin
            if (Date < TETravel."Departure Date") or (Date > TETravel."Arrival Date") then
              Error(Text001);
          end else begin
            Date := TETravel."Departure Date";
          end;
        end;

        if TEVouchType.Blocked = true then
          Error(Text023);
        TestVouchtypeExlusions;
        if TEVouchType.Type <> 0 then
          Error(Text028,TEVouchType."No.",TEVouchType.Type);
        if TEVouchType."Payed By" <> TEVouchType."Payed By"::" " then
          "Paid By" := TEVouchType."Payed By" - 1;

        Validate("Paid By");

        if (TESetup."Job Post Type" = TESetup."Job Post Type"::Item) and ("Job No./Customer" <> '') then begin
          "Job Item" := TESetup."Job-Item";
          "Job Item Variant Code" := TESetup."Job Item Variant Code";
        end;

        if (Description = '') or (xRec."Voucher Type" <> "Voucher Type") then
          Description := PartAccountLineHooks.BuildDescription(Rec,TEAccount,TEVouchType,TETravel.Destination);

        if (TESetup."Job Post Type" = TESetup."Job Post Type"::Item) and (TEVouchType."Job Item" <> '') and ("Job No./Customer" <> '') then begin
          "Job Item" := TEVouchType."Job Item";
          "Job Item Variant Code" := TEVouchType."Job Item Variant Code";
        end;
        if (TESetup."Job Post Type" = TESetup."Job Post Type"::Resource) and (TEVouchType."Job Resource" <> '') and ("Job No./Customer" <> '') then
          "Resource No." := TEVouchType."Job Resource";
        if TEVouchType."G/L Account Source" = TEVouchType."G/L Account Source"::"Vouch Type" then
          "G/L Account" := TEVouchType."G/L Account";

        "Pay Type" := TESetup."Pay Type Payment";
        if TEVouchType."Pay Type Payment" <> '' then
          "Pay Type" := TEVouchType."Pay Type Payment";
        "Pay Type Reverse" := TESetup."Pay Type Reverse";
        if TEVouchType."Pay Type Payment Reverse" <> '' then
          "Pay Type Reverse" := TEVouchType."Pay Type Payment Reverse";
        "Post Type" := TEVouchType."Post Type";

        "Liable To Tax" := TEVouchType."Liable To Tax";
        "Business Posting Group" := TEVouchType."Business Posting Group";
        "VAT Business Posting Group" := TEVouchType."VAT Business Posting Group";
        "Product Posting Group" := TEVouchType."Product Posting Group";
        "VAT Product Posting Group" := TEVouchType."VAT Product Posting Group";
        "Business Posting Group Sales" := TEVouchType."Business Posting Group Sales";
        "VAT Bus. Posting Group Sales" := TEVouchType."VAT Bus. Posting Group Sales";
        "Product Posting Group Sales" := TEVouchType."Product Posting Group Sales";
        "VAT Prod.Posting Group Sales" := TEVouchType."VAT Prod.Posting Group Sales";
        "GL-Account Sales" := TEVouchType."GL-Account Sales";

        Validate("VAT Product Posting Group");

        if ("Connected Line" <> 0) and (TEVouchType."Additional Voucher Type" = '') then begin
          TELine.Reset;
          TELine.SetCurrentKey ("Account No.","Part Account No.","Connected Line");
          TELine.SetRange("Account No.","Account No.");
          TELine.SetRange("Part Account No.","Part Account No.");
          TELine.SetRange("Connected Line","Connected Line");
          if TELine.FindSet then
            repeat
              if TELine."Line No." <> "Line No." then begin
                if TEVouchType2.Get(TELine."Voucher Type") then begin
                  if "Voucher Type" <> TEVouchType2."Additional Voucher Type" then begin
                  end;
                end;
              end;
            until TELine.Next = 0;
        end;

        //ChangeLog CRK6.12.139.1 -- START
        if not GuiAllowed or ("Voucher Type" <> xRec."Voucher Type") or (CurrFieldNo = FieldNo("Voucher Type")) or Wizard  then begin
            "Account-Type" := "Account-Type"::"GL-Account";
              case TEVouchType."G/L Account Source" of
              TEVouchType."G/L Account Source"::Employee:
                begin
                  if TEEmployee.Get(TETravel."Employee No.") then;
                  "G/L Account" := TEEmployee."Clearing Account";
                  if TEEmployee."Clearing Account Type" <> TEEmployee."Clearing Account Type"::"G/L Account" then
                    "Account-Type" := "Account-Type"::Vendor;
                end;
              TEVouchType."G/L Account Source"::"Vouch Type":
                "G/L Account" := TEVouchType."G/L Account";
              TEVouchType."G/L Account Source"::"Travel Type":
                begin
                  if TETravel."Travel-Type" <> '' then begin
                    TETravelType.Get(TETravel."Travel-Type");
                    "G/L Account" := TETravelType."G/L Account";
                    "Business Posting Group" := TETravelType."Gen. Business Posting Group";
                    "VAT Business Posting Group" := TETravelType."VAT Business Posting Group";
                    "Product Posting Group" := TETravelType."Product Posting Group";
                    "VAT Product Posting Group" := TETravelType."VAT Product Posting Group";
                  end;
                end;
            end;
        end;
        //ChangeLog CRK6.12.139.1 -- END

        if TEVouchType."Changeoption Amount" <> TEVouchType."Changeoption Amount"::Change  then
          "Source Of Amount" := "Source Of Amount"::"Vouch Rate";

        if (TEVouchType."Additional Voucher Type" <> '') and
          (TEVouchType."Additional VT. Calculation" <> TEVouchType."Additional VT. Calculation"::"Tax Base") and
          (TEVouchType."Additional VT. Calculation" <> TEVouchType."Additional VT. Calculation"::Limiting) then
          if "Line No." <> 0 then
            InsertVouchtype;
        if "Voucher Type" = TETravel."Main Travel Instrument" then begin
          if TERouting.Get(TETravel."Routing/Distance") then
            Amount := TERouting."Kilometers Balanced";
        end;
        TESetup.Get;

        //ChangeLog ID CRK6.12.140.17 -- START
        if "Percentage Substraction" <> 100 then begin
        //ChangeLog ID CRK6.12.140.17 -- END
          "Percentage Substraction" := 0;
          if TETravelType.Get(TETravel."Travel-Type") then begin
             if "Voucher Type" = TESetup."Voucher Type PIK Breakfast" then begin
               if TETravelType."Payment in Kind Mode" = TETravelType."Payment in Kind Mode"::"Substraction in Percentage Dayrate" then begin
                 "Percentage Substraction" := TETravelType."Payment In Kind Breakfast %";
               end;
               if TETravelType."Payment in Kind Mode" = TETravelType."Payment in Kind Mode"::"Substraction Breakfastcost" then begin
                 "Percentage Substraction" := 100;
               end;
             end;
             if "Voucher Type" = TESetup."Voucher Type PIK Lunch" then begin
               if TETravelType."Payment in Kind Mode" = TETravelType."Payment in Kind Mode"::"Substraction in Percentage Dayrate" then begin
                 "Percentage Substraction" := TETravelType."Payment In Kind Lunch %";
               end;
             end;
             if "Voucher Type" = TESetup."Voucher Type PIK Dinner" then begin
               if TETravelType."Payment in Kind Mode" = TETravelType."Payment in Kind Mode"::"Substraction in Percentage Dayrate" then begin
                 "Percentage Substraction" := TETravelType."Payment In Kind Dinner %";
               end;
             end;
             IfIsPIKSetPercentageToZero(Date,"Account No.","Voucher Type","Percentage Substraction");

          end;
        //ChangeLog ID CRK6.12.140.17 -- START
        end;
        //ChangeLog ID CRK6.12.140.17 -- END

        if (TEVouchType."G/L Account Source" = TEVouchType."G/L Account Source"::"Array") or
           (TEVouchType."Posting Groups from Country")  then begin
          "G/L Account" := TEVouchType."G/L Account";
          if TETravel.Get("Account No.","Part Account No.") then
            GetHeaderdata(TETravel,Rec,true);
            VouchTypeMatrix(Rec,TETravel."Travel-Type");

        end;

        // START KVS001.stw
        OnBeforeCalculation(Rec,TEVouchType);
        // STOP KVS001.stw

        if TETravel.Get("Account No.","Part Account No.") then
          GetHeaderdata(TETravel,Rec,true);

        TEPartTravel.Reset;
        TEPartTravel.SetCurrentKey
            ("Table No.","Account No.","Part Account No.","Line No.","Date From","Time From");
        TEPartTravel.SetRange("Table No.",5050275);
        TEPartTravel.SetRange("Account No.","Account No.");
        TEPartTravel.SetRange("Part Account No.","Part Account No.");
        TEPartTravel.SetRange("Line No.",0);
        TEPartTravel.SetFilter("Date From",'<=%1',Date);
        TEPartTravel.SetFilter("Date Until",'>=%1',Date);
        TEPartTravel.SetRange("Table-Type",TEPartTravel."Table-Type"::"Part-Travel");
        if TEVouchType.Get("Voucher Type") then;

        if TEEmployee.Get("Employee No.") then;
        if (("Voucher Type" =  TESetup."Voucher Type Hotel w/o Breakf.") or
          ("Voucher Type" =  TESetup."Voucher Type Hotel w. Breakf.") or
          ("Voucher Type" =  TESetup."VoucherType Htl. w/o Brkf. ab.") or
          ("Voucher Type" =  TESetup."Voucher Type Htl. w. Brkf. abr") or
          ("Voucher Type" = TEEmployee."Vouch Type Boarding") or
          (TEVouchType."Legal Voucher Type" = TEVouchType."Legal Voucher Type"::"Breakfast Deduction")) and
          (Date <> 0D) then begin
          TEPartTravel.SetFilter(TEPartTravel."Date From",'<=%1',CalcDate('<-1D>',Date));
          TEPartTravel.SetFilter(TEPartTravel."Date Until",'>=%1',CalcDate('<-1D>',Date));
        end;
        if TEPartTravel.FindLast then
           if TECountry.Get(TEPartTravel."Country Code") and ("Voucher Type" <> TETravel."Voucher Type Lodging") then
             "Country Code" := TEPartTravel."Country Code";

        TestField("Country Code");

        if ("Voucher Type" = TESetup."Voucher Type PIK Breakfast") or
          ("Voucher Type" = TESetup."Voucher Type PIK Lunch") or
          ("Voucher Type" = TESetup."Voucher Type PIK Dinner") then begin
          TELine2.Reset;
          TELine2.SetRange("Account No.","Account No.");
          TELine2.SetRange("Part Account No.","Part Account No.");
          TELine2.SetRange(Date,Date);
          TELine2.SetRange("Voucher Type",TETravel."Voucher Type Lodging");
          if TELine2.FindLast then begin
            "Country Code" := TELine2."Country Code";
            Validate("Country Code");
          end;
        end;

        if "Work Order" <> '' then begin
          "Account Type" := "Account Type"::Arbeitsauftrag;
          "G/L Account" := "Work Order";
        end;

        NewCalculation(false);

        CallAccount;
        GetDimInformation(DimTable,DimCode);
        CreateDim(DimTable,DimCode);
        PartAccountLineHooks.ErrorIfVoucherDateIsTooOld(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        CallVouchtype();
        if TEVouchType.Blocked then
          Error(VoucherTypeBlockedErr);

        PartAccountLineHooks.CheckFlatRateAccomodation(Rec);
        #6..30
        #33..130
            PartAccountLineHooks.InsertVouchtype(Rec);
        #132..184
        TEPartTravel.SetCurrentKey("Table No.","Account No.","Part Account No.","Line No.","Date From","Time From");
        TEPartTravel.SetRange("Table No.",DATABASE::"CRK Splitting");
        #188..237
        */
        //end;


        //Unsupported feature: Code Modification on ""Currency Code"(Field 15).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestField("Voucher Type");
        CallVouchtype;
        if TEVouchType."Changeoption Amount" = TEVouchType."Changeoption Amount"::"No Change" then
          if "Currency Code" <> '' then
             Error(Text003);
        NewCalculation(false);
        //CRK7.12.144.02 start

        if (TEVouchType."Additional Voucher Type" <> '') and ("Line No." <> 0) then begin
           if "Connected Line" <> 0 then begin
             TELine.Reset;
             TELine.SetCurrentKey ("Account No.","Part Account No.","Connected Line");
             TELine.SetRange("Account No.","Account No.");
             TELine.SetRange("Part Account No.","Part Account No.");
             TELine.SetRange("Connected Line","Connected Line");
             if TELine.FindSet then
               repeat
                 if TELine."Line No." <> "Line No." then begin
                   TELine."Currency Code" := "Currency Code";
                   TELine."Currency Factor" := "Currency Factor";
                   TELine.NewCalculation(true);
                   if TELine.Modify(true) then;
                 end;
               until TELine.Next = 0;
          end;
        end;
        //CRK7.12.144.02 end
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6

        PartAccountLineHooks.UpdateCurrencyInConnectedLines(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on "Amount(Field 17).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TESetup.Get;
        ActiveUser := UpperCase(UserId);

        #4..15
          AmountChanged := true
        else
          AmountChanged := false;
        if (TEVouchType."Additional Voucher Type" <> '')  and ((CurrFieldNo = FieldNo(Amount)) or Wizard)
          and ("Line No." <> 0) then begin
          if TEVouchType.Split = true then begin
            CalculatePercentage(TEVouchType,Percentage1,Percentage2,TETravel.Kilometers);
            if (TEVouchType.Key > 0) and (TEVouchType.Key < 100) then begin
              Amount := Amount  * Percentage1 / 100;
              if "Connected Line" <> 0 then begin
        #26..44
                    end;
                  until TELine.Next = 0;
              end else begin
                InsertVouchtype;
              end;
              Amount := Round(Amount,0.01);
            end;
          end;
        end;
        if (TEVouchType."Additional VT. Calculation" = TEVouchType."Additional VT. Calculation"::Balance)   then
          InsertVouchtype;
        if (TEVouchType."Additional VT. Calculation" = TEVouchType."Additional VT. Calculation"::"Tax Amount")   then
            AmountChanged := true;

        #59..94

        if TESetup."Check Hotelcosts FlatRate" then
          CheckHotelFlatRate;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..18
        if (TEVouchType."Additional Voucher Type" <> '')  and ((CurrFieldNo = FieldNo(Amount)) or Wizard) and ("Line No." <> 0) then begin
          if TEVouchType.Split then begin
            PartAccountLineHooks.CalculatePercentage(Rec,TEVouchType,Percentage1,Percentage2,TETravel.Kilometers);
        #23..47
                PartAccountLineHooks.InsertVouchtype(Rec);
        #49..54
          PartAccountLineHooks.InsertVouchtype(Rec);
        #56..97
        */
        //end;


        //Unsupported feature: Code Modification on ""Pay Type"(Field 21).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalcFields("Payroll Version");
        if "Payroll Version" = "Payroll Version"::Lessor then
          PayLessor.LookupPayType("Pay Type");
        if "Payroll Version" = "Payroll Version"::Napa then
          PayNapa.LookupPayType("Pay Type");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        WagePostingFacade.LookupPayType("Pay Type");
        */
        //end;


        //Unsupported feature: Code Insertion on ""Pay Type"(Field 21)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        WagePostingFacade.CheckPayType("Pay Type");
        */
        //end;


        //Unsupported feature: Code Modification on ""Pay Type Reverse"(Field 22).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalcFields("Payroll Version");
        if "Payroll Version" = "Payroll Version"::Lessor then
          PayLessor.LookupPayType("Pay Type Reverse");
        if "Payroll Version" = "Payroll Version"::Napa then
          PayNapa.LookupPayType("Pay Type Reverse");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        WagePostingFacade.LookupPayType("Pay Type Reverse");
        */
        //end;


        //Unsupported feature: Code Insertion on ""Pay Type Reverse"(Field 22)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        WagePostingFacade.CheckPayType("Pay Type Reverse");
        */
        //end;


        //Unsupported feature: Code Modification on ""Paid By"(Field 38).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if TEEmployee.Get("Employee No.") then;
        CallVouchtype;
        if "Paid By" = "Paid By"::"Credit Card 1" then
        #4..6
          if TEEmployee."Credit Card 2 Description" = '' then
            Error(Text036);

        if "Liable To Tax"  and ("Paid By" > "Paid By"::Private) then
          Error(Text014, "Voucher Type");

        if (TEVouchType."Payed By Not Changeable") and (CurrFieldNo = FieldNo("Paid By")) then
          Error(Text039);

        RecalculateAmounts(Rec,true);
        Source := Source::Manual;

        if (TEVouchType."Additional Voucher Type" <> '') and ("Line No." <> 0) and ("Connected Line" <> 0) then begin
        #20..40
          end;
        end;
        NewCalculation(false);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..9
        if "Liable To Tax"  and ("Paid By" = "Paid By"::Employer) then
        #11..15
        PartAccountLineHooks.RecalculateAmounts(Rec,true);
        #17..43
        */
        //end;


        //Unsupported feature: Code Modification on "Quantity(Field 39).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CallVouchtype;
        CallTravel;
        Checkboarding(false,"Account No.","Part Account No.");

        //IF Quantity = 0 THEN
          //ERROR(Text030);
        if (TEVouchType."Additional Voucher Type" <> '') and
           (TEVouchType."Additional VT. Calculation" <> TEVouchType."Additional VT. Calculation"::"Tax Base") and
           (TEVouchType."Additional VT. Calculation" <> TEVouchType."Additional VT. Calculation"::Limiting) then
           if ("Line No." <> 0) or (TEVouchType."Maximal Quantity" <> 0) then
             InsertVouchtype;
        if (TEVouchType."Maximal Quantity" <> 0) and (TEVouchType."Additional Voucher Type" = '')  then begin
          if Quantity > TEVouchType."Maximal Quantity" then begin
            Message(StrSubstNo(Text031,"Voucher Type"));
            Quantity := TEVouchType."Maximal Quantity";
          end;
        end;

        RecalculateAmounts(Rec,true);

        if Quantity <> xRec.Quantity then
          Validate("VAT %");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        if (TEVouchType."Additional Voucher Type" <> '') and
           (TEVouchType."Additional VT. Calculation" <> TEVouchType."Additional VT. Calculation"::"Tax Base") and
           (TEVouchType."Additional VT. Calculation" <> TEVouchType."Additional VT. Calculation"::Limiting)
        then
          if ("Line No." <> 0) or (TEVouchType."Maximal Quantity" <> 0) then
            PartAccountLineHooks.InsertVouchtype(Rec);
        #12..18
        PartAccountLineHooks.RecalculateAmounts(Rec,true);
        #20..22
        */
        //end;


        //Unsupported feature: Code Modification on ""Paid Amount (LCY)"(Field 41).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "Paid Amount (LCY)" <> xRec."Paid Amount (LCY)" then
          RecalculateAmounts(Rec,true);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if "Paid Amount (LCY)" <> xRec."Paid Amount (LCY)" then
          PartAccountLineHooks.RecalculateAmounts(Rec,true);
        */
        //end;


        //Unsupported feature: Code Modification on ""Tax Free Amount (LCY)"(Field 42).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (not "Liable To Tax") and ("Tax Free Amount (LCY)" <> 0) then
          Error(Text015 + Text016);
        if "Tax Free Amount (LCY)" <> xRec."Tax Free Amount (LCY)" then
          RecalculateAmounts(Rec,true);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
          PartAccountLineHooks.RecalculateAmounts(Rec,true);
        */
        //end;


        //Unsupported feature: Code Modification on ""Liable To Tax"(Field 43).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CallVouchtype;
        TESetup.Get;
        if (TEVouchType."Liable To Tax" = true) and (TESetup."Voucher Type PIK Breakfast" <> "Voucher Type")  and
        #4..8

        NewCalculation(false);

        RecalculateAmounts(Rec,true);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
        PartAccountLineHooks.RecalculateAmounts(Rec,true);
        */
        //end;
        // field(1010; HISSuppressShow; Boolean)
        // {
        //     Caption = 'Suppress show';
        //     Description = 'wird aus der Stufe in die Belegzeile übernommen und hat im Standard keine weitere Funktionalität; kann für Filterungen in eigenen Pages verwendet werden';
        // }
        // field(1020; HISShowAtDocumentEntry; Boolean)
        // {
        //     CalcFormula = Lookup ("CRK Voucher Type".ShowAtDocumentEntry WHERE ("No." = FIELD ("Voucher Type")));
        //     Caption = 'Show at document entry';
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CallTravel;
    CallAccount;
    TESetup.Get;
    if TETravelType.Get(TETravel."Travel-Type") then begin
      if TETravelType."Limiting Payment In Kind" = TETravelType."Limiting Payment In Kind"::"Rest Payment in Kind" then begin
        if ("Voucher Type" = TESetup."Voucher Type PIK Breakfast") or
           ("Voucher Type" = TESetup."Voucher Type PIK Lunch") or
           ("Voucher Type" = TESetup."Voucher Type PIK Dinner") then begin
           if (TETravel."Departure Date" <> 0D) and (TETravel."Arrival Time" <> 0T) and (TETravel."Arrival Date" <> 0D)
             and (TETravel."Departure Time" <> 0T) then begin
             Delete;
             TETravel.PIKRecalculation;
             TETravel.PIKTaxRecalculation(Rec);
             Insert;
           end;
        end;
      end;
    end;

    TEAccount.CheckChangeAuthorization;
    if "Voucher Type" <> '' then begin
      CallVouchtype;
      if ("Connected Line" <> 0) and (TEVouchType."Additional Voucher Type" <> '') then begin
        TELine.Reset;
        TELine.SetCurrentKey ("Account No.","Part Account No.","Connected Line");
        TELine.SetRange("Account No.","Account No.");
        TELine.SetRange("Part Account No.","Part Account No.");
        TELine.SetRange("Connected Line","Connected Line");
        if TELine.Find('-') then
          repeat
            if TELine."Line No." <> "Line No." then begin
              TELine.Delete;
              TESplitting.Reset;
              TESplitting.SetRange("Table No.",5050256);
              TESplitting.SetRange("Account No.",TELine."Account No.");
              TESplitting.SetRange("Part Account No.",TELine."Part Account No.");
              TESplitting.SetRange(TESplitting."Line No.",TELine."Line No.");
              TESplitting.DeleteAll;
            end;
          until TELine.Next = 0;
      end;
      if ("Connected Line" <> 0) and (TEVouchType."Additional Voucher Type" = '') then begin
        TELine.Reset;
        TELine.SetCurrentKey ("Account No.","Part Account No.","Connected Line");
        TELine.SetRange("Account No.","Account No.");
        TELine.SetRange("Part Account No.","Part Account No.");
        TELine.SetRange("Connected Line","Connected Line");
        if TELine.Find('-') then
          repeat
            if TELine."Line No." <> "Line No." then begin
              TELine."Connected Line" := 0;
              TELine.Modify;
            end;
          until TELine.Next = 0;
      end;
    end;
    PartAccountHooks.CheckApproval(TETravel,"Total Amount (LCY)" * -1);
    TEDim.DeleteTEDim(5050256,"Account No.","Part Account No.","Line No.");
    TEComment.Reset;
    TEComment.SetRange("Table ID",5050256);
    TEComment.SetRange("Account No.","Account No.");
    TEComment.SetRange("Part Account No.","Part Account No.");
    TEComment.SetRange("Part Account Line No.","Line No.");
    TEComment.DeleteAll;
    TESplitting.Reset;
    TESplitting.SetRange("Table No.",5050256);
    TESplitting.SetRange("Account No.","Account No.");
    TESplitting.SetRange("Part Account No.","Part Account No.");
    TESplitting.SetRange(TESplitting."Line No.","Line No.");
    TESplitting.DeleteAll;

    {IF ("Voucher Type" = TETravel."Voucher Type Lodging") OR TEVouchType.Accomodation THEN BEGIN
      IF DELETE(FALSE) THEN;
      TETravel."Departure Date" := Date;
      TETravel."Arrival Date" := Date;
      TETravel.CheckMultiJournals(TETravel,TETravel,1);
      IF INSERT(FALSE) THEN;
    END; }
    TESetup.Get;
    ActiveUser := UpperCase(UserId);
    TEEmployee2.SetRange("User ID",ActiveUser);
    if TEEmployee2.FindFirst() then begin
      if ("Voucher Type" = TESetup."Voucher Type Advance Payment") and
         (TESetup."Change Payment in Advance" = TESetup."Change Payment in Advance"::Proofed) then
        if not TEEmployee2.Administrator then
          Error(Text041);
    end;

    if "Invoice No." <> '' then
        if not TEEmployee2.Administrator then
            Error('Air Plus Einträge dürfen nicht geändert werden')
        else begin
          if not Confirm('Wollen Sie eine Airplus-Abrechnung löschen?',false) then
             Error('Prozess abgebrochen');
        end;

    DocumentHooks.DeleteAllDocumentsPartAccLine(Rec);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..57
    DeleteRelatedRecords();

    #79..95
    */
    //end;


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TESetup.Get;
    ActiveUser := UpperCase(UserId);

    CallAccount;
    Wizard := false;
    TEAccount.CheckChangeAuthorization;
    CallTravel;
    CallVouchtype;
    "Last Date Modified" := Today;
    "Modified By" := ActiveUser;
    Source := Source::Manual;
    PartAccountHooks.CheckApproval(TETravel,("Total Amount (LCY)" - xRec."Total Amount (LCY)"));
    if TEVouchType."Additional VT. Calculation" = TEVouchType."Additional VT. Calculation"::"Tax Base" then begin
      TELine.Reset;
      TELine.SetRange("Account No.","Account No.");
      TELine.SetRange("Part Account No.","Part Account No.");
      TELine.SetRange("Voucher Type",TEVouchType."Additional Voucher Type");
      TELine.SetRange(Date,Date);
      if TELine.Find ('-') then begin
        repeat
          TELine.Delete(true);
          "Tax Free Amount (LCY)" := TELine."Tax Free Amount (LCY)";
        until TELine.Next = 0;
      end else begin
        TELine.Init;
        TELine."Account No." := "Account No.";
        TELine."Part Account No." := "Part Account No.";
        TELine.Date := Date;
        TELine.Quantity := 1;
        TELine."Country Code" := "Country Code";
        TELine."Time From" := "Time From";
        TELine."Time Until" := "Time Until";
        TELine."Voucher Type" := TEVouchType."Additional Voucher Type";
        TELine.Validate("Time Until");
        TELine.Validate("Voucher Type");
        "Tax Free Amount (LCY)" := TELine."Tax Free Amount (LCY)" ;
      end;
      RecalculateAmounts(Rec,false);
    end;
    if ("Voucher Type" = TETravel."Voucher Type Lodging") or TEVouchType.Accomodation then begin
      Modify(false);
      TETravel.CheckMultiJournals(TETravel,TETravel,1);
    end;

    if TETravelType.Get(TETravel."Travel-Type") then begin
      if TETravelType."Limiting Payment In Kind" = TETravelType."Limiting Payment In Kind"::"Rest Payment in Kind" then begin
        if ("Voucher Type" = TESetup."Voucher Type PIK Breakfast") or
           ("Voucher Type" = TESetup."Voucher Type PIK Lunch") or
           ("Voucher Type" = TESetup."Voucher Type PIK Dinner") then begin
           if (TETravel."Departure Date" <> 0D) and (TETravel."Arrival Time" <> 0T) and (TETravel."Arrival Date" <> 0D)
             and (TETravel."Departure Time" <> 0T) then begin
              TETravel.PIKRecalculation;
              TETravel.PIKTaxRecalculation(Rec);
           end;

        end;
      end;
    end;
    TESetup.Get;
    ActiveUser := UpperCase(UserId);
    TEEmployee2.SetRange("User ID",ActiveUser);
    if TEEmployee2.FindFirst() then begin
      if ("Voucher Type" = TESetup."Voucher Type Advance Payment") and
         (TESetup."Change Payment in Advance" = TESetup."Change Payment in Advance"::Proofed) then
        if not TEEmployee2.Administrator then
          Error(Text041);
    end;

    if "Invoice No." <> '' then
        if not TEEmployee2.Administrator then
            Error('Air Plus Einträge dürfen nicht geändert werden')
        else begin
          if not Confirm('Wollen Sie einen Airpluseintrag ändern',false) then
             Error('Prozess abgebrochen');
        end;
    PercentageDimension;
    "Dimension Set ID" := UpdTEPostingBuffer(5050256,"Account No.","Part Account No.","Line No.");

    if (TEVouchType."Additional Voucher Type" <> '') and ("Line No." <> 0) then begin
       if "Connected Line" <> 0 then begin
         TELine.Reset;
         TELine.SetCurrentKey ("Account No.","Part Account No.","Connected Line");
         TELine.SetRange("Account No.","Account No.");
         TELine.SetRange("Part Account No.","Part Account No.");
         TELine.SetRange("Connected Line","Connected Line");
         if TELine.FindSet then
           repeat
             if TELine."Line No." <> "Line No." then begin
               TELine."Currency Code" := "Currency Code";
               TELine."Currency Factor" := "Currency Factor";
               TELine.NewCalculation(true);
               if TELine.Modify(true) then;
             end;
           until TELine.Next = 0;
      end;
    end;

    if (TEVouchType."Additional VT. Calculation" = TEVouchType."Additional VT. Calculation"::"Tax Amount") and ("Line No." <> 0) then
      InsertVouchtype;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..37
      PartAccountLineHooks.RecalculateAmounts(Rec,false);
    #39..78
    PartAccountLineHooks.UpdateCurrencyInConnectedLines(Rec);

    if (TEVouchType."Additional VT. Calculation" = TEVouchType."Additional VT. Calculation"::"Tax Amount") and ("Line No." <> 0) then
      PartAccountLineHooks.InsertVouchtype(Rec);
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: lIsDifferentLine) (VariableCollection) on "CalculatePeriod(PROCEDURE 8)".



    //Unsupported feature: Code Modification on "CalculatePeriod(PROCEDURE 8)".

    //procedure CalculatePeriod();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TESetup.Get;
    CallVouchtype;
    if TETravel.Get("Account No.",TELinePar."Part Account No.") then;
    TETravel.CheckException(TETravel,1,NightHours);

    if (TELinePar."Time Until" = 0T) or (TELinePar."Time From" = 0T) then
      TELinePar.Duration := -1;
    if TEVouchType."With Duration" then begin
      CalculateDayLength(TELinePar);
    end;
    if (TELinePar.Date <> 0D) and
       (TELinePar."Time Until" <>0T) and (TELinePar."Time From" <> 0T) then begin
      if (TELinePar."Time Until" < TELinePar."Time From") and not TETravel."Lodging Exception"  then;
        //ERROR(Text020);
      // Überschneidungen suchen
      RecalculatePeriod := false;
      Reset := false;
      Timeuntiltemp := 0T;
      Timefromtemp := 0T;
      TELinePar.Duration := 0;
      TEMPTELine.DeleteAll;
      TEMPTELine.SetCurrentKey(TEMPTELine."Employee No.",TEMPTELine.Date,TEMPTELine."Time From");
      TELine.Reset;
      TELine.SetCurrentKey("Employee No.",Date,"Time From");
      TELine.SetRange(Date,Date);
      TELine.SetRange("Employee No.","Employee No.");
      if TELine.Find('-') then
        repeat
          TEMPTELine := TELine;
          if TEMPTELine.Insert then;
        until TELine.Next = 0;
      TEPostedLine.Reset;
      TEPostedLine.SetCurrentKey("Employee No.",Date,"Time From");
      TEPostedLine.SetRange(Date,Date);
      TEPostedLine.SetRange("Employee No.","Employee No.");
      if TEPostedLine.Find('-') then
        repeat
          TEMPTELine.TransferFields(TEPostedLine);
          if TEMPTELine.Insert then
            TEMPTELine.InsertSplitting;
        until TEPostedLine.Next = 0;

      if TEEmployee.Get("Employee No.") then
        if TEEmployee."Duration Calculation" <> TESetup."Duration Calculation" then
          TESetup."Duration Calculation" := TEEmployee."Duration Calculation";
      case TESetup."Duration Calculation" of
        TESetup."Duration Calculation"::Austria:        //nach österreichischem Recht
          begin
            TELinePar.Duration := 0;
            if TELinePar."Time Until" <> 0T then
              TELinePar.Duration := (TELinePar."Time Until" - TELinePar."Time From") / 3600000;



            Timeuntilcomp := 0T;
            TEMPTELine.SetCurrentKey("Employee No.",Date,"Time From","Staff Car");
            TEMPTELine.SetRange(Date,Date);
            TEMPTELine.SetRange("Employee No.","Employee No.");
            DayDuration := 0;
            if TEMPTELine.Find ('+') then
              repeat
                if TEMPTELine."Time Until" <> 0T then
                  DayDuration := (TEMPTELine."Time Until" - TEMPTELine."Time From") / 3600000 + DayDuration;
              until TEMPTELine.Next(-1) = 0;
            if DayDuration <= 3 then begin
              TELinePar.Duration := -1;
              exit;
            end;
            RestDuration := 0;
            ChangeCountry := false;
            if TEMPTELine.Find ('-') then
              repeat
                if TECountry.Get(TELinePar."Country Code") then
                  if TECountry.Abroad then
                    Abroad := true
                  else
                    Abroad := false;

                TEMPTELine.Duration := 0;
                if TEMPTELine."Time Until" <> 0T then
                  TEMPTELine.Duration := (TEMPTELine."Time Until" - TEMPTELine."Time From") / 3600000;
                if (TEMPTELine."Account State" <> TEMPTELine."Account State"::Reversed)
                  and  (TEMPTELine."Time Until" <> 0T) and (TEMPTELine."Time From" <> 0T) and
                  ((TEMPTELine."Account No." <> TELinePar."Account No.") or
                  (TELinePar."Part Account No." <> TEMPTELine."Part Account No.")
                  or (TEMPTELine."Line No." <> TELinePar."Line No.")) then begin
                    if TECountry.Get(TEMPTELine."Country Code") then;
                    if (TEMPTELine."Time From" <= TELinePar."Time From") and TECountry.Abroad then begin
                       RestDuration := (TEMPTELine."Time Until" - TEMPTELine."Time From") / 3600000;
                    end;
                    if not Abroad then
                        RestDuration := (TEMPTELine."Time Until" - TEMPTELine."Time From") / 3600000;
                  if TECountry.Get(TEMPTELine."Country Code") then
                    if (TECountry.Abroad = true) and not ChangeCountry then begin
                      CountryCode := TESetup."Country Code";
                      TEPartTravel.Reset;
                      TEPartTravel.SetCurrentKey
                         ("Table No.","Account No.","Part Account No.","Line No.","Date From","Time From");
                      TEPartTravel.SetRange("Table No.",5050275);
                      TEPartTravel.SetRange("Account No.",TELinePar."Account No.");
                      TEPartTravel.SetRange("Part Account No.",TELinePar."Part Account No.");
                      TEPartTravel.SetRange("Line No.",0);
                      TEPartTravel.SetFilter("Date From",'<=%1',TELinePar.Date);
                      TEPartTravel.SetFilter("Date Until",'>=%1',TELinePar.Date);
                      TEPartTravel.SetRange("Table-Type",TEPartTravel."Table-Type"::"Part-Travel");
                      if TEPartTravel.Find('-') then
                        repeat
                          if (TEPartTravel."Travel-Type" = TEPartTravel."Travel-Type"::Traveltime) and
                             (TEPartTravel."Country Code" <> TEMPTELine."Country Code") then
                             TELinePar."Country Code" := TEMPTELine."Country Code";
                             ChangeCountry := true;
                        until TEPartTravel.Next = 0
                    end;
                end;
              until TEMPTELine.Next = 0;

            if RestDuration >= 12 then
                TELinePar.Duration := 0
            else
                if 12 - RestDuration < TELinePar.Duration then
                  TELinePar.Duration := 12 - RestDuration;

            if TELinePar.Duration  < 0  then
                        TELinePar.Duration := 0;

            TELinePar.Duration := Round(TELinePar.Duration,0.1,'=');
            Roundduration(TELinePar);
          end;

        TESetup."Duration Calculation"::Connection:
          begin
            if TEMPTELine.Find ('-') then
            repeat
              if ((TEMPTELine."Account No." <> TELinePar."Account No.") or
                (TELinePar."Part Account No." <> TEMPTELine."Part Account No.")
                or (TEMPTELine."Line No." <> TELinePar."Line No." )) and
                (TEMPTELine."Account State" <> TEMPTELine."Account State"::Reversed) then
                if (Timeuntiltemp = TEMPTELine."Time From") and (Timeuntiltemp <= TELinePar."Time Until") then begin
                  Timeuntiltemp := TEMPTELine."Time Until";
                  RecalculatePeriod := true;
                  end
                else
                  if TEMPTELine."Time Until" <= TELinePar."Time From" then begin
                    Timefromtemp := TEMPTELine."Time From";
                    Timeuntiltemp := TEMPTELine."Time Until";
                  end else
                    if TEMPTELine."Time From" = TELinePar."Time Until" then
                      Reset := true;
            until TEMPTELine.Next = 0;
            if Reset = true then
              TELinePar.Duration := -1
            else
              if Timeuntiltemp = "Time From"  then begin
                TELinePar.Duration := (TELinePar."Time Until" - Timefromtemp) / 3600000;
                Roundduration(TELinePar);
              end else begin
                TELinePar.Duration := (TELinePar."Time Until" - "Time From") / 3600000;
                Roundduration(TELinePar);
              end;

          end;
        TESetup."Duration Calculation"::Addition:
          begin    //According to law
            TELinePar.Duration := 0;
            Timeuntilcomp := 0T;
            Timefromcomp := 0T;
            CountryCode := '';
            TEMPTELine.SetRange(Date,TELinePar.Date);
            if TEMPTELine.Find ('-') then
              repeat
                if (TEMPTELine."Account State" <> TEMPTELine."Account State"::Reversed)
                  and  (TEMPTELine."Time Until" <> 0T) and (TEMPTELine."Time From" <> 0T) and
                  ((TEMPTELine."Account No." <> TELinePar."Account No.") or
                  (TELinePar."Part Account No." <> TEMPTELine."Part Account No.")
                  or (TEMPTELine."Line No." <> TELinePar."Line No.")) then begin
                  CheckMidnightRule(TEMPTELine,Duration1,Midnightrule,Timeuntilcomp,Timefromcomp);
                  //MESSAGE('%1 %2 %3 %4',Duration1,Midnightrule,TELinePar.Date,TELinePar.Duration);
                  if Midnightrule = true then begin
                    TELinePar.Duration := TELinePar.Duration + Duration1;

                  end else begin
                    if TEMPTELine."Time Until" <  TEMPTELine."Time From" then
                      Timecomp := 000000T
                    else
                      Timecomp :=  TEMPTELine."Time From";
                    TELinePar.Duration := TELinePar.Duration + ((TEMPTELine."Time Until" - Timecomp) / 3600000);
                    Timeuntilcomp := TEMPTELine."Time Until";
                  end;
                  if TECountry.Get(TEMPTELine."Country Code") then
                    if TECountry.Abroad = true then begin
                      CountryCode := TESetup."Country Code";
                      TEPartTravel.Reset;
                      TEPartTravel.SetCurrentKey
                         ("Table No.","Account No.","Part Account No.","Line No.","Date From","Time From");
                      TEPartTravel.SetRange("Table No.",5050275);
                      TEPartTravel.SetRange("Account No.",TELinePar."Account No.");
                      TEPartTravel.SetRange("Part Account No.",TELinePar."Part Account No.");
                      TEPartTravel.SetRange("Line No.",0);
                      TEPartTravel.SetFilter("Date From",'<=%1',TELinePar.Date);
                      TEPartTravel.SetFilter("Date Until",'>=%1',TELinePar.Date);
                      TEPartTravel.SetRange("Travel-Type",TEPartTravel."Travel-Type"::Business);
                      TEPartTravel.SetRange("Table-Type",TEPartTravel."Table-Type"::"Part-Travel");
                      if TEPartTravel.Find('-') then
                        repeat
                          if (TEPartTravel."Travel-Type" = TEPartTravel."Travel-Type"::Business) and
                             (TEPartTravel."Country Code" = TEMPTELine."Country Code") then
                             CountryCode := TEPartTravel."Country Code";
                        until TEPartTravel.Next = 0
                      else
                        CountryCode := TEMPTELine."Country Code";
                    end;
                end;
              until TEMPTELine.Next = 0;
            CheckMidnightRule(Rec,Duration1,Midnightrule,TimeUntil2,Timefromcomp);

            if Midnightrule = true then begin
              TELinePar.Duration := TELinePar.Duration + Duration1;

              if (Timeuntilcomp > TimeUntil2)  then begin
                TELinePar.Duration := -1;
              end;
              //Problem zwei Reisen enden zur gleichen Zeit, eine Zeit ist aber bei Hin- und Rückfahrt identisch
              if (Timeuntilcomp = "Time Until") then
                if (TELinePar."Time From" = TELinePar."Time Until") and (TELinePar."Time From" <= 235959T) then
                  TELinePar.Duration := -1;

            end else begin
              TELinePar.Duration := TELinePar.Duration + (("Time Until" - "Time From") / 3600000);
              if (Timeuntilcomp > "Time Until")  then
                TELinePar.Duration := -1;
              //Problem zwei Reisen enden zur gleichen Zeit, eine Zeit ist aber bei Hin- und Rückfahrt identisch
             if (Timeuntilcomp = "Time Until") then
                if (TELinePar."Time From" = TELinePar."Time Until") and (TELinePar."Time From" <= 235959T) then
                  TELinePar.Duration := -1;
            end;
            TELinePar.Duration := Round(TELinePar.Duration,0.01,'>');
            Roundduration(TELinePar);

            //Tageslänge auf über 24 Stunden heben, wegen Abrundung Bayern
            if TELinePar.Duration > 24 then
               TELinePar.Duration := 23;
            if TELinePar.Duration = 24 then
               TELinePar.Duration := 25;
            if TECountry.Get(TELinePar."Country Code") then
              if not TECountry.Abroad then
                if (CountryCode <> '') and (Source = Source::Automatic)  then;
                  //TELinePar."Country Code" := CountryCode;

          end;


        TESetup."Duration Calculation"::Single:
          begin
            CheckMidnightRule(Rec,Duration1,Midnightrule,TimeUntil2,Timefromcomp);
            if not Midnightrule then begin
               TELinePar.Duration := (TELinePar."Time Until" - TELinePar."Time From") / 3600000;
               Roundduration(TELinePar);
            end else
               TELinePar.Duration := Duration1;
            TELinePar.Duration := Round(TELinePar.Duration,0.01,'>');
            Roundduration(TELinePar);
        //Tageslänge auf über 24 Stunden heben, wegen Abrundung Bayern
            if TELinePar.Duration = 24 then
               TELinePar.Duration := 25;
          end;
        TESetup."Duration Calculation"::Partition:  //Aufteilung nach Anteilen, wie vor 1999
          begin
            TELinePar.Duration := 0;
            Timeuntilcomp := 0T;
            TEMPTELine.SetRange(Date,Date);
            if TEMPTELine.Find ('-') then
              repeat
                if (TEMPTELine."Account State" <> TEMPTELine."Account State"::Reversed)
                  and  (TEMPTELine."Time Until" <> 0T) and (TEMPTELine."Time From" <> 0T) and
                  ((TEMPTELine."Account No." <> TELinePar."Account No.") or
                  (TELinePar."Part Account No." <> TEMPTELine."Part Account No.")
                  or (TEMPTELine."Line No." <> TELinePar."Line No.")) then begin
                  CheckMidnightRule(TEMPTELine,Duration1,Midnightrule,TimeUntil2,Timefromcomp);
                  if not Midnightrule then begin
                    TELinePar.Duration := TELinePar.Duration + ((TEMPTELine."Time Until" - TEMPTELine."Time From") / 3600000);
                    Timeuntilcomp := TEMPTELine."Time Until";
                  end else begin
                    TELinePar.Duration := TELinePar.Duration + Duration1;
                    Timeuntilcomp := TimeUntil2;
                  end;
                end;
              until TEMPTELine.Next = 0;
            CheckMidnightRule(TELinePar,Duration1,Midnightrule,Timeuntilcomp,Timefromcomp);
            if Midnightrule then
              TELinePar.Duration := TELinePar.Duration + Duration1
            else
              TELinePar.Duration := TELinePar.Duration + ((TELinePar."Time Until" - TELinePar."Time From") / 3600000);
            TELinePar.Duration := Round(TELinePar.Duration,0.01,'>');
            Roundduration(TELinePar);
          end;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..7
    if TEVouchType."With Duration" then
      CalculateDayLength(TELinePar);
    if (TELinePar.Date <> 0D) and (TELinePar."Time Until" <>0T) and (TELinePar."Time From" <> 0T) then begin
      //IF (TELinePar."Time Until" < TELinePar."Time From") AND NOT TETravel."Lodging Exception" THEN
      //  ERROR(Text020);
      // Überschneidungen suchen
    #17..24
      TELine.SetRange("Employee No.","Employee No.");
      TELine.SetRange(Date,Date);
    #27..52
    #55..137
                if (Timeuntiltemp = TEMPTELine."Time From") and (Timeuntiltemp <= TELinePar."Time Until") then
                  Timeuntiltemp := TEMPTELine."Time Until"
    #142..168
            TEMPTELine.SetFilter("Account State",'<>%1',TEMPTELine."Account State"::Reversed);
            if TEMPTELine.Find ('-') then
              repeat
                lIsDifferentLine := (TEMPTELine."Account No." <> TELinePar."Account No.") or (TEMPTELine."Part Account No." <> TELinePar."Part Account No.") or (TEMPTELine."Line No." <> TELinePar."Line No.");
                if (TEMPTELine."Time Until" <> 0T) and (TEMPTELine."Time From" <> 0T) and lIsDifferentLine then begin
                  CheckMidnightRule(TEMPTELine,Duration1,Midnightrule,Timeuntilcomp,Timefromcomp);
                  //MESSAGE('%1 %2 %3 %4',Duration1,Midnightrule,TELinePar.Date,TELinePar.Duration);
                  if Midnightrule then
                    TELinePar.Duration += Duration1
                  else begin
    #182..184
                      Timecomp := TEMPTELine."Time From";
                    TELinePar.Duration += ((TEMPTELine."Time Until" - Timecomp) / 3600000);
                    Timeuntilcomp := TEMPTELine."Time Until";
                  end;

                  if TECountry.Get(TEMPTELine."Country Code") then
                    if TECountry.Abroad then begin
                      CountryCode := TESetup."Country Code";
                      TEPartTravel.Reset;
                      TEPartTravel.SetCurrentKey("Table No.","Account No.","Part Account No.","Line No.","Date From","Time From");
                      TEPartTravel.SetRange("Table No.",DATABASE::"CRK Splitting");
    #196..204
                          if (TEPartTravel."Travel-Type" = TEPartTravel."Travel-Type"::Business) and (TEPartTravel."Country Code" = TEMPTELine."Country Code") then
                            CountryCode := TEPartTravel."Country Code";
    #208..215
            if Midnightrule then begin
              TELinePar.Duration += Duration1;
              if (Timeuntilcomp > TimeUntil2)  then
                TELinePar.Duration := -1;
              //Problem: zwei Reisen enden zur gleichen Zeit, eine Zeit ist aber bei Hin- und Rückfahrt identisch
    #223..225
            end else begin
              TELinePar.Duration += (("Time Until" - "Time From") / 3600000);
              if (Timeuntilcomp > "Time Until")  then
                TELinePar.Duration := -1;
              //Problem: zwei Reisen enden zur gleichen Zeit, eine Zeit ist aber bei Hin- und Rückfahrt identisch
              if (Timeuntilcomp = "Time Until") then
    #233..247
          end;
    #251..297
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: lCalculation) (VariableCollection) on "NewCalculation(PROCEDURE 9)".



    //Unsupported feature: Code Modification on "NewCalculation(PROCEDURE 9)".

    //procedure NewCalculation();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TELastLine.Reset;
    TELastLine.SetRange("Account No.","Account No.");
    TELastLine.SetRange("Part Account No.","Part Account No.");
    #4..9
      else
        Date := TELastLine.Date;

    Calculation.NewCalculation(Rec,xRec,TELastLine,AmountChanged);
    UpdateSplitting;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..12
    lCalculation.NewCalculation(Rec,xRec,TELastLine,AmountChanged);
    UpdateSplitting;
    */
    //end;


    //Unsupported feature: Code Modification on "InsertSplitting(PROCEDURE 1113400005)".

    //procedure InsertSplitting();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    tesplitt.SetRange(tesplitt."Table No.",5050255);
    tesplitt.SetRange("Account No.","Account No.");
    tesplitt.SetRange("Part Account No.","Part Account No.");
    #4..12
        else
          tepossplitt."Total Amount Job" := 0;
        Amountcheck := Amountcheck + tepossplitt."Total Amount";
        if not tepossplitt.Insert then
          tepossplitt.Modify;
      until tesplitt.Next = 0;
      tepossplitt."Total Amount" := tepossplitt."Total Amount" +  "Total Amount (LCY)" - Amountcheck;
      tepossplitt.Modify;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..15
        OnAutoCreateSplittingLine(tepossplitt,tesplitt,Rec);
    #16..21
    */
    //end;


    //Unsupported feature: Code Modification on "GetHeaderdata(PROCEDURE 14)".

    //procedure GetHeaderdata();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if aTETravel."Paid By Default" <> aTETravel."Paid By Default"::Undefined    then
      aTELine."Paid By" :=  aTETravel."Paid By Default";
    if aTELine."Voucher Type" <> '' then
    #4..139
      // STOP PSA001.stw

    end;
    if TEVouchType."Chargable To Job" = false then
      aTELine."Job No./Customer" := '';
    aTELine."Employee No." := aTETravel."Employee No.";
    aTELine."Resource No." := aTETravel."Resource No.";
    if aTELine."Expenses Group" = '' then
      aTELine."Expenses Group" := aTETravel."Expenses Group";
    aTELine.Subunit := aTETravel.Subunit;
    #150..162
        aTELine."Reason Code" := TEVouchType."Reason Code";

    OnAfterGetHeaderData(aTETravel,aTELine);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..142

    if not TEVouchType."Chargable To Job" then
      aTELine."Job No./Customer" := '';
    aTELine."Employee No." := aTETravel."Employee No.";
    if aTELine."Resource No." = '' then
      aTELine."Resource No." := aTETravel."Resource No.";
    #147..165
    */
    //end;


    //Unsupported feature: Code Modification on "JobAmountCalculation(PROCEDURE 1113400009)".

    //procedure JobAmountCalculation();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CallTravel;
    if (TETravel."Routing/Distance" <> '') and (TETravel."Voucher Type Driving" = "Voucher Type") then begin
      if TERouting.Get(TETravel."Routing/Distance") then begin
    #4..23
      end;
    end;

    RecalculateAmounts(Rec,true);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..26
    PartAccountLineHooks.RecalculateAmounts(Rec,true);
    */
    //end;


    //Unsupported feature: Code Modification on "InsertTrigger(PROCEDURE 1113400002)".

    //procedure InsertTrigger();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TESetup.Get;
    if "Line No." = 0 then begin
      TELastLine.Reset;
    #4..62
      CallVouchtype;
      if (TEVouchType."Additional Voucher Type" <> '') then begin
        if Insert(false) then;
        InsertVouchtype;
        if (TEVouchType.Split = true) and (TEVouchType.Key > 0) and
          (Source = Source::Manual) then begin
          CalculatePercentage(TEVouchType,Percentage1,Percentage2,TETravel.Kilometers);
          Amount := Amount  * Percentage1 / 100;
          NewCalculation(false);
        end;
        InsertVouchtype;
        if Delete(false) then;
      end else
        if TEVouchType."Additional Voucher Type" = '' then;
    #77..99
          TELine.Validate("Voucher Type");
          "Tax Free Amount (LCY)" := TELine."Tax Free Amount (LCY)";
        end;
        RecalculateAmounts(Rec,false);
      end;
    end;
    PartAccountHooks.CheckApproval(TETravel,"Total Amount (LCY)");
    #107..117
    //MESSAGE("Shortcut Dimension 1 Code");
    InsertSplitting;
    //MESSAGE("Shortcut Dimension 1 Code");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..65
        PartAccountLineHooks.InsertVouchtype(Rec);
        if TEVouchType.Split and (TEVouchType.Key > 0) and (Source = Source::Manual) then begin
          PartAccountLineHooks.CalculatePercentage(Rec,TEVouchType,Percentage1,Percentage2,TETravel.Kilometers);
          Amount := Amount * Percentage1 / 100;
          NewCalculation(false);
        end;
        PartAccountLineHooks.InsertVouchtype(Rec);
    #74..102
        PartAccountLineHooks.RecalculateAmounts(Rec,false);
    #104..120
    */
    //end;


    //Unsupported feature: Code Modification on "CallTravel(PROCEDURE 3)".

    //procedure CallTravel();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if (TETravel."Account No." <> "Account No.") or (TETravel."Part Account No." <> "Part Account No.") then  begin
      if TETravel.Get("Account No.","Part Account No.") then;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    if (TETravel."Account No." <> "Account No.") or (TETravel."Part Account No." <> "Part Account No.") then
      if TETravel.Get("Account No.","Part Account No.") then;
    */
    //end;

    //Unsupported feature: Property Deletion (Local) on "CheckSingleday(PROCEDURE 1113400025)".


    //Unsupported feature: Property Modification (Name) on "CheckSingleday(PROCEDURE 1113400025)".



    //Unsupported feature: Code Modification on "CheckSingleday(PROCEDURE 1113400025)".

    //procedure CheckSingleday();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    Traveldays := Traveldays::SeveralDays;

    if pTETravel."Arrival Date" - pTETravel."Departure Date" = 1 then
       if not CalculateAccomodation(pTETravel) then
          if pTETravel."Arrival Time" < 080000T then
             Traveldays := Traveldays::SingleDay;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    PartAccountLineHooks.DeleteRelatedRecords(Rec);
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: lPartAccountLine) (VariableCollection) on "CalculateDayLength(PROCEDURE 1113400015)".



    //Unsupported feature: Code Modification on "CalculateDayLength(PROCEDURE 1113400015)".

    //procedure CalculateDayLength();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    Parline.Duration := 0;
    Duration1 := 0;
    TELine.Reset;
    TELine.SetRange("Employee No.",Parline."Employee No.");
    TELine.SetRange(Date,Parline.Date);
    TELine.SetFilter("Time From",'<>%1',0T);
    if TELine.Find('-') then
      repeat
        CheckMidnightRule(TELine,Duration1,Midnightrule,TELine."Time Until",TELine."Time From");

        if Midnightrule = true then begin
          Parline.Duration := Parline.Duration + Duration1
        end else begin
          Parline.Duration := Parline.Duration + ((TELine."Time Until" - TELine."Time From") / 3600000);
        end;
      until TELine.Next = 0;
    if TEVouchType.Get(Parline."Voucher Type") then begin
      if TEVouchType."Additional Voucher Type" = '' then begin
        if Parline."Connected Line" <> 0 then begin
          Vouchbuffer := '';
          TELine.Reset;
          TELine.SetRange("Account No.",Parline."Account No.");
          TELine.SetRange("Part Account No.",Parline."Part Account No.");
          TELine.SetRange("Connected Line",Parline."Connected Line");
          TELine.SetFilter("Voucher Type",'<>%1',Parline."Voucher Type");
          if TELine.Find('-') then
            if TELine.Duration <= 0 then begin
              Parline.Duration := -1;
              Vouchbuffer := TELine."Voucher Type";
            end;
        end;
      end;
    end;
    //CRK3.12.143.25 begin
    if (Parline."Time From" = 0T) or (Parline."Time Until" = 0T) then
      Parline.Duration := -1;
    //CRK3.12.143.25 end
    Parline.Duration := Round(Parline.Duration,0.01);
    Roundduration(Parline);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    pPartAccountLine.Duration := 0;
    Duration1 := 0;
    lPartAccountLine.SetCurrentKey("Employee No.",Date);
    lPartAccountLine.SetRange("Employee No.",pPartAccountLine."Employee No.");
    lPartAccountLine.SetRange(Date,pPartAccountLine.Date);
    lPartAccountLine.SetFilter("Time From",'<>%1',0T);
    if lPartAccountLine.FindSet() then
      repeat
        CheckMidnightRule(lPartAccountLine,Duration1,Midnightrule,lPartAccountLine."Time Until",lPartAccountLine."Time From");

        if Midnightrule then
          pPartAccountLine.Duration += Duration1
        else
          pPartAccountLine.Duration += ((lPartAccountLine."Time Until" - lPartAccountLine."Time From") / 3600000);
      until lPartAccountLine.Next() = 0;

    if TEVouchType.Get(pPartAccountLine."Voucher Type") then
      if TEVouchType."Additional Voucher Type" = '' then
        if pPartAccountLine."Connected Line" <> 0 then begin
          lPartAccountLine.Reset();
          lPartAccountLine.SetRange("Account No.",pPartAccountLine."Account No.");
          lPartAccountLine.SetRange("Part Account No.",pPartAccountLine."Part Account No.");
          lPartAccountLine.SetRange("Connected Line",pPartAccountLine."Connected Line");
          lPartAccountLine.SetFilter("Voucher Type",'<>%1',pPartAccountLine."Voucher Type");
          if lPartAccountLine.Find('-') then
            if lPartAccountLine.Duration <= 0 then
              pPartAccountLine.Duration := -1;
        end;

    if (pPartAccountLine."Time From" = 0T) or (pPartAccountLine."Time Until" = 0T) then
      pPartAccountLine.Duration := -1;
    pPartAccountLine.Duration := Round(pPartAccountLine.Duration,0.01);
    Roundduration(pPartAccountLine);
    */
    //end;

    [IntegrationEvent(false, false)]
    local procedure OnAutoCreateSplittingLine(var NewPartAccountLineSplitting: Record "CRK Splitting"; PartAccountSplitting: Record "CRK Splitting"; var PartAccountLine: Record "CRK Part Account Line")
    begin
    end;

    //Unsupported feature: Deletion (VariableCollection) on "CalculatePeriod(PROCEDURE 8).RecalculatePeriod(Variable 1003)".


    //Unsupported feature: Deletion (VariableCollection) on "NewCalculation(PROCEDURE 9).Calculation(Variable 1000)".


    //Unsupported feature: Deletion (ParameterCollection) on "CheckSingleday(PROCEDURE 1113400025).pTETravel(Parameter 1113400000)".


    //Unsupported feature: Property Modification (Name) on "CalculateDayLength(PROCEDURE 1113400015).Parline(Parameter 1113400002)".


    //Unsupported feature: Deletion (VariableCollection) on "CalculateDayLength(PROCEDURE 1113400015).Vouchbuffer(Variable 1113400003)".


    var
        VoucherTypeBlockedErr: Label 'Vouch-type blocked!';

    var
        WagePostingFacade: Codeunit "CRK Wage Posting Facade";
}

