tableextension 50278 HIStableextension50278 extends "CRK Account"
{
    fields
    {
        //Unsupported feature: Code Modification on ""Employee-No."(Field 10).OnValidate".

        //trigger "(Field 10)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TESetup.Get;
        if TEEmployee.Get("Employee-No.") then;
        TEDim.GetDimensions(DATABASE::"CRK Account","No.",0,0,TempTeDim);
        #4..13
        if TEEmployee.Blocked then
          Error(Text049);
        TestField("Employee-No.");
        if TEEmployee."Travel-Type" <> '' then
          "Travel-Type" := TEEmployee."Travel-Type";
        "Currency Code" := GetCurrency;
        if xRec."Employee-No." = '' then
          AccountHooks.DefaultPostDates(Rec,true);
        Employee2 := "Employee-No.";
        CalcFields("Employee Authorization");
        CalcFields("Account Group Authorization");
        #25..38
        TEDim.UpdateAllLineDim(5050254,"No.",0,TempTeDim);

        if "Employee-No." <> '' then
          EmployeeDefaults;
        Validate("Currency Code");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        "Travel-Type" := TESetup."Travel Type";
        #17..20
          AccountHooks.DefaultPostDates(Rec,true,0);
        #22..41
          EmployeeDefaults();
        Validate("Currency Code");
        */
        //end;

        //Unsupported feature: Code Modification on ""Counter Balance No."(Field 46).OnLookup".

        //trigger "(Field 46)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //CRK7.12.142.04 JF/HKN - START
        if "Counter Balance Type" = "Counter Balance Type"::Payroll then begin
          TESetup.Get;
          if TESetup."Payroll Version" = TESetup."Payroll Version"::Lessor then
             PayManagement.LookupEmployee(TEEmployee2);
          if TESetup."Payroll Version" = TESetup."Payroll Version"::Napa then
             PayManagementNapa.LookupEmployee(TEEmployee2);
          "Counter Balance No." := TEEmployee2."No.";
        end;

        if ("Counter Balance Type" = "Counter Balance Type"::Vendor) or ("Counter Balance Type" = "Counter Balance Type"::"Incoming Invoice")  then begin
          if PAGE.RunModal(0,Vendor) = ACTION::LookupOK then

            Validate("Counter Balance No.", Vendor."No.");
        end;

        if "Counter Balance Type" = "Counter Balance Type"::"G/L Account" then begin
          if PAGE.RunModal(0,GLAccount) = ACTION::LookupOK then

            Validate("Counter Balance No.",GLAccount."No.");
        end;
        //CRK7.12.142.04 JF/HKN - END

        if "Counter Balance Type" = "Counter Balance Type"::Employee then begin
          if PAGE.RunModal(0,Employee) = ACTION::LookupOK then

            Validate("Counter Balance No.",Employee."No.");
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        case "Counter Balance Type" of
          "Counter Balance Type"::Payroll:
            begin
              WagePostingFacade.LookupEmployee(TEEmployee2);
              "Counter Balance No." := TEEmployee2."No.";
            end;
          "Counter Balance Type"::Vendor,
          "Counter Balance Type"::"Incoming Invoice":
            if PAGE.RunModal(0,Vendor) = ACTION::LookupOK then
              Validate("Counter Balance No.", Vendor."No.");
          "Counter Balance Type"::"G/L Account":
            if PAGE.RunModal(0,GLAccount) = ACTION::LookupOK then
              Validate("Counter Balance No.",GLAccount."No.");
          "Counter Balance Type"::Employee:
            if PAGE.RunModal(0,Employee) = ACTION::LookupOK then
              Validate("Counter Balance No.",Employee."No.");
        end;
        */
        //end;

        //Unsupported feature: Code Modification on ""Period Start Date"(Field 50).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if StrPos (Format(Period),'M') <> 0 then begin
          Days :=  StrPos (Format(Period),'M');
          if Days > 1 then
            if Evaluate(Days,CopyStr(Format(Period),1,Days-1)) then;
          if Days < 0 then
            Days := Days * -1;
          "Period Final Date" := CalcDate('<+' + Format(Days) + 'M>',"Period Start Date");
          "Period Final Date" := CalcDate('<-1D>',"Period Final Date");
          if (CopyStr(Format("Period Start Date"),1,2) = '01') and (Days = 1) then
            Description := StrSubstNo(Text013,Format("Period Start Date",0,'<Month Text> <Year4>'))
           else
            Description := StrSubstNo(Text015,Format("Period Start Date"), Format("Period Final Date"));
        end;
        if StrPos (Format(Period),'W') <> 0 then begin
          Days :=  StrPos (Format(Period),'W');
          if Days > 1 then
            if Evaluate(Days,CopyStr(Format(Period),1,Days-1)) then;
          if Days < 0 then
            Days := Days * -1;
          "Period Final Date" := CalcDate('<+' + Format(Days) + 'W>',"Period Start Date");
          "Period Final Date" := CalcDate('<-1D>',"Period Final Date");
          if (Format("Period Start Date",0,'<weekday>') = '1')  and (Days = 1) then begin
            Description := StrSubstNo(Text013,Format("Period Start Date",0,Text018));
          end else
            Description := StrSubstNo(Text015,Format("Period Start Date"), Format("Period Final Date"));
        end;

        if (StrPos (Format(Period),'T') <> 0) then begin
          Days :=  StrPos (Format(Period),'T');
          if Days > 1 then
            if Evaluate(Days,CopyStr(Format(Period),1,Days-1)) then;
          if Days < 0 then
            Days := Days * -1;
          "Period Final Date" := CalcDate('<+' + Format(Days) + 'D>',"Period Start Date");
          Description := StrSubstNo(Text015,Format("Period Start Date"), Format("Period Final Date"));
        end;
        if (StrPos (Format(Period),'D') <> 0) then begin
          Days :=  StrPos (Format(Period),'D');
          if Days > 1 then
            if Evaluate(Days,CopyStr(Format(Period),1,Days-1)) then;
          if Days < 0 then
            Days := Days * -1;
          "Period Final Date" := CalcDate('<+' + Format(Days) + 'D>',"Period Start Date");
          Description := StrSubstNo(Text015,Format("Period Start Date"), Format("Period Final Date"));
        end;

        AccountHooks.DefaultPostDates(Rec,false);
        TETravel.Reset;
        TETravel.SetRange("Account No.","No.");
        if TETravel.Find('-') then
          repeat
            if (TETravel."Departure Date" <> 0D) and (TETravel."Departure Date" < "Period Start Date") then
              if (TESetup."Check Date/Time" = TESetup."Check Date/Time"::Check) or
                 (TESetup."Check Date/Time" = TESetup."Check Date/Time"::"Date against Departure") then
                Error (StrSubstNo(Text008,TETravel."Travel No."));
            if (TETravel."Arrival Date" <> 0D) and (TETravel."Arrival Date" > "Period Final Date") then
              if (TESetup."Check Date/Time" = TESetup."Check Date/Time"::Check) then
                Error (StrSubstNo(Text008,TETravel."Travel No."));
          until TETravel.Next = 0;
        //RK3.11.01 Fehlermeldung nur, wenn Endedatum gefüllt
        if ("Period Start Date" > "Period Final Date") and ("Period Final Date" <> 0D) then
          Error(Text009);
        if "Period Final Date" <> 0D then
          "Ende Reise" := "Period Final Date";

        AccountHooks.ErrorIfPeriodEndDateIsTooOld(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        AccountHooks.ValidatePeriodDate(Rec,FieldNo("Period Start Date"));
        */
        //end;

        //Unsupported feature: Code Modification on ""Period Final Date"(Field 51).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TETravel.Reset;
        //CRK7.12.143.07
        TESetup.Get;
        //
        TETravel.SetRange(TETravel."Account No.","No.");
        if TETravel.Find('-') then
          repeat
            if (TETravel."Arrival Date" <> 0D) and (TETravel."Arrival Date" > "Period Final Date") then
               Error (StrSubstNo(Text008,TETravel."Travel No."));
          until TETravel.Next = 0;
        if xRec."Period Final Date" = xRec."Account Date" then
          "Account Date" := "Period Final Date";
        if xRec."Period Final Date" = xRec."Posting Date" then begin
          "Posting Date" :=  "Period Final Date";
          AccountHooks.CalculatePayDate(Rec);
        end;
        if "Period Final Date" <> xRec."Period Final Date" then begin
          Description := StrSubstNo(Text015,Format("Period Start Date"), Format("Period Final Date"));
        end;
        if "Period Start Date" > "Period Final Date" then
          Error(Text009);
        if StrPos (Format(Period),'M') <> 0 then begin
          Days :=  StrPos (Format(Period),'M');
          if Days > 1 then
            if Evaluate(Days,CopyStr(Format(Period),1,Days-1)) then;
          if Days < 0 then
            Days := Days * -1;
          Testdate := CalcDate('+1' + '<M>',"Period Start Date");
          Testdate := CalcDate('<-1D>',Testdate);
          if (CopyStr(Format("Period Start Date"),1,2) = '01') and (Days = 1) and (Testdate = "Period Final Date") then
            Description := StrSubstNo(Text013,Format("Period Start Date",0,'<Month Text> <Year4>'))
          else
            Description := StrSubstNo(Text015,Format("Period Start Date"), Format("Period Final Date"));
        end;
        if StrPos (Format(Period),'W') <> 0 then begin
          Days :=  StrPos (Format(Period),'W');
          if Days > 1 then
            if Evaluate(Days,CopyStr(Format(Period),1,Days-1)) then;
          if Days < 0 then
            Days := Days * -1;
          Testdate := CalcDate('<+1' + 'W>',"Period Start Date");
          Testdate := CalcDate('<-1D>',Testdate);
          if (Format("Period Start Date",0,'<weekday>') = '1')  and (Days = 1) and (Testdate = "Period Final Date") then begin
            Description := StrSubstNo(Text013,Format("Period Start Date",0,Text018));
          end else
            Description := StrSubstNo(Text015,Format("Period Start Date"), Format("Period Final Date"));
        end;
        "Post Description" := AccountHooks.BuildPostDescription(Rec,StrSubstNo(Text042,Description,"Employee-No."));

        TESetup.Get;
        if Format(TESetup."Maximal Travel Time") <> '' then
          if CalcDate(Format(TESetup."Maximal Travel Time"),"Period Start Date") < "Period Final Date"  then
            Error(Text010,Format(TESetup."Maximal Travel Time"));
        if "Period Final Date" <> 0D then
          "Ende Reise" := "Period Final Date";

        AccountHooks.ErrorIfPeriodEndDateIsTooOld(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        AccountHooks.ValidatePeriodDate(Rec,FieldNo("Period Final Date"));
        */
        //end;

        //Unsupported feature: Code Modification on ""Starting Day"(Field 65).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        AccountHooks.DefaultPostDates(Rec,true);
        TETravel.SetCurrentKey("Account No.");
        TETravel.SetRange("Account No.","No.");
        if TETravel.Find('-') then
            Error(Text022);
        //RK3.11.01 Starting Day kann blank sein.
        if "Starting Day" <> '' then
          if Evaluate(Testnumber,"Starting Day") = false then
            Error (Text020);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        AccountHooks.DefaultPostDates(Rec,true,0);
        #2..9
        */
        //end;

        //Unsupported feature: Code Modification on "Period(Field 66).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        AccountHooks.DefaultPostDates(Rec,true);
        TETravel.SetCurrentKey("Account No.");
        TETravel.SetRange("Account No.","No.");
        if TETravel.Find('-') then
        #5..11
           counter := counter + 1;
        until Evaluate (Testnumber,CopyStr(Format(Period),counter,1)) = false;
        Testsign := CopyStr(Format(Period),counter,1);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        AccountHooks.DefaultPostDates(Rec,true,0);
        #2..14
        */
        //end;
        // field(750; HISPeriodendFormula; DateFormula)
        // {
        //     Caption = 'Periodend';
        //     InitValue = '1M';
        // }
        field(95000; HISBarcode; Text[30])
        {
            Caption = 'Bar Code';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(95001; "HISArchived in ECM"; Boolean)
        {
            Caption = 'Archived in ECM';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}
