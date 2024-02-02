#pragma implicitwith disable
pageextension 50282 HISpageextension50282 extends "CRK Employee Card"
{
    layout
    {
        // modify("TEEmployee.""Client Type""")
        // {

        //     //Unsupported feature: Property Modification (Name) on ""TEEmployee.""Client Type"""(Control 1113400025)".


        //     //Unsupported feature: Property Modification (SourceExpr) on ""TEEmployee.""Client Type"""(Control 1113400025)".

        //     Visible = false;

        //     //Unsupported feature: Property Insertion (ImplicitType) on ""TEEmployee.""Client Type"""(Control 1113400025)".

        // }
        // modify("Starting Day")
        // {
        //     Visible = false;
        // }
        // modify(Period)
        // {
        //     ToolTip = 'Date formula for calculating the start date of the accounting period. The calculation is based on the set up working date.';
        //     CaptionClass = PeriodStartCaption;
        //     Editable = PeriodEditable;
        // }

        // //Unsupported feature: Property Deletion (Importance) on ""Starting Day"(Control 61)".


        // //Unsupported feature: Code Insertion on "Period(Control 34)".

        // //trigger OnValidate()
        // //Parameters and return type have not been exported.
        // //begin
        // /*
        // CurrPage.Update();
        // */
        // //end;
        // modify("Phase Code")
        // {
        //     Visible = false;
        // }
        // modify("Task Code")
        // {
        //     Visible = false;
        // }
        // modify("Job Task")
        // {
        //     Visible = false;
        // }
        addafter("Employee No. (Pay)")
        {
            field("HISno transfer to payroll"; Rec."no transfer to payroll")
            {
                ApplicationArea = ALL;
                ToolTip = 'For this employee, no data will be transferred to the payroll interface set in the travel-expenses-setup.';
            }
        }
        addafter("Job No.")
        {
            field("HISJob Task"; Rec."Job Task")
            {
                ApplicationArea = ALL;
            }
        }
        addafter("Starting Day")
        {
            field(HISNoPeriodDefault; Rec.NoPeriodDefault)
            {
                ApplicationArea = ALL;
                Importance = Promoted;
                ToolTip = 'If no period defaults from the setup are to be used for this employee, please check this box. This means, for example, that empty periods can be set up for an employee without a period limit.';

                trigger OnValidate()
                begin
                    PeriodEditable := not Rec.NoPeriodDefault;
                end;
            }
        }
        addafter(Period)
        {
            field(HISPeriodendFormula; Rec.PeriodendFormula)
            {
                ApplicationArea = ALL;
                CaptionClass = PeriodEndCaption;
                Editable = PeriodEditable;
                Importance = Promoted;
                ToolTip = 'Date formula for calculating the end of the period from the start of the period.';

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
        }
    }
    actions
    {


        //Unsupported feature: Code Modification on ""Assi&gnment Staffcar"(Action 1113400013).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TEVouchtype1.SetFilter(TEVouchtype1.Category,'%1',TEVouchtype1.Category::"Staff Car");
        if PAGE.RunModal(5050286,TEVouchtype1) = ACTION::LookupOK then begin
          TEVouchType.Get(TEVouchtype1."No.");
          "Staff Car" := TEVouchtype1."No.";
          Modify;
          CurrPage.Update;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        TEVouchtype1.SetRange(Category,TEVouchtype1.Category::"Staff Car");
        TEVouchtype1.SetRange("Staff Car in Use",false);
        #2..7
        */
        //end;


        //Unsupported feature: Code Modification on ""D&elete company car"(Action 1113400022).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Validate ("Staff Car",'');
        Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Validate("Staff Car",'');
        Modify;
        Clear(TEVouchType);
        CurrPage.Update;
        */
        //end;
        // modify("&Update Masterdata")
        // {
        //     Visible = false;
        // }
        // modify("&Time calc. employee")
        // {
        //     Visible = false;
        // }
    }


    //Unsupported feature: Property Modification (Id) on "TEVouchType(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //TEVouchType : 1001;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TEVouchType : 1113400012;
    //Variable type has not been exported.

    var
        PeriodEditable: Boolean;
        PeriodStartCaption: Text;
        PeriodEndCaption: Text;


    //Unsupported feature: Code Insertion on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //begin
    /*
    PeriodStartCaption := Rec.GetPeriodStartCaption();
    PeriodEndCaption := Rec.GetPeriodEndCaption();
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
    #4..82
    end;
    Neukalkulation := true;
    //CER7.12.142.02 - HKN - END
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..85

    PeriodEditable := not NoPeriodDefault;
    */
    //end;
}

#pragma implicitwith restore

