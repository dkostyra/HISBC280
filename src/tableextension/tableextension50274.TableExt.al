tableextension 50274 HIStableextension50274 extends "CRK Employee"
{
    fields
    {
        modify(Period)
        {
            Caption = 'Formula Periodstart';
        }

        //Unsupported feature: Code Modification on ""Employee No. (Pay)"(Field 32).OnLookup".

        //trigger  (Pay)"(Field 32)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TESetup.Get;
        if TESetup."Payroll Version" = TESetup."Payroll Version"::Lessor then
           PayManagement.LookupEmployee(Rec);
        if TESetup."Payroll Version" = TESetup."Payroll Version"::Napa then
           PayManagementNapa.LookupEmployee(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        WagePostingFacade.LookupEmployee(Rec);
        */
        //end;


        //Unsupported feature: Code Insertion on ""Employee No. (Pay)"(Field 32)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        WagePostingFacade.CheckEmployee(Rec);
        */
        //end;

        //Unsupported feature: Property Deletion (InitValue) on "Period(Field 66)".


        //Unsupported feature: Property Deletion (DataClassification) on ""User ID"(Field 101)".

        field(200; "HISno transfer to payroll"; Boolean)
        {
            Caption = 'no transfer to payroll';
        }
        field(750; HISPeriodendFormula; DateFormula)
        {
            Caption = 'Formula Periodend';
        }
        field(751; HISNoPeriodDefault; Boolean)
        {
            Caption = 'no period defaults from setup';
            Description = 'damit werden trotz leerer Perioden-Felder im Mitarbeiter nicht die Periodenformeln aus der Einrichtung verwendet';
        }
    }


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TESetup.Get;
    if "No." = '' then begin
      TESetup.TestField("Employee-Numbers");
    #4..10
    "Vouch Type Lodging Dep." := TESetup."Voucher Type Lodging Dep.";
    "Vouch Type Trav. Dep." := TESetup."Voucher Type Traveling Dep.";
    "Country Code" := TESetup."Country Code";
    "Starting Day" := TESetup."Starting Day";
    "Base Calendar" := TESetup."Base Calendar";
    Period := TESetup.Period;
    DimAdmin.UpdateDefaultDim(
      5050250,"No.",
      "Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..13
    "Duration Calculation" := TESetup."Duration Calculation";
    "Base Calendar" := TESetup."Base Calendar";
    "Permission by E-Mail" := TESetup."E-Mail Authorization";
    DimAdmin.UpdateDefaultDim(5050250,"No.","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
    */
    //end;

    procedure GetPeriodStartCaption() rCaption: Text
    begin
        rCaption := OtherTableHooks.GetEmployeePeriodStartDateCaption(Rec);
    end;

    procedure GetPeriodEndCaption() rCaption: Text
    begin
        rCaption := OtherTableHooks.GetEmployeePeriodEndDateCaption(Rec);
    end;

    var
        WagePostingFacade: Codeunit "CRK Wage Posting Facade";
}

