pageextension 50104 "HISPosted Assembly Orders" extends "Posted Assembly Orders"
{
    actions
    {
        //Unsupported feature: Code Modification on "Print(Action 20).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CurrPage.SetSelectionFilter(PostedAssemblyHeader);
        PostedAssemblyHeader.PrintRecords(true);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CurrPage.SetSelectionFilter(PostedAssemblyHeader);
        if PostedAssemblyHeader.FindFirst then  // HIS.DAKO++
          PostedAssemblyHeader.PrintRecords(true);
        */
        //end;
    }
}
