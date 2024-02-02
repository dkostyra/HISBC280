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
            Editable = false;
        }
        field(95001; "HISArchived in ECM"; Boolean)
        {
            Caption = 'Archived in ECM';
            Editable = false;
        }
    }


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TESetup.Get;

    if "No." = '' then begin
    #4..17
      end;
    end;

    "Employer To G/L Account" := TESetup."Employer to G/L Account";
    TEEmployee.Reset;
    TEEmployee.SetCurrentKey("User ID");
    #24..58
    //CRK7.12.144.05 Start
    "Dimension Set ID" := TELine6.UpdTEPostingBuffer(5050254,"No.",0,0);
    //CRK7.12.144.05 End
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..20
    Period := TESetup.Period;
    PeriodendFormula := TESetup.PeriodendFormula;
    #21..61

    // START ECM001.stw
    CreateBarCode;
    // STOP ECM001.stw
    */
    //end;


    //Unsupported feature: Code Modification on "EmployeeDefaults(PROCEDURE 3)".

    //procedure EmployeeDefaults();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TEEmployee.Get("Employee-No.");
    TESetup.Get;
    "Search Name" := TEEmployee."Search Name";
    #4..7
    "Voucher Type Boarding Dep."  := TEEmployee."Vouch Type Boarding Dep.";
    "Voucher Type Lodging Dep." := TEEmployee."Vouch Type Lodging Dep.";
    "Voucher Type Driving Dep." := TEEmployee."Vouch Type Trav. Dep.";
    "Starting Day" := TEEmployee."Starting Day";
    "Sub Unit" := TEEmployee.Subunit;
    Period := TEEmployee.Period;
    "Country Code" := TEEmployee."Country Code";
    "Shortcut Dimension 1 Code" := TEEmployee."Shortcut Dimension 1 Code";
    "Shortcut Dimension 2 Code" := TEEmployee."Shortcut Dimension 2 Code";
    #17..25
    "ISV Job Task Line No." := TEEmployee."ISV Job Task Line No.";

    "Expenses Group" := TEEmployee."Expenses Group";
    if TEEmployee."Travel-Type" <> '' then
    "Travel-Type" := TEEmployee."Travel-Type";
    if TEEmployee."Post Type" = TEEmployee."Post Type"::" " then begin
      "Counter Balance Type" := TESetup."Post Type";
      case TESetup."Post Type" of
    #34..69
    TETravel.SetCurrentKey("Account No.");
    TETravel.SetRange("Account No.","No.");
    if TETravel.Count = 0 then
      AccountHooks.DefaultPostDates(Rec,true);
    "Post Description" := AccountHooks.BuildPostDescription(Rec,StrSubstNo(Text042,Description,"Employee-No."));
    if "Employee-No." <> xRec."Employee-No."  then begin
      TEASplitting.Reset;
      TESplitting.Reset;
    #78..93
          TESplitting.Insert;
        until TEASplitting.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..10
    if (DelChr(Format(TEEmployee.Period),'<>') <> '') or (DelChr(Format(TEEmployee.PeriodendFormula),'<>') <> '') or (TEEmployee.NoPeriodDefault) then begin
      Period := TEEmployee.Period;
      PeriodendFormula := TEEmployee.PeriodendFormula;
    end;
    "Sub Unit" := TEEmployee.Subunit;
    #14..28
    "Travel-Type" := TESetup."Travel Type";
    if TEEmployee."Travel-Type" <> '' then
      "Travel-Type" := TEEmployee."Travel-Type";
    #31..72
      AccountHooks.DefaultPostDates(Rec,true,0);
    #75..96
    */
    //end;


    //Unsupported feature: Code Modification on "PostAccount(PROCEDURE 1113400015)".

    //procedure PostAccount();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if pPrint then
      lPostAccount.AccountPostAndPrint("No.")
    else
      lPostAccount.PostAccountYN("No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    AccountHooks.MessageIfNoPayRollTransfer(Rec);
    #1..4
    */
    //end;
    // ToDo : ECMBridge Barcode
    // procedure ShowEmailText()
    // begin
    //     AccountHooks.ShowEmailText(Rec);
    // end;

    // local procedure _ECMF_()
    // begin
    // end;

    // local procedure CreateBarCode()
    // var
    //     _ECM_: Integer;
    //     CreateNoSeriesBarcodeLoc: Boolean;
    //     ECMBridgeSetupLoc: Record "ECMBridge Setup";
    //     LicPermissionLoc: Record "License Permission";
    // begin
    //     // START KVS001.stw
    //     CreateNoSeriesBarcodeLoc := true;
    //     LicPermissionLoc.Get(LicPermissionLoc."Object Type"::Codeunit, CODEUNIT::ECMBridge);
    //     if LicPermissionLoc."Execute Permission" = LicPermissionLoc."Execute Permission"::Yes then begin
    //         if not ECMBridgeSetupLoc.Get or ECMBridgeSetupLoc."Archiving Active" = false then begin
    //             CreateNoSeriesBarcodeLoc := false;
    //         end else begin
    //             if ECMBridgeSetupLoc."Barcode Travel Document" = '' then begin
    //                 Message(C_PSA001, ECMBridgeSetupLoc.TableCaption);
    //                 CreateNoSeriesBarcodeLoc := false;
    //             end;
    //         end;
    //     end else
    //         CreateNoSeriesBarcodeLoc := false;

    //     if CreateNoSeriesBarcodeLoc then begin
    //         HISBarcode := Format(NoSerSetup.GetNextNo(ECMBridgeSetupLoc."Barcode Travel Document", Today, true));
    //     end else begin
    //         HISBarcode := '';
    //     end;
    //     // STOP KVS001.stw
    // end;


    //Unsupported feature: Property Modification (Id) on "Days(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Days : 1006;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Days : 1113400026;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "JobTask(Variable 1113400062)".

    //var
    //>>>> ORIGINAL VALUE:
    //JobTask : 1113400062;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //JobTask : 1113400029;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "AccountHooks(Variable 1113400045)".

    //var
    //>>>> ORIGINAL VALUE:
    //AccountHooks : 1113400045;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //AccountHooks : 1113400028;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "ExaminationHooks(Variable 1113400001)".

    //var
    //>>>> ORIGINAL VALUE:
    //ExaminationHooks : 1113400001;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //ExaminationHooks : 1113400006;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "DocumentHooks(Variable 1113400006)".

    //var
    //>>>> ORIGINAL VALUE:
    //DocumentHooks : 1113400006;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //DocumentHooks : 1113400001;
    //Variable type has not been exported.

    var
        WagePostingFacade: Codeunit "CRK Wage Posting Facade";

    var
        C_PSA001: Label 'No barcode created. %1 is not configured.';
}

