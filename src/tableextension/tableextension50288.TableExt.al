tableextension 50288 HIStableextension50288 extends "CRK Splitting"
{
    fields
    {

        //Unsupported feature: Code Modification on ""Job No./Customer"(Field 10).OnValidate".

        //trigger /Customer"(Field 10)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TESetup.Get;
        if "Job No./Customer" <> '' then begin
          if TESetup."Job Integration" = TESetup."Job Integration"::Job then
        #4..8
        end;

        if not TESetup."No Dimensions Job" then begin
          GetDimInformation(DimTable,DimCode);
          CreateDim(DimTable,DimCode);
        end;

        SplittingHooks.CalcTotalAmountJob(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
          GetDimInformation(lDimTable,lDimCode);
          CreateDim(lDimTable,lDimCode);
        #14..16
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on ""Job Task"(Field 33).OnValidate".

        //trigger (Variable: lDimTable)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on ""Job Task"(Field 33).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SplittingHooks.ErrorIfTaskIsNotAccount(Rec);

        if not TESetup."No Dimensions Job" then begin
          GetDimInformation(DimTable,DimCode);
          CreateDim(DimTable,DimCode);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
          GetDimInformation(lDimTable,lDimCode);
          CreateDim(lDimTable,lDimCode);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on ""Travel-Purpose"(Field 50).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if PAGE.RunModal(5050302,lTETravelPurpose) = ACTION::LookupOK then begin
          "Travel-Purpose" := lTETravelPurpose.Purpose;
          "Purpose Code" := lTETravelPurpose.Code;
          Validate("Travel-Purpose");
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        SplittingHooks.LookupTravelPurpose(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on ""Travel-Purpose"(Field 50).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TESetup.Get;
        if (lTETravelPurpose.Get(CopyStr("Travel-Purpose",1,20))) and ("Travel-Purpose" <> '') then begin
          "Travel-Purpose" := lTETravelPurpose.Purpose;
        #4..25
        end;

        if not TESetup."No Dimensions Purpose" then begin
          GetDimInformation(DimTable,DimCode);
          CreateDim(DimTable,DimCode);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..28
          GetDimInformation(lDimTable,lDimCode);
          CreateDim(lDimTable,lDimCode);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "Description(Field 57).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        lTEAccount.Get("Account No.");
        lTEDestination.FilterGroup(2);
        lTEDestination.SetFilter("Employee No.",'%1|%2',lTEAccount."Employee-No.",'');
        lTEDestination.SetFilter(State,'%1|%2',lTEDestination.State::Both,lTEDestination.State::Destination);
        lTEDestination.FilterGroup(0);

        if PAGE.RunModal(5050300,lTEDestination) = ACTION::LookupOK then begin
          Description := lTEDestination.Destination;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        SplittingHooks.LookupDestination(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on ""Pay Type Payment"(Field 59).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalcFields("Payroll Version");
        if "Payroll Version" = "Payroll Version"::Lessor then
          PayLessor.LookupPayType("Pay Type Payment");
        if "Payroll Version" = "Payroll Version"::Napa then
          PayNapa.LookupPayType("Pay Type Payment");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        WagePostingFacade.LookupPayType("Pay Type Payment");
        */
        //end;


        //Unsupported feature: Code Insertion on ""Pay Type Payment"(Field 59)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        WagePostingFacade.CheckPayType("Pay Type Payment");
        */
        //end;


        //Unsupported feature: Code Modification on ""Pay Type Payment Reverse"(Field 64).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalcFields("Payroll Version");
        if "Payroll Version" = "Payroll Version"::Lessor then
          PayLessor.LookupPayType("Pay Type Payment Reverse");
        if "Payroll Version" = "Payroll Version"::Napa then
          PayNapa.LookupPayType("Pay Type Payment Reverse");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        WagePostingFacade.LookupPayType("Pay Type Payment Reverse");
        */
        //end;


        //Unsupported feature: Code Insertion on ""Pay Type Payment Reverse"(Field 64)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        WagePostingFacade.CheckPayType("Pay Type Payment Reverse");
        */
        //end;


        //Unsupported feature: Code Modification on ""Purpose Code"(Field 66).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TESetup.Get;
        lTEAccount.Get("Account No.");
        lDimTable[1] := 5050273;
        lDimTable[2] := 1001;
        lDimCode[1] := "Purpose Code";
        lDimCode[2] := '';

        if not TESetup."No Dimensions Purpose" then begin
          GetDimInformation(DimTable,DimCode);
          CreateDim(DimTable,DimCode);
        end;
        if "Purpose Code" <> '' then begin
          lTETravelPurpose.Get("Purpose Code");
          "Travel-Purpose":= lTETravelPurpose.Purpose;
        end else
          "Travel-Purpose" := '';
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
          GetDimInformation(lDimTable,lDimCode);
          CreateDim(lDimTable,lDimCode);
        #11..16
        */
        //end;
    }


    //Unsupported feature: Code Insertion (VariableCollection) on "OnInsert".

    //trigger (Variable: lDimTable)()
    //Parameters and return type have not been exported.
    //begin
    /*
    */
    //end;


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if ("Date From" <> 0D) and ("Time From" <> 0T) and
       ("Date Until" <> 0D) and ("Time Until" <> 0T) then begin
       //INSERT(FALSE);
    #4..20
        "VAT Business Posting Group" := TempTeLine."VAT Business Posting Group";
        "Gen. Product Posting Group" := TempTeLine."Product Posting Group";
        "VAT Product Posting Group" := TempTeLine."VAT Product Posting Group";
        GetDimInformation(DimTable,DimCode);
        CreateDim(DimTable,DimCode);
      end;
    end;
    //CRK7.12.144.12  begin
    if ("Table-Type" = "Table-Type"::"Part-Travel") then begin
      if TETravel.Get("Account No.","Part Account No.") then begin
        "Shortcut Dimension 1 Code" := TEPartAccount."Shortcut Dimension 1 Code";
        "Shortcut Dimension 2 Code" := TEPartAccount."Shortcut Dimension 2 Code";
      end;
    end;
    //CRK7.12.144.12   end
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..23
        //GetDimInformation(lDimTable,lDimCode);
        //CreateDim(lDimTable,lDimCode);
      end;
    end;
    if ("Table-Type" = "Table-Type"::"Part-Travel") then
    #30..32
        "Job No./Customer" := TEPartAccount."Job No./Customer";
        "Job Task" := TEPartAccount."Job Task Code";
        "ISV Job No." := TEPartAccount."ISV Job No.";
        "ISV Job Task" := TEPartAccount."ISV Job Task";
        "ISV Job Task Line No." := TEPartAccount."ISV Job Task Line No.";
      end;
    */
    //end;


    //Unsupported feature: Code Modification on "GetDimInformation(PROCEDURE 1113400030)".

    //procedure GetDimInformation();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    lAccount.Get("Account No.");
    lPartAccount.Get("Account No.","Part Account No.");
    if "Table-Type" = "Table-Type"::Splitting then
    #4..78
      pDimTableNo[10] := 1001;
      pDimCode[10] := "Job Task";
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..81
    OnAfterGetDimInformation(Rec, CurrFieldNo, pDimTableNo, pDimCode);
    */
    //end;


    //Unsupported feature: Code Modification on "CreateDim(PROCEDURE 26)".

    //procedure CreateDim();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    "Shortcut Dimension 1 Code" := '';
    "Shortcut Dimension 2 Code" := '';
    lTEDim.GetPreviousTEDefaultDim(5050254,"Account No.",0,0,0,"Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
    lTEDim.GetDefaultDim(pDimTable,pDimCode,TESetup."Source Code","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code","Job No./Customer","Job Task");

    lDimSetIDArray[1] := lTEDim.GetDimensionSetIdFromTempDimBuf2();
    lDimSetIDArray[2] := DimMGT.CreateDimSetFromJobTaskDim("Job No./Customer","Job Task","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
    "Dimension Set ID" := DimMGT.GetCombinedDimensionSetID(lDimSetIDArray,"Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
    DimMGT.GetShortcutDimensions("Dimension Set ID",lShortcutDimCode);
    Dimension3 := lShortcutDimCode[3];
    Dimension4 := lShortcutDimCode[4];
    Dimension5 := lShortcutDimCode[5];
    Dimension6 := lShortcutDimCode[6];
    Dimension7 := lShortcutDimCode[7];
    Dimension8 := lShortcutDimCode[8];
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    "Shortcut Dimension 1 Code" := '';
    "Shortcut Dimension 2 Code" := '';
    if "Dimension Set ID" = 0 then begin
      lTEDim.GetPreviousTEDefaultDim(5050256,"Account No.","Part Account No.","Line No.",0,"Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
      lTEDim.GetDefaultDim(pDimTable,pDimCode,TESetup."Source Code","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code","Job No./Customer","Job Task");
    end;

    OnAfterFoundDim(Rec, CurrFieldNo, pDimTable, pDimCode);
    if "Dimension Set ID" = 0 then
      lDimSetIDArray[1] := lTEDim.GetDimensionSetIdFromTempDimBuf2()
    else
      lDimSetIDArray[1] := "Dimension Set ID";
    lDimSetIDArray[2] := DimMGT.CreateDimSetFromJobTaskDim("Job No./Customer","Job Task","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
    "Dimension Set ID" := DimMGT.GetCombinedDimensionSetID(lDimSetIDArray,"Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
    lTEDim.InsertTEDimFromDimSetID("Dimension Set ID",5050275,"Account No.","Part Account No.","Line No.","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");

    #9..15
    */
    //end;

    local procedure "-- Publisher"()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetDimInformation(var CRKSplitting: Record "CRK Splitting"; var FieldNo: Integer; var DimTableNo: array[12] of Integer; var DimCode: array[12] of Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFoundDim(var CRKSplitting: Record "CRK Splitting"; var FieldNo: Integer; var DimTableNo: array[12] of Integer; var DimCode: array[12] of Code[20])
    begin
    end;

    var
        lDimTable: array[12] of Integer;
        lDimCode: array[12] of Code[20];

    var
        lDimTable: array[12] of Integer;
        lDimCode: array[12] of Code[20];


        //Unsupported feature: Property Modification (Dimensions) on ""Travel-Purpose"(Field 50).OnValidate.lDimTable(Variable 1113400002)".

        //var
        //>>>> ORIGINAL VALUE:
        //"Travel-Purpose" : 2;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //"Travel-Purpose" : 12;
        //Variable type has not been exported.


        //Unsupported feature: Property Modification (Dimensions) on ""Travel-Purpose"(Field 50).OnValidate.lDimCode(Variable 1113400001)".

        //var
        //>>>> ORIGINAL VALUE:
        //"Travel-Purpose" : 2;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //"Travel-Purpose" : 12;
        //Variable type has not been exported.


        //Unsupported feature: Property Modification (Dimensions) on ""Purpose Code"(Field 66).OnValidate.lDimTable(Variable 1113400004)".

        //var
        //>>>> ORIGINAL VALUE:
        //"Purpose Code" : 2;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //"Purpose Code" : 12;
        //Variable type has not been exported.


        //Unsupported feature: Property Modification (Dimensions) on ""Purpose Code"(Field 66).OnValidate.lDimCode(Variable 1113400003)".

        //var
        //>>>> ORIGINAL VALUE:
        //"Purpose Code" : 2;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //"Purpose Code" : 12;
        //Variable type has not been exported.

    var
        lDimTable: array[12] of Integer;
        lDimCode: array[12] of Code[20];

    var
        WagePostingFacade: Codeunit "CRK Wage Posting Facade";
}

