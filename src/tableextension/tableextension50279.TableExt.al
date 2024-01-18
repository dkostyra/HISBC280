tableextension 50279 HIStableextension50279 extends "CRK Part Account"
{
    // #1..27
    // ECMModule
    // #28..30
    // 001 2021-12-20  stw     1594         Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-09-27  stw     1593         Handle CRK Merge Errors
    //                         QS           Spelling mistake in Text024 fixed, Job No. Key
    fields
    {


        //Unsupported feature: Code Modification on ""Travel-Type"(Field 5).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetAccountData;
        if TEEmployee.Get("Employee No.") then
          if TEVouchType.Priority > TEEmployee."Voucher Type Priority" then
             Error(Text075);

        if TETravelType.Get("Travel-Type") then;
        if (TETravelType."Valid Until" <> 0D) and ("Arrival Date" > TETravelType."Valid Until") then begin
          "Travel-Type" := TETravelType."Additional Travel Type";
          if TETravelType.Get("Travel-Type") then;
        end;
        if "Expenses Group" = '' then
          "Expenses Group" := TEAccount."Expenses Group";
        if "Account Type" <> "Account Type"::Taxable then begin
          "Voucher Type Lodging" := TEAccount. "Voucher Type Lodging";
          "Voucher Type Boarding" := TEAccount."Voucher Type Boarding";
          "Voucher Type Driving" := TEAccount."Voucher Type Driving";
          "Voucher Type Lodging Dep." := TEAccount."Voucher Type Lodging Dep.";
          "Voucher Type Boarding Dep.":= TEAccount."Voucher Type Boarding Dep.";
          "Voucher Type Driving Dep." := TEAccount."Voucher Type Driving Dep.";


        end else begin
          "Voucher Type Lodging" := TEAccount."Voucher Type Lodging Dep.";
          "Voucher Type Boarding":= TEAccount."Voucher Type Boarding Dep.";
          "Voucher Type Driving" := TEAccount."Voucher Type Driving Dep.";
          "Voucher Type Lodging Dep." := TEAccount."Voucher Type Lodging Dep.";
          "Voucher Type Boarding Dep.":= TEAccount."Voucher Type Boarding Dep.";
          "Voucher Type Driving Dep." := TEAccount."Voucher Type Driving Dep.";

        end;
        if ("Travel-Type" <> '') and ("Account Type" <> "Account Type"::Taxable) then begin
          TETravelType.Get("Travel-Type");
          if TETravelType."Acceptance Lodging" then
            "Voucher Type Lodging" := TETravelType. "Voucher Type Lodging";
          if TETravelType."Acceptance Boarding" then
            "Voucher Type Boarding" := TETravelType."Voucher Type Boarding";
          if TETravelType."Acceptance Driving" then
            "Voucher Type Driving" := TETravelType."Voucher Type Driving";
          if TETravelType."Acceptance Expenses Group" then
            "Expenses Group" := TETravelType."Expenses Group";
          if  (TETravelType."Voucher Type Lodging 1 Day" <> '') and ("Departure Date" = "Arrival Date") then begin
             "Voucher Type Lodging" := TETravelType."Voucher Type Lodging 1 Day";
          end;
          if TETravelType."Acceptance Lodging Dep." and ("Departure Date" = "Arrival Date") then begin
            "Voucher Type Lodging Dep." := TETravelType."Voucher Type L. Dep. 1 Day";
          end;

          if  (TETravelType."Voucher Type Lodging Sev. Days" <> '') and ("Departure Date" <> "Arrival Date") then begin
            "Voucher Type Lodging" := TETravelType."Voucher Type Lodging Sev. Days";
          end;
          if TETravelType."Acceptance Lodging Dep."  and ("Departure Date" <> "Arrival Date") then begin
             "Voucher Type Lodging Dep." := TETravelType."Voucher Type L. Dep. S. Days";
          end;
        end else begin
          if ("Travel-Type" <> '') then begin
            if TETravelType."Acceptance Lodging Dep." then begin
              if ("Departure Date" = "Arrival Date") then begin
                "Voucher Type Lodging" := TETravelType."Voucher Type L. Dep. 1 Day";
                "Voucher Type Lodging Dep." := TETravelType."Voucher Type L. Dep. 1 Day";
              end;
              if ("Departure Date" <> "Arrival Date") then begin
                "Voucher Type Lodging" := TETravelType."Voucher Type L. Dep. S. Days";
                "Voucher Type Lodging Dep." := TETravelType."Voucher Type L. Dep. S. Days";
              end;
            end;
          end;
        end;
        if ("Travel-Type" = '') then
          Validate("Account Type");
        if TETravel."Staff Car" <> '' then begin
          if TEVouchType.Get("Staff Car") then begin
            if TEVouchType."Voucher Type Driving Staff Car" <> '' then
              "Voucher Type Driving"  :=  TEVouchType."Voucher Type Driving Staff Car";
          end;
        end;
        if "Main Travel Instrument" <> '' then
          "Voucher Type Driving" := "Main Travel Instrument";
        if "Travel-Type" <> xRec."Travel-Type" then begin
          if TETravel.Get("Account No.","Part Account No.") then begin
            if TETravelType."Phase Code" <> '' then
               "Phase Code" := TETravelType."Phase Code";
            if TETravelType."Task Code" <> '' then
              "Task Code" := TETravelType."Task Code";
            if TETravelType."Step Code" <> '' then
              "Step Code" := TETravelType."Step Code";
            if TETravelType."Job Task" <> '' then
              "Job Task Code" := TETravelType."Job Task";
            if TETravelType."ISV Job No." <> '' then
              "ISV Job No." := TETravelType."ISV Job No.";
            if TETravelType."ISV Job Task" <> '' then
              "ISV Job Task" := TETravelType."ISV Job Task";
            if TETravelType."ISV Job Task Line No." <> 0 then
              "ISV Job Task Line No." := TETravelType."ISV Job Task Line No.";

            if TETravelType."Job No./Customer" <> '' then
              "Job No./Customer" := TETravelType."Job No./Customer";
            // START KVS001.stw
            OnVoucherTypeModifyLine(Rec,TETravelType);
            // STOP KVS001.stw
            if TravelLineExists then begin
              if not GuiAllowed then begin
                Modify;

                TELine.Reset;
                TELine.SetRange(TELine."Account No.","Account No.");
                TELine.SetRange("Part Account No.","Part Account No.");
                TELine.SetFilter(TELine."Voucher No.",'<>%1','0');
                if TELine.Find('-') then
                  repeat
                    TELine.Validate("Voucher Type");
                    TELine.Modify(true);
                  until TELine.Next = 0;
                Automatism(Rec,Rec,1);
              end else begin
                if Confirm(Text017,true) then begin
                  Modify;

                  TELine.Reset;
                  TELine.SetRange(TELine."Account No.","Account No.");
                  TELine.SetRange("Part Account No.","Part Account No.");
                  TELine.SetFilter(TELine."Voucher No.",'<>%1','0');
                  if TELine.Find('-') then
                    repeat
                      TELine.Validate("Voucher Type");
                      TELine.Modify(true);
                    until TELine.Next = 0;
                  Automatism(Rec,Rec,1);

                end;
              end;
            end;
          end;

          TESetup.Get;
          DimTable[1] := 5050273;
          DimTable[2] := 1001;
          DimCode[1] := "Purpose Code";
          DimCode[2] := "Job Task Code";

          if not TESetup."No Dimensions Travel-Type" then
            CreateDim(5050250,"Employee No.",156,"Resource No.",167,"Job No./Customer",5050263,"Travel-Type",5050261,"Country Code",
                  TEDim.BalanceToTableID(TEAccount."Counter Balance Type"),TEAccount."Counter Balance No.",
                  0,'',5050272,"Destination Code",DimTable,DimCode);


        end;
        PartAccountHooks.CheckApproval(Rec,0);
        if "Travel-Type" <> xRec."Travel-Type" then begin
          if TETravelType."Approval Step 2" then
            Validate("Journey Authorized By 2",'')
          else
            "Journey Authorized By 2" := '';
          if TETravelType."Approval Step 3" then
            Validate("Journey Authorized By 3",'')
          else
            "Journey Authorized By 3" := '';
          if TETravelType."Approval Step 4" then
            Validate("Journey Authorized By 4",'')
          else
            "Journey Authorized By 4" := '';

        end;

        //CRK - HKN - START
        if TETravelType."Authorization Not Necessary" then begin
          "Travel must be approved" := false;
        end else begin
          "Travel must be approved" := true;
        end;

        //CRK - HKN - END
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12

        #13..19
        #22..28
        end;

        #31..40
          if  (TETravelType."Voucher Type Lodging 1 Day" <> '') and ("Departure Date" = "Arrival Date") then
             "Voucher Type Lodging" := TETravelType."Voucher Type Lodging 1 Day";
          if TETravelType."Acceptance Lodging Dep." and ("Departure Date" = "Arrival Date") then
            "Voucher Type Lodging Dep." := TETravelType."Voucher Type L. Dep. 1 Day";
          if  (TETravelType."Voucher Type Lodging Sev. Days" <> '') and ("Departure Date" <> "Arrival Date") then
            "Voucher Type Lodging" := TETravelType."Voucher Type Lodging Sev. Days";
          if TETravelType."Acceptance Lodging Dep."  and ("Departure Date" <> "Arrival Date") then
             "Voucher Type Lodging Dep." := TETravelType."Voucher Type L. Dep. S. Days";
        #54..67

        if ("Travel-Type" = '') then
          Validate("Account Type");

        #70..75

        #76..93
        #95..99
            if TravelLineExists() then begin
              if not GuiAllowed then begin
                Modify;
                PartAccountHooks.RecalcPartAccountLines(Rec);
        #113..116
                  PartAccountHooks.RecalcPartAccountLines(Rec);
                  Automatism(Rec,Rec,1);
        #129..143
        end;

        #147..160
        end;

        "Travel must be approved" := true;
        if TETravelType."Authorization Not Necessary" then
          "Travel must be approved" := false;
        */
        //end;


        //Unsupported feature: Code Modification on ""Expenses Group"(Field 29).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        UpdateTravelLines(FieldCaption("Expenses Group"));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Expenses Group"));
        */
        //end;


        //Unsupported feature: Code Modification on ""Shortcut Dimension 1 Code"(Field 30).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        lUpdateLines := ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
        if lUpdateLines then
          UpdateTravelLines(FieldCaption("Shortcut Dimension 1 Code"));
        DayTable.SetRange("Account No","Account No.");
        DayTable.SetRange("Part Account No","Part Account No.");
        if DayTable.FindSet then
        #7..9
          until DayTable.Next = 0;

        "Dimension Set ID" := TELine6.UpdTEPostingBuffer(5050255,"Account No.","Part Account No.",0);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        lUpdateLines := ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
        if lUpdateLines then
          PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Shortcut Dimension 1 Code"));
        #4..12
        */
        //end;


        //Unsupported feature: Code Modification on ""Shortcut Dimension 2 Code"(Field 31).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        lUpdateLines := ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
        if lUpdateLines then
          UpdateTravelLines(FieldCaption("Shortcut Dimension 2 Code"));
        DayTable.SetCurrentKey("Account No","Part Account No");
        DayTable.SetRange("Account No","Account No.");
        DayTable.SetRange("Part Account No","Part Account No.");
        #7..10
          until DayTable.Next = 0;

        "Dimension Set ID" := TELine6.UpdTEPostingBuffer(5050255,"Account No.","Part Account No.",0);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        lUpdateLines := ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
        if lUpdateLines then
          PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Shortcut Dimension 2 Code"));
        #4..13
        */
        //end;


        //Unsupported feature: Code Modification on ""Job No./Customer"(Field 32).OnValidate".

        //trigger /Customer"(Field 32)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetAccountData;

        TESetup.Get;
        #4..8
            lJobTask.SetRange("Job Task Type",lJobTask."Job Task Type"::Posting);
            if lJobTask.Count = 1 then begin
              lJobTask.FindFirst;
              UpdateTravelLines(FieldCaption("Job No./Customer"));
              Validate("Job Task Code",lJobTask."Job Task No.");
            end else begin
              UpdateTravelLines(FieldCaption("Job No./Customer"));
              Validate("Job Task Code",'');
            end;
          end;
        #19..30
             TEDim.BalanceToTableID(TEAccount."Counter Balance Type"),TEAccount."Counter Balance No.",
                0,'',5050272,"Destination Code",DimTable,DimCode);

        UpdateTravelLines(FieldCaption("Job No./Customer"));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
              PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Job No./Customer"));
              Validate("Job Task Code",lJobTask."Job Task No.");
            end else begin
              PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Job No./Customer"));
        #16..33
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Job No./Customer"));
        */
        //end;


        //Unsupported feature: Code Modification on ""Country Code"(Field 33).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestField("Country Code");
        Changemanagement(ChangeField::Country);
        if "Country Code" <> '' then begin
        #4..77
             TEDim.BalanceToTableID(TEAccount."Counter Balance Type"),TEAccount."Counter Balance No.",
             0,'',5050272,"Destination Code",DimTable,DimCode);

        UpdateTravelLines(FieldCaption("Country Code"));
        Validate("Voucher Type Filter");
        if "Travel-Type" <> '' then begin
          if TETravelType.Get("Travel-Type") then begin
        #85..90
                 Error(Text053);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..80
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Country Code"));
        #82..93
        */
        //end;


        //Unsupported feature: Code Modification on ""Resource No."(Field 34).OnValidate".

        //trigger "(Field 34)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetAccountData;
        TESetup.Get;
        if not TESetup."No Dimensions Ressource" then
        #4..12
             TEDim.BalanceToTableID(TEAccount."Counter Balance Type"),TEAccount."Counter Balance No.",
             0,'',5050272,"Destination Code",DimTable,DimCode);

        UpdateTravelLines(FieldCaption("Resource No."));
        if not TESetup."No Dimensions Ressource" then
          TEDim.UpdateAllLineDim(5050255,"Account No.","Part Account No.",TempTeDim);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..15
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Resource No."));
        if not TESetup."No Dimensions Ressource" then
          TEDim.UpdateAllLineDim(5050255,"Account No.","Part Account No.",TempTeDim);
        */
        //end;


        //Unsupported feature: Code Modification on ""Departure Date"(Field 51).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not GuiAllowed then
          if "Arrival Date" < "Departure Date" then
            "Arrival Date" := "Departure Date";
        #4..25
          CalculateDuration(0,0,0,0);
          "Start Duty Date" := "Departure Date";
        end;
        if "Departure Date" <> xRec."Departure Date" then begin
          CheckPeriod("Departure Date");
          //CheckPeriod(CALCDATE('<+1D>',"Departure Date"));
          //CheckPeriod(CALCDATE('<-1D>',"Departure Date"));
        end;
        No1 := 0;
        if ("Departure Date" <> 0D) and ("Arrival Date" <> 0D) then
          No1 :=  "Arrival Date"- "Departure Date" + 1
        #37..76
        end;
        if ("Departure Date" <> 0D) and ("Arrival Date" <> 0D) and ("Arrival Time" <> 0T) and ("Departure Time" <> 0T) then
          CheckDelegation(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..28
        if "Departure Date" <> xRec."Departure Date" then
          PartAccountHooks.CheckPeriod(Rec,"Departure Date");
        #34..79
        */
        //end;


        //Unsupported feature: Code Modification on ""Departure Time"(Field 52).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Changemanagement(ChangeField::Time);
        if "Departure Time" <> 0T then begin
          TestField("Departure Date");
          TestField("Country Code");

          CheckTime;
          CalculateDuration(0,0,0,0);
          "Start Duty Time" := "Departure Time";
          CalculateOfficialJourneyKM("Tachometer Departure","Tachometer Arrival",Kilometers);
          if "Arrival Date" = 0D then begin
            Validate("Arrival Date","Departure Date");
            "End Duty Date" := "Arrival Date";
          end;
        end else
          Duration := 0;
        if "Departure Time" <> xRec."Departure Time" then begin

          TELine.Reset;
          TELine.SetRange("Account No.","Account No.");
          TELine.SetRange("Part Account No.","Part Account No.");
        #21..23
            TELine."Time From" := "Departure Time";
            TELine.Modify;
          end;

          CheckPeriod("Departure Date");
          //CheckPeriod(CALCDATE('<+1D>',"Departure Date"));
          //CheckPeriod(CALCDATE('<-1D>',"Departure Date"));

        end;
        CreateJobLines;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
          PartAccountHooks.ErrorIfDepartureTimeGTArrivalTime(Rec);
          CalculateDuration(0,0,0,0);
          "Start Duty Time" := "Departure Time";
          PartAccountHooks.CalculateOfficialJourneyKM(Rec);
        #10..16
        #18..26
          PartAccountHooks.CheckPeriod(Rec,"Departure Date");
        end;
        CreateJobLines;
        */
        //end;


        //Unsupported feature: Code Modification on ""Arrival Date"(Field 53).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if TETravelType.Get("Travel-Type") then;
        if (TETravelType."Valid Until" <> 0D) and ("Arrival Date" > TETravelType."Valid Until") then begin
          "Travel-Type" := TETravelType."Additional Travel Type";
        #4..21
              Error(Text070);
          end;
          CalculateDuration(0,0,0,0);
          CalculateOfficialJourneyKM("Tachometer Departure","Tachometer Arrival",Kilometers);
          "End Duty Date" := "Arrival Date";
        end else
          Duration := 0;
        if "Arrival Date" <> xRec."Arrival Date" then begin

          CheckPeriod("Arrival Date");
          //CheckPeriod(CALCDATE('<+1D>',"Arrival Date"));
          //CheckPeriod(CALCDATE('<-1D>',"Arrival Date"));
        end;
        CreateJobLines;
        No1 := 0;
        if ("Departure Date" <> 0D) and ("Arrival Date" <> 0D) then
        #38..81
         Type := Type::Journey;
        if ("Departure Date" <> 0D) and ("Arrival Date" <> 0D) and ("Arrival Time" <> 0T) and ("Departure Time" <> 0T) then
          CheckDelegation(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..24
          PartAccountHooks.CalculateOfficialJourneyKM(Rec);
        #26..28
        if "Arrival Date" <> xRec."Arrival Date" then
          PartAccountHooks.CheckPeriod(Rec,"Arrival Date");
        #35..84
        */
        //end;


        //Unsupported feature: Code Modification on ""Arrival Time"(Field 54).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Changemanagement(ChangeField::Time);
        if "Arrival Time" <> 0T then begin
          TestField("Departure Date");
          TestField("Departure Time");
          TestField("Arrival Date");
          TestField("Country Code");
          Type := Type::Journey;
          CheckTime;
          CalculateDuration(0,0,0,0);
          "End Duty Time" := "Arrival Time";
        end else
        #12..21
            TELine."Time Until" := "Arrival Time";
            TELine.Modify;
          end;
          CheckPeriod("Arrival Date");
          //CheckPeriod(CALCDATE('<+1D>',"Arrival Date"));
          //CheckPeriod(CALCDATE('<-1D>',"Arrival Date"));
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
          PartAccountHooks.ErrorIfDepartureTimeGTArrivalTime(Rec);
        #9..24
          PartAccountHooks.CheckPeriod(Rec,"Arrival Date");
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "Departure(Field 62).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetAccountData;
        TESetup.Get;
        case Departure of
        #4..12
                "Departure-Place" := TEEmployee."Starting Point Travel"
              else begin
                if TEEmployee."Branch No." <> '' then
                  if TESetup."Payroll Version" = TESetup."Payroll Version"::Lessor then
                    "Departure-Place" := GetBranchAddress.GetBranchAddress(TEEmployee."Branch No.")
                  else
                    "Departure-Place" := GetBranchAddressNapa.GetBranchAddress(TEEmployee."Branch No.")
                else begin
                  CompanyRec.Get;
                  "Departure-Place" := CompanyRec."Post Code" + ' ' + CompanyRec.City;
        #23..30
            end;
        end;
        Validate("Departure-Place");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..15
                  "Departure-Place" := WagePostingFacade.GetBranchAddress(TEEmployee."Branch No.")
        #20..33
        */
        //end;


        //Unsupported feature: Code Modification on ""Staff Car"(Field 87).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "Staff Car" = '' then begin
          Validate("Travel-Type");
          "Tachometer Departure" := 0;
          "Tachometer Arrival" := 0;
        end else begin
          if TEVouchTypeCar.Get("Staff Car") then;
          if  TEVouchTypeCar."Voucher Type Driving Staff Car" <> '' then
            "Voucher Type Driving" := TEVouchTypeCar."Voucher Type Driving Staff Car";
          if TEVouchTypeCar."Charge Tachometer" = true then begin
            "Staff Car KM" := true;
            TETravel.Reset;
        #12..31
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
          if TEVouchTypeCar."Voucher Type Driving Staff Car" <> '' then
            if not Rec.VouchTypeDrivingChangedMan then
                "Voucher Type Driving" := TEVouchTypeCar."Voucher Type Driving Staff Car";
        #9..34
        */
        //end;


        //Unsupported feature: Code Modification on ""Staff Car KM"(Field 88).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if ("Staff Car KM" = true) and ("Staff Car" <> '') then begin
          CalculateOfficialJourneyKM("Tachometer Departure","Tachometer Arrival",Kilometers);
        end else begin
          "Tachometer Arrival" := 0;
          "Tachometer Departure" := 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if "Staff Car KM" and ("Staff Car" <> '') then
          PartAccountHooks.CalculateOfficialJourneyKM(Rec)
        else begin
        #4..6
        */
        //end;


        //Unsupported feature: Code Modification on ""State of Proof"(Field 96).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetAccountData;
        TESetup.Get;
        ActiveUser := UpperCase(UserId);
        #4..134
                  "Account State" := "Account State"::Reversed;
                  Modify;
                  if TEAccount.Get("Account No.") then;
                  TEAccount."Account State" :=  "Account State"::Reversed;
                  TEAccount.Modify;
                //END;
              //END;
        #142..179

        if "State of Proof" <> xRec."State of Proof" then begin
          if xRec."State of Proof" = xRec."State of Proof"::"nicht genehmigt" then begin
            CheckPeriod("Departure Date");
            CheckPeriod("Arrival Date");
            CalculateDuration(0,0,0,0);
            CheckTime;
          end;
        end;
        Validate("Journey Authorized By");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..137
                  TEAccount."Account State" := TEAccount."Account State"::Reversed;
        #139..182
            PartAccountHooks.CheckPeriod(Rec,"Departure Date");
            PartAccountHooks.CheckPeriod(Rec,"Arrival Date");
            CalculateDuration(0,0,0,0);
            PartAccountHooks.ErrorIfDepartureTimeGTArrivalTime(Rec);
        #187..189
        */
        //end;


        //Unsupported feature: Code Modification on "Kilometers(Field 101).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (("Tachometer Arrival" - "Tachometer Departure" = 0) or ("Distance Entry" = "Distance Entry"::Kilometer)) and
          ("Staff Car" <> '') then begin
          if TEVouchTypeCar.Get("Staff Car") then;
        #4..32
                  "Tachometer Arrival"  := "Tachometer Arrival" + (Kilometers * ("Arrival Date" - "Departure Date" + 1));
            end;
            "Distance Entry" := "Distance Entry"::Kilometer;
            CheckOverlappingTachometer;
          end;
        end;
        TELine.Reset;
        #40..56
          until TELine.Next = 0;
        end;
        RecalculateKilometersplitting;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..35
            PartAccountHooks.CheckOverlappingTachometer(Rec);
        #37..59
        */
        //end;


        //Unsupported feature: Code Modification on ""Kilometers Balanced"(Field 102).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "Tachometer Arrival" - "Tachometer Departure" <> 0 then
          CalculateOfficialJourneyKM("Tachometer Departure","Tachometer Arrival",Kilometers);
        if (("Tachometer Arrival" - "Tachometer Departure" = 0) or ("Distance Entry" = "Distance Entry"::Kilometer)) and
          ("Staff Car" <> '') then begin
          if TEVouchTypeCar.Get("Staff Car") then;
        #6..35
                  "Tachometer Arrival"  := "Tachometer Arrival" + (Kilometers * ("Arrival Date" - "Departure Date" + 1));
            end;
            "Distance Entry" := "Distance Entry"::Kilometer;
            CheckOverlappingTachometer;
          end;

        end;
        #43..48
          until TELine.Next = 0;
        end;
        Validate(Destination);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if "Tachometer Arrival" - "Tachometer Departure" <> 0 then
          PartAccountHooks.CalculateOfficialJourneyKM(Rec);
        #3..38
            PartAccountHooks.CheckOverlappingTachometer(Rec);
        #40..51
        */
        //end;


        //Unsupported feature: Code Modification on "Lodging(Field 103).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TELine.Reset;
        TELine.SetRange(TELine."Account No.","Account No.");
        TELine.SetRange(TELine."Part Account No.","Part Account No.");
        TEEmployee.Get("Employee No.");
        AddVouchType := "Voucher Type Lodging";
        if TEVouchType.Get("Voucher Type Lodging") then
          if TEVouchType."Additional Voucher Type" <> '' then
             AddVouchType := TEVouchType."Additional Voucher Type";

        TELine.SetFilter(TELine."Voucher Type",'%1|%2|%3',"Voucher Type Lodging","Voucher Type Lodging Dep.",AddVouchType);
        if TELine.Find('-') then begin
          repeat
            TELine.Delete(true);
          until TELine.Next = 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PartAccountHooks.DeleteLodgingLines(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on ""Tachometer Departure"(Field 105).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if ("Tachometer Arrival" <> 0) and ("Tachometer Departure" <> 0) then
          if "Tachometer Arrival" < "Tachometer Departure" then
            Error(Text026);
        if ("Staff Car KM" = true)  and ("Staff Car" <> '') then begin
          CalculateOfficialJourneyKM("Tachometer Departure","Tachometer Arrival",Kilometers);
        end else begin
          "Tachometer Arrival" := 0;
          "Tachometer Departure" := 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (xRec."Tachometer Departure" = 0) and (Rec."Tachometer Departure" <> 0) then
          Rec."Tachometer Arrival" += Rec."Tachometer Departure";
        PartAccountHooks.ValidateTachometer(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on ""Tachometer Arrival"(Field 106).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if ("Tachometer Arrival" <> 0) and ("Tachometer Departure" <> 0) then
          if "Tachometer Arrival" < "Tachometer Departure" then
            Error(Text026);
        if ("Staff Car KM" = true) and ("Staff Car" <> '') then begin
          CalculateOfficialJourneyKM("Tachometer Departure","Tachometer Arrival",Kilometers);
        end else begin
          "Tachometer Arrival" := 0;
          "Tachometer Departure" := 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PartAccountHooks.ValidateTachometer(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on ""Work Order"(Field 145).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetAccountData;
        TESetup.Get;
        DimTable[1] := 5050273;
        #4..8
          CreateDim(5050250,"Employee No.",156,"Resource No.",167,"Job No./Customer",5050263,"Travel-Type",5050261,"Country Code",
             TEDim.BalanceToTableID(TEAccount."Counter Balance Type"),TEAccount."Counter Balance No.",
                0,'',5050272,"Destination Code",DimTable,DimCode);
        UpdateTravelLines(FieldCaption("Work Order"));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Work Order"));
        */
        //end;


        //Unsupported feature: Code Modification on ""Phase Code"(Field 146).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        UpdateTravelLines(FieldCaption("Phase Code"));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Phase Code"));
        */
        //end;


        //Unsupported feature: Code Modification on ""Job Task Code"(Field 149).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ErrorIfJobTaskIsNotAccount();

        DimTable[1] := 5050273;
        #4..8
          CreateDim(5050250,"Employee No.",156,"Resource No.",167,"Job No./Customer",5050263,"Travel-Type",5050261,"Country Code",
             TEDim.BalanceToTableID(TEAccount."Counter Balance Type"),TEAccount."Counter Balance No.",
                0,'',5050272,"Destination Code",DimTable,DimCode);
        UpdateTravelLines(FieldCaption("Job Task Code"));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Job Task Code"));
        */
        //end;


        //Unsupported feature: Code Modification on ""Job Line Type"(Field 152).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        UpdateTravelLines(FieldCaption("Job Line Type"));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Job Line Type"));
        */
        //end;


        //Unsupported feature: Code Modification on ""ISV Job No."(Field 3000).OnValidate".

        //trigger "(Field 3000)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        UpdateTravelLines(FieldCaption("ISV Job No."));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("ISV Job No."));
        */
        //end;


        //Unsupported feature: Code Modification on ""ISV Job Task"(Field 3010).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        UpdateTravelLines(FieldCaption("ISV Job Task"));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("ISV Job Task"));
        */
        //end;


        //Unsupported feature: Code Modification on ""ISV Job Task Line No."(Field 3020).OnValidate".

        //trigger "(Field 3020)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        UpdateTravelLines(FieldCaption("ISV Job Task Line No."));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("ISV Job Task Line No."));
        */
        //end;


        //Unsupported feature: Code Modification on ""Cost Transfer To"(Field 5012).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //IF CompanyT.GET("Cost Transfer To") THEN
         // "Job No./Customer" := CompanyT.Debitor;
        UpdateTravelLines(FieldCaption("Cost Transfer To"));
        Validate( "Job No./Customer");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //IF CompanyT.GET("Cost Transfer To") THEN
         // "Job No./Customer" := CompanyT.Debitor;
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Cost Transfer To"));
        Validate( "Job No./Customer");
        */
        //end;


        //Unsupported feature: Code Modification on ""Work Package Code"(Field 5025853).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA001.stw
        DimTable[1] := DATABASE::"CRK Travel Purpose";
        DimCode[1] := "Purpose Code";
        #4..13
          DATABASE::"CRK Destination","Destination Code",
          DimTable,DimCode);

        UpdateTravelLines(FieldCaption("Work Package Code"));
        // STOP PSA001.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        PartAccountHooks.UpdateTravelLines(Rec,xRec,FieldCaption("Work Package Code"));
        // STOP PSA001.stw
        */
        //end;
        field(21; HISVouchTypeDrivingChangedMan; Boolean)
        {
            Caption = 'Voucher Type Driving changed manually';
            Description = 'Über die Page 5050287';
        }
        field(520; HISTravelRequestReportNumber; Integer)
        {
            Caption = 'Reportnumber travel request';
            Description = 'internes Feld für Email-Anhang bei Genehmigungsmails';
        }
        field(95000; HISBarcode; Text[30])
        {
            Caption = 'Bar Code';
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetAccountData;
    TESetup.Get;
    ActiveUser := UpperCase(UserId);

    TEEmployee.SetRange("User ID",ActiveUser);
    if TEEmployee.Find ('-') then begin
      if TESetup."Delete Travel" = TESetup."Delete Travel"::Proofed then
        if ("Journey Authorized By" <> '') and not TEEmployee.Administrator then
          Error(Text036);
      if TESetup."Delete Travel" = TESetup."Delete Travel"::Never then
        if  not TEEmployee.Administrator then
          Error(Text006);

    end;
    TEDim.DeleteTEDim(5050255,"Account No.","Part Account No.",0);
    TEComment.SetRange("Table ID",5050255);
    TEComment.SetRange("Account No.","Account No.");
    TEComment.SetRange("Part Account No.","Part Account No.");
    TEComment.SetRange("Part Account Line No.",0);
    TEComment.DeleteAll;
    TEPartTravel.SetFilter("Table No.",'%1|%2',5050255,5050275);
    TEPartTravel.SetRange("Account No.","Account No.");
    TEPartTravel.SetRange("Part Account No.","Part Account No.");
    TEPartTravel.SetRange("Line No.",0);
    TEPartTravel.DeleteAll;
    if TESetup."Codeunit ID Permission" <> 0 then begin
      "Journey Authorized" := false;
      "Journey Authorized By" := '';
      if ("Departure Date" <> 0D) and ("Arrival Date" <> 0D) then;
        CODEUNIT.Run(TESetup."Codeunit ID Permission",Rec);
    end;
    "Departure Date" := 0D;
    "Departure Time" := 0T;
    "Arrival Date" := 0D;
    "Arrival Time" := 0T;
    Kilometers := 0;
    "Voucher Type Driving" := '';
    Automatism (Rec,xRec,2);
    //IF "Account State" < "Account State"::Posted THEN BEGIN
      TELine.Reset;
      TELine.SetRange("Account No.","Account No.");
      TELine.SetRange("Part Account No.","Part Account No.");
      if TELine.Find('-') then begin
        TEAccount.CheckChangeAuthorization;
        TELine.DeleteAll(true);
      end;
    //END ELSE
      //ERROR(Text002);

    DocumentHooks.DeleteAllDocumentsPartAcc(Rec);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..15
    #21..38

    PartAccountHooks.DeleteRelatedData(Rec);
    DocumentHooks.DeleteAllDocumentsPartAcc(Rec);
    */
    //end;


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TESetup.Get;
    PriceCalculationType := TESetup.PriceCalculationType;
    if "Account No." = '' then begin
    #4..75
            if TEEmployee."Starting Point Travel" <> '' then
              "Departure-Place" := TEEmployee."Starting Point Travel"
            else begin
              if TEEmployee."Branch No." <> '' then begin
                TESetup.Get;
                if TESetup."Payroll Version" = TESetup."Payroll Version"::Lessor then
                  "Departure-Place" := GetBranchAddress.GetBranchAddress(TEEmployee."Branch No.");
                if TESetup."Payroll Version" = TESetup."Payroll Version"::Napa then
                  "Departure-Place" := GetBranchAddressNapa.GetBranchAddress(TEEmployee."Branch No.");
              end else begin
                CompanyRec.Get;
                "Departure-Place" := CompanyRec."Post Code" + ' ' + CompanyRec.City;
              end;
    #89..112
              TEDim.BalanceToTableID(TEAccount."Counter Balance Type"),TEAccount."Counter Balance No.",
              0,'',5050272,"Destination Code",DimTable,DimCode);
    CheckException(Rec,0,NightHours);
    CheckTime;
    CalculateDuration(0,0,0,0);
    if not IsServiceTier then
        Insert(false);

    if TETravel."Staff Car" <> '' then begin
      if TEVouchTypeCar.Get("Staff Car") and (Type = Type::Journey) and
        ("Tachometer Departure"= 0) and ("Tachometer Arrival" = 0) then begin
        if TEVouchType."Charge Tachometer" = true then begin
          "Staff Car KM" := true;
          TETravel.Reset;
          TETravel."Tachometer Arrival" := 0;
    #128..152
      end;
      if (TEVouchTypeCar."Voucher Type Driving Staff Car" <> '') and ("Main Travel Instrument" = '') then
        "Voucher Type Driving" :=  TEVouchType."Voucher Type Driving Staff Car";
      if (TEVouchTypeCar."Voucher Type Driving Staff Car" <> "Main Travel Instrument")
        and ("Main Travel Instrument" <> '')  then
        if not GuiAllowed then
          "Staff Car" := ''
        else
          if Confirm(Text016,true) then
            "Staff Car" := '';
    end;

    Automatism(Rec,xRec,0);
    TELine4.Reset;
    #167..175
    //CRK7.12.144.05 Start
    "Dimension Set ID" := TELine6.UpdTEPostingBuffer(5050255,"Account No.","Part Account No.",0);
    //CRK7.12.144.05 End
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..78
              if TEEmployee."Branch No." <> '' then
                "Departure-Place" := WagePostingFacade.GetBranchAddress(TEEmployee."Branch No.")
              else begin
    #86..115
    PartAccountHooks.ErrorIfDepartureTimeGTArrivalTime(Rec);
    #117..121
      if TEVouchTypeCar.Get("Staff Car") and (Type = Type::Journey) and ("Tachometer Departure"= 0) and ("Tachometer Arrival" = 0) then begin
        if TEVouchType."Charge Tachometer" then begin
    #125..155
      if (TEVouchTypeCar."Voucher Type Driving Staff Car" <> "Main Travel Instrument") and ("Main Travel Instrument" <> '')  then
        if not GuiAllowed then begin
          "Staff Car" := '';
          VouchTypeDrivingChangedMan := false;
        end else
          if Confirm(Text016,true) then begin
            "Staff Car" := '';
            VouchTypeDrivingChangedMan := false;
          end;
    end;

    // START ECM001.stw
    CreateBarCode;
    // STOP ECM001.stw
    #164..178
    */
    //end;


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetAccountData;
    TESetup.Get;
    TEAccount.CheckChangeAuthorization;
    "Last Date Modified" := Today;
    ActiveUser := UpperCase(UserId);

    "Modified By" := ActiveUser;
    if ("Departure Date" <> 0D)  and ("Arrival Date" <> 0D)
        then
      Type := Type::Journey
    else
      Type := Type::Account;

    CheckException(Rec,1,NightHours);   //Reihenfolge geändert wegen Record TETravel
    //Check on changes
    TETravel.Get("Account No.","Part Account No.");

    Modify;
    MainTravelInstrumentOld := TETravel."Main Travel Instrument";
    if (TETravel."Departure Date" <> "Departure Date") or (TETravel."Departure Time" <> "Departure Time")
       or (TETravel."Arrival Date" <> "Arrival Date") or (TETravel."Arrival Time" <> "Arrival Time")
       or (TETravel.Kilometers <> Kilometers)
       or (TETravel."Kilometers Balanced"  <>"Kilometers Balanced")
       or (TETravel.Lodging <> Lodging)
       or (TETravel."Private Boarding" <> "Private Boarding")
       or (TETravel."Country Code" <> "Country Code")
       or (TETravel."Account Type" <> "Account Type")
       or (TETravel."Voucher Type Lodging" <> "Voucher Type Lodging")
       or (TETravel."Voucher Type Boarding" <> "Voucher Type Boarding")
       or (TETravel."Voucher Type Driving" <> "Voucher Type Driving")
       or (TETravel."Expenses Group" <> "Expenses Group")
       or (TETravel."Number of Passengers" <> "Number of Passengers")
       or (TETravel."Travel-Type" <> "Travel-Type")
       or (TETravel."Official Journey Rationale 1" <> "Official Journey Rationale 1")
       or (TETravel."Main Travel Instrument" <> "Main Travel Instrument")
       or (TETravel."Staff Car" <> "Staff Car")
       or (TETravel."Destination Code" <> "Destination Code")
       or (TETravel."Create Breakfast" <> "Create Breakfast")
       or (TETravel."Expenses Group" <> "Expenses Group")
       or not GuiAllowed
       or ChangeIndicator then begin
       ChangeIndicator := false;

       CheckTime;
       CalculateDuration(0,0,0,0);
       if TETravel."Staff Car" <> '' then begin
         if TEVouchTypeCar.Get("Staff Car") and (Type = Type::Journey) and
           ("Tachometer Departure"= 0) and ("Tachometer Arrival" = 0) then begin
           if TEVouchTypeCar."Charge Tachometer" = true then begin
             TETravel."Tachometer Arrival" := 0;
             "Staff Car KM" := true;
             TETravel.Reset;
             TETravel.SetCurrentKey("Staff Car","Tachometer Arrival");
             TETravel.SetRange("Staff Car","Staff Car");
             if "Departure Date" <> 0D then
               TETravel.SetFilter("Departure Date",'<=%1',"Departure Date");
             TETravel.SetFilter("Travel No.",'<>%1',"Travel No.");
             TETravel.SetRange(Type,Type::Journey);
             TETravel.SetFilter(TETravel."Account State",'<%1',TETravel."Account State"::Reversed);
             if TETravel.Find('+') then begin
               "Tachometer Departure" := TETravel."Tachometer Arrival";
               "Tachometer Arrival" := TETravel."Tachometer Arrival";
             end;
             TEPostedTravel.SetCurrentKey("Staff Car","Tachometer Arrival");
             TEPostedTravel.SetRange("Staff Car","Staff Car");
             if "Departure Date" <> 0D then
               TEPostedTravel.SetFilter("Departure Date",'<=%1',"Departure Date");
             TEPostedTravel.SetFilter("Part Account No.",'<>%1',"Part Account No.");
             TEPostedTravel.SetRange(Type,Type::Journey);
             TEPostedTravel.SetFilter(TEPostedTravel."Account State",'<%1',TEPostedTravel."Account State"::Reversed);
             if TEPostedTravel.Find('+') then begin
               if TEPostedTravel."Tachometer Arrival" > TETravel."Tachometer Arrival" then begin
                 "Tachometer Arrival" := TEPostedTravel."Tachometer Arrival";
                 "Tachometer Departure" := TEPostedTravel."Tachometer Arrival";
               end;
             end;
           end;
         end;
         if (TEVouchTypeCar."Voucher Type Driving Staff Car" <> '') and ("Main Travel Instrument" = '') then
           "Voucher Type Driving" :=  TEVouchTypeCar."Voucher Type Driving Staff Car";
         if (TEVouchTypeCar."Voucher Type Driving Staff Car" <> "Main Travel Instrument")
           and ("Main Travel Instrument" <> '') then
             if not GuiAllowed then
               "Staff Car" := ''
             else
               if Confirm(Text016,true) then
                 "Staff Car" := '';

       end;
       Automatism (Rec,xRec,1);

    end;
    PartAccountHooks.CheckApproval(Rec,0);

    if TESetup."Codeunit ID Permission" <> 0 then begin
      if "Journey Authorized By" <> '' then begin
        xRec."Journey Authorized" := false;
        xRec."Journey Authorized By" := '';
        CODEUNIT.Run(TESetup."Codeunit ID Permission",xRec);
        CODEUNIT.Run(TESetup."Codeunit ID Permission",Rec);
      end;
    end;
    "Request changed" := true;
    //CRK7.12.144.05 Start
    "Dimension Set ID" := TELine6.UpdTEPostingBuffer(5050255,"Account No.","Part Account No.",0);
    //CRK7.12.144.05 End
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..40
       or ChangeIndicator
    then begin
       ChangeIndicator := false;

       PartAccountHooks.ErrorIfDepartureTimeGTArrivalTime(Rec);
       CalculateDuration(0,0,0,0);
       if TETravel."Staff Car" <> '' then begin
         if TEVouchTypeCar.Get("Staff Car") and (Type = Type::Journey) and ("Tachometer Departure"= 0) and ("Tachometer Arrival" = 0) then begin
    #49..79
           if not Rec.VouchTypeDrivingChangedMan then
             "Voucher Type Driving" :=  TEVouchTypeCar."Voucher Type Driving Staff Car";
         if (TEVouchTypeCar."Voucher Type Driving Staff Car" <> "Main Travel Instrument") and ("Main Travel Instrument" <> '') then
           if not GuiAllowed then
             "Staff Car" := ''
           else
             if Confirm(Text016,true) then
               "Staff Car" := '';
       end;
       Automatism (Rec,xRec,1);
    end;

    #93..103
    "Dimension Set ID" := TELine6.UpdTEPostingBuffer(5050255,"Account No.","Part Account No.",0);
    */
    //end;


    //Unsupported feature: Code Modification on "CalculateDuration(PROCEDURE 1)".

    //procedure CalculateDuration();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetAccountData;
    if ("Departure Date" <> 0D) and ("Departure Time" <> 0T) and
       ("Arrival Date" <> 0D) and ("Arrival Time" <>0T) then begin
      Duration := ("Arrival Date" - "Departure Date") * 24 +
                    ("Arrival Time" - "Departure Time") / 3600000;
    end;
    if "Employee No." = '' then begin
      GetAccountData;
      TEAccount.TestField("Employee-No.");
      "Employee No." := TEAccount."Employee-No.";

    end;
    TEEmployee.Get("Employee No.");
    if TEAccount."Document Type" <> TEAccount."Document Type"::"Credit-Memo" then begin
      DepartureDateTimeDecimal := DateTime2Decimal ("Departure Date","Departure Time");
      ArrivalDateTimeDecimal := DateTime2Decimal ("Arrival Date", "Arrival Time");
      TETravel3Tmp.DeleteAll;
      TETravel2.SetCurrentKey("Employee No.","Departure Date","Arrival Date");
      TETravel2.SetRange("Employee No.","Employee No.");
      TETravel2.SetFilter("Account State",'<>%1',TETravel2."Account State"::Reversed);
      if ("Departure Date" <> 0D) then
        TETravel2.SetFilter("Arrival Date",'%1..',"Departure Date");
      if "Arrival Date" <> 0D then
        TETravel2.SetFilter("Departure Date",'..%1',"Arrival Date")
      else
        TETravel2.SetFilter("Departure Date",'..%1',"Departure Date");
      if TETravel2.Find('-') then
        repeat
          TETravel3Tmp := TETravel2;
          if TEAccount2.Get(TETravel2."Account No.") then;
          if TEAccount2."Document Type" <> TEAccount2."Document Type"::"Credit-Memo" then
            if TETravel3Tmp.Insert then;
        until TETravel2.Next = 0;
      TEPostedTravel.Reset;
      TEPostedTravel.SetCurrentKey("Employee No.","Departure Date","Arrival Date");
      TEPostedTravel.SetRange("Employee No.","Employee No.");
      TEPostedTravel.SetFilter("Account State",'<>%1',TEPostedTravel."Account State"::Reversed);
      if ("Departure Date" <> 0D) then
        TEPostedTravel.SetFilter("Arrival Date",'%1..',"Departure Date");
      if "Arrival Date" <> 0D then
        TEPostedTravel.SetFilter("Departure Date",'..%1',"Arrival Date")
      else
        TEPostedTravel.SetFilter("Departure Date",'..%1',"Departure Date");
      if TEPostedTravel.Find('-') then
        repeat
          TETravel3Tmp.TransferFields(TEPostedTravel);
          TEPostedAccount2.Get(TEPostedTravel."Account No.");
          if TEPostedAccount2."Document-Type" <> TEPostedAccount2."Document-Type"::"Credit Memo" then
            if TETravel3Tmp.Insert then;
        until TEPostedTravel.Next = 0;
      TETravel3Tmp.SetCurrentKey("Employee No.","Departure Date","Arrival Date");

      if TETravel3Tmp.Find('+') then
        repeat
          Overlapping := true;
          DepartureTimeDateDecimalComp := DateTime2Decimal(TETravel3Tmp."Departure Date", TETravel3Tmp."Departure Time");
          ArrivalDateTimeDecimalComp := DateTime2Decimal(TETravel3Tmp."Arrival Date", TETravel3Tmp."Arrival Time");
          if (TETravel3Tmp."Account No." + Format(TETravel3Tmp."Part Account No.") <> "Account No." + Format("Part Account No."))
            and  (TETravel3Tmp."Account State" <> TETravel3Tmp."Account State"::Reversed) then begin
            if "Arrival Date" = 0D then begin        //Check only, if Arrivaldate is filled
              if (DepartureDateTimeDecimal <= DepartureTimeDateDecimalComp)
                or (DepartureDateTimeDecimal >= ArrivalDateTimeDecimalComp) then
                Overlapping := false;
              if "Departure Date" = TETravel3Tmp."Arrival Date" then begin
                if  ("Departure Time" = 0T )  then begin //Time Defaults
                  "Departure Time" := TETravel3Tmp."Arrival Time";
                  "End Duty Time" :=  TETravel3Tmp."Arrival Time";
                  DepartureDateTimeDecimal := DateTime2Decimal ("Departure Date","Departure Time");
                  Overlapping := false;
                end;
              end;
            end else begin            // If both dates filled, or in case of change
             if ((ArrivalDateTimeDecimal <= DepartureTimeDateDecimalComp)
               or  (DepartureDateTimeDecimal >= ArrivalDateTimeDecimalComp))   then
               Overlapping := false;
           end;
           if Overlapping then
              Error(Text007 + Text008, TETravel3Tmp."Account No.",TETravel3Tmp."Part Account No.",
                    TETravel3Tmp."Departure Date",TETravel3Tmp."Departure Time",
                    TETravel3Tmp."Arrival Date",TETravel3Tmp."Arrival Time",TEEmployee.Name);
          end;
        until TETravel3Tmp.Next(-1) = 0;

    end;
    if "Travel-Type" <> '' then begin
      TETravelType.Get("Travel-Type");
      if "Account Type" <> "Account Type"::Taxable then begin
        if  (TETravelType."Voucher Type Lodging 1 Day" <> '') and ("Departure Date" = "Arrival Date") then
          "Voucher Type Lodging" := TETravelType."Voucher Type Lodging 1 Day";
        if  (TETravelType."Voucher Type Lodging Sev. Days" <> '') and ("Departure Date" <> "Arrival Date") then
          "Voucher Type Lodging" := TETravelType."Voucher Type Lodging Sev. Days";
      end else begin
        if ("Travel-Type" <> '') then begin
          if TETravelType."Acceptance Lodging Dep." then begin
            if  ("Departure Date" = "Arrival Date") then
              "Voucher Type Lodging" := TETravelType."Voucher Type L. Dep. 1 Day";
            if ("Departure Date" <> "Arrival Date") then
              "Voucher Type Lodging" := TETravelType."Voucher Type L. Dep. S. Days";
          end;
        end;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    //die ganzen Parameter werden nirgendwo verwendet, könnten also genauso gut lokale Variable sein.
    //Der Aufruf aus allen Objekten ist immer CalculateDuration(0,0,0,0);

    //Zeitberechnung...
    if ("Departure Date" <> 0D) and ("Departure Time" <> 0T) and ("Arrival Date" <> 0D) and ("Arrival Time" <>0T) then
      Duration := ("Arrival Date" - "Departure Date") * 24 + ("Arrival Time" - "Departure Time") / 3600000;


    //Prüfung auf Überschneidung mit anderen Reisen...
    GetAccountData();
    if "Employee No." = '' then begin
      TEAccount.TestField("Employee-No.");
      "Employee No." := TEAccount."Employee-No.";
    end;

    #14..16
      //Puffer aus ungebuchten und gebuchten Reisen für diesen Mitarbeiter aufbauen...
    #17..50

      TETravel3Tmp.SetCurrentKey("Employee No.","Departure Date","Arrival Date");
    #53..57
          if (TETravel3Tmp."Account No." + Format(TETravel3Tmp."Part Account No.") <> "Account No." + Format("Part Account No.")) and
             (TETravel3Tmp."Account State" <> TETravel3Tmp."Account State"::Reversed)
          then begin
            if "Arrival Date" = 0D then begin        //Check only, if Arrivaldate is filled
              if (DepartureDateTimeDecimal <= DepartureTimeDateDecimalComp) or (DepartureDateTimeDecimal >= ArrivalDateTimeDecimalComp) then
    #63..72
              if ((ArrivalDateTimeDecimal <= DepartureTimeDateDecimalComp) or (DepartureDateTimeDecimal >= ArrivalDateTimeDecimalComp)) then
               Overlapping := false;
            end;
            if Overlapping then begin
              TEEmployee.Get("Employee No.");
    #78..80
            end;
          end;
        until TETravel3Tmp.Next(-1) = 0;
    end;

    #85..102
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: lTELine) (VariableCollection) on "TravelLineExists(PROCEDURE 5)".



    //Unsupported feature: Code Modification on "TravelLineExists(PROCEDURE 5)".

    //procedure TravelLineExists();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TELine.Reset;
    TELine.SetRange("Account No.","Account No.");
    TELine.SetRange("Part Account No.","Part Account No.");
    exit(TELine.Find('-'));
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    lTELine.SetRange("Account No.","Account No.");
    lTELine.SetRange("Part Account No.","Part Account No.");
    exit(not lTELine.IsEmpty());
    */
    //end;


    //Unsupported feature: Code Modification on "Automatism(PROCEDURE 8)".

    //procedure Automatism();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ShowCheckMessage := false;
    TESetup.Get;
    Explanation := true;
    if TESetup."Automatic Lines" then begin
        if "Travel-Type" <> '' then begin
           TETravelType.Get("Travel-Type");
        if TETravelType."Explanation Necessary" = true then
          if "Official Journey Rationale 1" = '' then
            Explanation := false;
      end;
      Clear(Vouchtypes);

      if ("Departure Date" <> 0D) and ("Arrival Time" <> 0T) and ("Arrival Date" <> 0D)
        and ("Departure Time" <> 0T) and Explanation then begin
        TestField("Country Code");
        TELine.Reset;
        TELine.SetRange("Account No.",TETravelLocal."Account No.");
    #18..30
                TELine.Delete(true);
              end;
            end else begin
                if TEVouchType.Get("Voucher Type Lodging") then begin
                   if TEVouchType."Additional Voucher Type" <> '' then
                     AddVouchType := TEVouchType."Additional Voucher Type"
                   else
    #38..169

    if ShowCheckMessage then
      SetShowCheckMessage(TETravelLocal);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4
      if "Travel-Type" <> '' then begin
        TETravelType.Get("Travel-Type");
        if TETravelType."Explanation Necessary" then
    #8..11
      PartAccountHooks.RemovePartAccountLinesOutofDateRange(Rec);

      if ("Departure Date" <> 0D) and ("Arrival Time" <> 0T) and ("Arrival Date" <> 0D) and ("Departure Time" <> 0T) and Explanation then begin
    #15..33
              if TEVouchType.Get("Voucher Type Lodging") then begin
    #35..172
    */
    //end;


    //Unsupported feature: Code Modification on "CheckMultiJournals(PROCEDURE 18)".

    //procedure CheckMultiJournals();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetAccountData;
    if ((TETravelXrec."Departure Date" <> 0D) and (TETravelXrec."Arrival Time" <> 0T) and
      (TETravelXrec."Arrival Date" <> 0D) and (TETravelXrec."Departure Time" <> 0T)) or
    #4..106
                        end;
                      until TELine4.Next = 0;
                   end else
                     TELine3.InsertVouchtype;

                end;

    #114..123
                TELine3."ISV Job Task" := TELine2."ISV Job Task";
                TELine3."ISV Job Task Line No." := TELine2."ISV Job Task Line No.";
                CheckPostedLines;
                TELine3.RecalculateAmounts(TELine3,false);
                TELine3.Modify;
                //CreateVouchTypes(TETravelLocal,TRUE,Source);
              end;
    #131..150
          end;
        end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..109
                     PartAccountLineHooks.InsertVouchtype(TELine3);
    #111..126
                PartAccountLineHooks.RecalculateAmounts(TELine3,false);
    #128..153
    */
    //end;


    //Unsupported feature: Code Modification on "Plausibility(PROCEDURE 1113400013)".

    //procedure Plausibility();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TESetup.Get;
    Errormessage := '';
    if (TESetup."Detailfield Destination" = TESetup."Detailfield Destination"::Mandatory) and
      (ParTravel.Destination = '')   then
      if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab2) then
        Errormessage := Text037;
    if (TESetup."Detailfield Travel Type" = TESetup."Detailfield Travel Type"::Mandatory) and
      (ParTravel."Travel-Type" = '')   then
      if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab2) then
        Errormessage := Text038;
    if (TESetup."Detailfield Purpose" = TESetup."Detailfield Purpose"::Mandatory) and
      (ParTravel."Travel-Purpose" = '')   then
      if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab2) then
        Errormessage := Text039;
    if (TESetup."Detailfield Job" = TESetup."Detailfield Job"::Mandatory) and
      (ParTravel."Job No./Customer" = '')   then
      if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab2) then
        Errormessage := Text040;
    if (TESetup."Detailfield Dimension 1" = TESetup."Detailfield Dimension 1"::Mandatory) and
      (ParTravel."Shortcut Dimension 1 Code" = '')   then
      if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab2) then
        Errormessage := Text041;
    if (TESetup."Detailfield Dimension 2" = TESetup."Detailfield Dimension 2"::Mandatory) and
      (ParTravel."Shortcut Dimension 2 Code" = '')   then
      if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab2) then
        Errormessage := Text042;
    if (TESetup."Detailfield Resource" = TESetup."Detailfield Resource"::Mandatory) and
      (ParTravel."Resource No." = '')   then
      if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab2) then
        Errormessage := Text043;
    if (TESetup."Detailfield Travel Instrument" = TESetup."Detailfield Travel Instrument"::Mandatory) and
      (ParTravel."Travel Selection" = ParTravel."Travel Selection"::" ")   then
      if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab3) then
        Errormessage := Text044;
    if (TESetup."Detailfield Reason Code" = TESetup."Detailfield Reason Code"::Mandatory) and
      (ParTravel."Reason Code" = '')   then
      if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab1) then
        Errormessage := Text045;
    if (TESetup."Detailfield Expenses Group" = TESetup."Detailfield Expenses Group"::Mandatory) and
      (ParTravel."Expenses Group" = '')   then
      if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab2) then
        Errormessage := Text046;
    if (PlausibilityRange = PlausibilityRange::All) or (PlausibilityRange = PlausibilityRange::Tab4) then
      TELine3.Checkboarding(false,ParTravel."Account No.",ParTravel."Part Account No.");
    //IF (PlausibilityRange = PlausibilityRange::All) THEN
      //ParTravel.VALIDATE("Country Code");
    if (PlausibilityRange = PlausibilityRange::All) then begin
      if (ParTravel."Travel Selection" = ParTravel."Travel Selection"::Bahn  ) and
          (ParTravel."Train Selection Ticket Type"=  ParTravel."Train Selection Ticket Type"::" ") then
            Errormessage := Text049;
      if (ParTravel."Travel Selection" = ParTravel."Travel Selection"::Flugzeug  ) and
          (ParTravel."Flight-Type"=  ParTravel."Flight-Type"::"First Class ") then
            Errormessage := Text050;
      if (ParTravel."Travel Selection" = ParTravel."Travel Selection"::Mitfahrer  ) and
          (ParTravel.Driver=  '') then
            Errormessage := Text051;
      PartAccountHooks.CheckEntertainmentReceiptNecessary(Rec,Errormessage);
      PartAccountHooks.CheckDocumentUploadMandatory(Rec,Errormessage);
      PartAccountHooks.CheckVoucherValidity(Rec,Errormessage);
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    PartAccountHooks.PlausibilityCheck(ParTravel,PlausibilityRange,Errormessage);
    */
    //end;

    procedure ShowEmailText()
    begin
        PartAccountHooks.ShowEmailText(Rec);
    end;

    local procedure _ECMF_()
    begin
    end;

    procedure CreateBarCode()
    var
        ECMBridgeSetupLoc: Record "ECMBridge Setup";
        NoSeriesManagementLoc: Codeunit NoSeriesManagement;
        CreateNoSeriesBarcodeLoc: Boolean;
    begin
        // START ECM001.stw
        CreateNoSeriesBarcodeLoc := true;
        if not ECMBridgeSetupLoc.Get or ECMBridgeSetupLoc."Archiving Active" = false then begin
            CreateNoSeriesBarcodeLoc := false;
        end else begin
            if ECMBridgeSetupLoc."Barcode Travel Document" = '' then begin
                Message(C_ECM_NoSeriesMissingMsg, ECMBridgeSetupLoc.TableCaption);
                CreateNoSeriesBarcodeLoc := false;
            end;
        end;

        if CreateNoSeriesBarcodeLoc then begin
            Barcode := Format(NoSeriesManagementLoc.GetNextNo(ECMBridgeSetupLoc."Barcode Travel Document", Today, true))
        end else begin
            Barcode := '';
        end;
        // STOP ECM001.stw
    end;

    var
        WagePostingFacade: Codeunit "CRK Wage Posting Facade";

    var
        PartAccountLineHooks: Codeunit "CRK Part Account Line Hooks";

    var
        C_ECM_NoSeriesMissingMsg: Label 'No barcode created. %1 is not configured.';
}

