pageextension 50311 HISpageextension50311 extends "CRK Part Account List"
{
    var
        lAccountNo: Code[20];


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if TEEmployee.Get("Employee No.") then;
        if PostedAccount.Get("Account No.","Part Account No.") then begin
          PostedAccount.CalcFields("Total Amount (LCY)","Total Charged Job (LCY)","Total Payed (LCY)");
          TotalAmount := PostedAccount."Total Amount (LCY)";
          TotalCharged := PostedAccount."Total Charged Job (LCY)";
          TotalPayed := PostedAccount."Total Payed (LCY)";
        end;
        if PostAccount.Get("Account No.") then;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CalcFields("Total Amount (LCY)","Total Charged (LCY)","Total Payed (LCY)");
        TotalAmount := "Total Amount (LCY)";
        TotalCharged := "Total Charged (LCY)";
        TotalPayed := "Total Payed (LCY)";

        #1..8
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

        //trigger (Variable: lAccountNo)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //Returncode Warranty
        //1 no filter
        //2 Employee
        #4..20

        CalcFields("Group Authorization");
        CalcFields("Employee Authorization");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //Filter aus Standard-Drilldown eines kalkulierten Feldes in Filtergruppe 2 "verschieben" damit ihn niemand auflösen kann...
        lAccountNo := GetFilter("Account No.");
        SetRange("Account No.");
        FilterGroup(2);
        SetRange("Account No.",lAccountNo);
        FilterGroup(0);

        #1..23
        */
        //end;
}

