pageextension 50103 HISpageextension50103 extends "Posted Assembly Order"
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
                Caption = 'Assembly Spare Parts';
                ApplicationArea = All;
                ShowFilter = false;
                SubPageLink = "No." = FIELD("No.");
                SubPageView = SORTING("No.", Type, "Line No.")
                              ORDER(Ascending)
                              WHERE(Type = CONST("Spare Part"));
            }
            part("Assembly Package"; "HISPosted Assembly Packing")
            {
                Caption = 'Assembly Package';
                ApplicationArea = All;
                ShowFilter = false;
                SubPageLink = "No." = FIELD("No.");
                SubPageView = SORTING("No.", Type, "Line No.")
                              ORDER(Ascending)
                              WHERE(Type = CONST(Coverage));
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

