pageextension 50174 HISpageextension50174 extends "Cost Account Schedule Names"
{
    actions
    {

        //Unsupported feature: Code Modification on "CopyCostAccountSchedule(Action 5000000).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CurrPage.SetSelectionFilter(AccScheduleName);
        REPORT.RunModal(REPORT::"Create COA Fiscal Year",true,true,AccScheduleName);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CurrPage.SetSelectionFilter(AccScheduleName);
        REPORT.RunModal(REPORT::"Copy Cost Account Schedule",true,true,AccScheduleName);
        */
        //end;
    }
}

