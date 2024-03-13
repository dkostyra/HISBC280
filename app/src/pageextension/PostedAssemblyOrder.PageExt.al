pageextension 50103 "HISPosted Assembly Order" extends "Posted Assembly Order"
{
    // #1..12
    //
    // 001 2022-05-17  DAKO  HIS Merge   New PartPages Assembly Spare Parts, Assembly Package
    layout
    {
        addafter(Lines)
        {
            part("Assembly Spare Parts"; "HISPosted Assembly Spare Parts")
            {
                ApplicationArea = All;
                Caption = 'Assembly Spare Parts';
                ShowFilter = false;
                SubPageLink = "No." = field("No.");
                SubPageView = sorting("No.", Type, "Line No.")
                              order(ascending)
                              where(Type = const("Spare Part"));
            }
            part("Assembly Package"; "HISPosted Assembly Packing")
            {
                ApplicationArea = All;
                Caption = 'Assembly Package';
                ShowFilter = false;
                SubPageLink = "No." = field("No.");
                SubPageView = sorting("No.", Type, "Line No.")
                              order(ascending)
                              where(Type = const(Coverage));
            }
        }
    }
    actions
    {
        //Unsupported feature: Code Modification on "Print(Action 28).OnAction".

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
