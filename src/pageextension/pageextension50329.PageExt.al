pageextension 50329 HISpageextension50329 extends "CRK external Payroll Transfer"
{

    //Unsupported feature: Property Modification (UsageCategory) on ""CRK external Payroll Transfer"(Page 5050362)".

    AdditionalSearchTerms = 'payroll,payroll data,transfer,travel expenses';
    layout
    {
        addafter("Employee No.(Payroll)")
        {
            field("HISBranch No."; "Branch No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
    actions
    {


        //Unsupported feature: Code Modification on ""show only not exported"(Action 1113400030).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Rec.SetRange("No Of Transfers",0);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Rec.SetRange("No Of Transfers",0);
        EnableControls();
        */
        //end;


        //Unsupported feature: Code Modification on ""show all"(Action 1113400031).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Rec.Reset();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Rec.Reset();
        EnableControls();
        */
        //end;
        addfirst(navigation)
        {
            action("HISalte Version")
            {
                ApplicationArea = All;
                Caption = 'alte Version';
                Image = ViewPage;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
                ToolTip = 'old version of payroll-export';
                Visible = OldVersionVisible;

                trigger OnAction()
                begin
                    PAGE.Run(PAGE::"CRK Export Wages Table");
                end;
            }
        }
    }

    var
        OldVersionVisible: Boolean;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        EnableControls();
        MessageIfExportNotVisible();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Rec.SetRange("No Of Transfers",0);  //nur nicht exportierte anzeigen
        EnableControls();
        MessageIfExportNotVisible();
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: lWagesTable) (VariableCollection) on "EnableControls(PROCEDURE 1113400000)".



        //Unsupported feature: Code Modification on "EnableControls(PROCEDURE 1113400000)".

        //procedure EnableControls();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        lTESetup.Get();
        ExportVisible := lTESetup."Payroll Version" = lTESetup."Payroll Version"::Others;
        ExportEnabled := not IsEmpty;

        CurrPage.Update(false);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        OldVersionVisible := not lWagesTable.IsEmpty();

        CurrPage.Update(false);
        */
        //end;


        //Unsupported feature: Code Modification on "ExportWages(PROCEDURE 1113400002)".

        //procedure ExportWages();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        lSetup.Get();
        if lSetup.ObjectIDExportTEWages <> 0 then
          XMLPORT.Run(lSetup.ObjectIDExportTEWages,true,false)
        else
          XMLPORT.Run(XMLPORT::"CRK Export extern Payrolldata",true,false);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        lSetup.Get();
        if lSetup.ObjectIDExportTEWages <> 0 then
          XMLPORT.Run(lSetup.ObjectIDExportTEWages,true,false,Rec)
        else
          XMLPORT.Run(XMLPORT::"CRK Export extern Payrolldata",true,false,Rec);
        */
        //end;
}

