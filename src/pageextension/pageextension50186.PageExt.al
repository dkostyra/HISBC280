pageextension 50186 HISpageextension50186 extends "Purch. Inv. Led. Entries"
{
    actions
    {

        //Unsupported feature: Code Modification on ""Add entries"(Action 5025902).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if PurchLine."Job No." = '' then begin
          Error(C_PSA_MissingJobNoErr);
        end;
        #4..18
        JobLedgerEntry.SetRange("Cust. / Vend Type",JobLedgerEntry."Cust. / Vend Type"::" "); //keine Posten aus EK-Rechnungen
        //stop psa006.mr
        JobLedgerEntry.FilterGroup(0);
        JobLedgerEntry.SetRange("Work Package Code",PurchLine."Work Package Code");
        JobLedgerEntry.SetRange("Phase Code",PurchLine."Phase Code");
        JobLedgerEntry.SetRange("Task Code",PurchLine."Task Code");
        JobLedgerEntry.SetRange("Step Code",PurchLine."Step Code");
        if PurchLine."To-Do No." <> '' then
          JobLedgerEntry.SetRange("To-Do No.",PurchLine."To-Do No.");
        //start psa006.mr
        #29..47

        PurchLine."Corr. Job Manual" := false;
        CalcAmounts;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..21
        // HIS.DAKO++
        if PurchLine."Work Package Code" <> '' then
        // HIS.DAKO++
          JobLedgerEntry.SetRange("Work Package Code",PurchLine."Work Package Code");
        // HIS.DAKO++
        if PurchLine."Phase Code" <> '' then
        // HIS.DAKO++
          JobLedgerEntry.SetRange("Phase Code",PurchLine."Phase Code");
        // HIS.DAKO++
        if PurchLine."Task Code" <> '' then
        // HIS.DAKO++
          JobLedgerEntry.SetRange("Task Code",PurchLine."Task Code");
        // HIS.DAKO++
        if PurchLine."Step Code" <> '' then
        // HIS.DAKO++
          JobLedgerEntry.SetRange("Step Code",PurchLine."Step Code");
        #26..50
        */
        //end;
    }
}

