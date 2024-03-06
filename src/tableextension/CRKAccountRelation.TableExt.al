tableextension 50289 "HISCRK Account Relation" extends "CRK Account Relation"
{
    fields
    {
        //Unsupported feature: Code Modification on ""Pay Type"(Field 30).OnLookup".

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

        //Unsupported feature: Code Modification on ""Pay Type Reverse"(Field 33).OnLookup".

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
    }
}
