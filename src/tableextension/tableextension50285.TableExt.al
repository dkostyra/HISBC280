tableextension 50285 HIStableextension50285 extends "CRK Posted Part Account Line"
{
    fields
    {

        //Unsupported feature: Code Insertion on ""Pay Type"(Field 21)".

        //trigger OnLookup(var Text: Text): Boolean
        //begin
        /*
        WagePostingFacade.LookupPayType("Pay Type");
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
        field(1010; HISSuppressShow; Boolean)
        {
            Caption = 'Suppress show';
            Description = 'wird aus der Stufe in die Belegzeile übernommen und hat im Standard keine weitere Funktionalität; kann für Filterungen in eigenen Pages verwendet werden';
        }
    }

    var
        WagePostingFacade: Codeunit "CRK Wage Posting Facade";
}

