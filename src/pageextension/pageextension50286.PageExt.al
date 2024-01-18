pageextension 50286 HISpageextension50286 extends "CRK Rate Card"
{
    layout
    {
        modify("Expenses Group")
        {
            ToolTip = 'If some different rates for different groups of people are paid in your company for the travel document types, the ability to create groups of expenses is for you. Expense groups make sense especially when there are clearly defined groups within the company with own rules when the travel expenses. In this case, you can also automatically read the modified packages.', Comment = 'If some different rates for different groups of people are paid in your company for the travel document types, the ability to create groups of expenses is for you. Expense groups make sense especially when there are clearly defined groups within the company with own rules when the travel expenses. In this case, you can also automatically read the modified packages.';
        }
        modify(Country)
        {
            ToolTip = 'Please enter the code of the travel destination', Comment = 'Please enter the code of the travel destination';
        }
        modify("Valid From")
        {
            ToolTip = 'Please enter the date from when these rates should be drawn.', Comment = 'Please enter the date from when these rates should be drawn.';
        }
        modify(Remark)
        {
            ToolTip = 'Please enter a brief information about the created data record which can be stored.', Comment = 'Please enter a brief information about the created data record which can be stored.';
        }
        modify("Proposed Pay Amount")
        {
            ToolTip = 'This sets is usually settled with what amount this kind of travel expenses. The amount can be changed at the expense, if the indicator variable is set. For time-dependent types of travel expenses is the percentage a tagged herein, calculated the lump sum travel expenses set.', Comment = 'This sets is usually settled with what amount this kind of travel expenses. The amount can be changed at the expense, if the indicator variable is set. For time-dependent types of travel expenses is the percentage a tagged herein, calculated the lump sum travel expenses set.';
        }
        modify("Taxfree Amount")
        {
            ToolTip = 'Relevant tax must be set depending on the field here, which set a maximum tax can be paid out. Every expenses, types of travel expenses are tax-free by the principle and the system travel expense types for package trips, package meals and flat-rate accommodation. Insert the allowed tax credit here. Time-dependent amounts, 100 should be set here', Comment = 'Relevant tax must be set depending on the field here, which set a maximum tax can be paid out. Every expenses, types of travel expenses are tax-free by the principle and the system travel expense types for package trips, package meals and flat-rate accommodation. Insert the allowed tax credit here. Time-dependent amounts, 100 should be set here';
        }
        modify("Customer Amount")
        {
            ToolTip = 'Relevant tax must be set depending on the field here, which set a maximum tax can be paid out. Every expenses, types of travel expenses are tax-free by the principle and the system travel expense types for package trips, package meals and flat-rate accommodation. Insert the allowed tax credit here. Time-dependent amounts, 100 should be set here', Comment = 'Relevant tax must be set depending on the field here, which set a maximum tax can be paid out. Every expenses, types of travel expenses are tax-free by the principle and the system travel expense types for package trips, package meals and flat-rate accommodation. Insert the allowed tax credit here. Time-dependent amounts, 100 should be set here';
        }
        modify("Maximum Day Rate")
        {
            ToolTip = 'Maximum daily rate', Comment = 'Maximum daily rate';
        }
        modify("Big City")
        {
            ToolTip = 'Major City', Comment = 'Major City';
        }
        modify("Last Date Modified")
        {
            ToolTip = 'Here is the last change date of travel expense rates. If you change data of travel records, the field ""corrected at"" will be automatically updated, so that always shows the current work date.', Comment = 'Here is the last change date of travel expense rates. If you change data of travel records, the field ""corrected at"" will be automatically updated, so that always shows the current work date.';
        }
        modify("Modified By")
        {
            ToolTip = 'Here appears the user identity of the employee who last modified the travel cost ratios. If you change data of travel records, the field will be ""corrected from"" automatically updated, so that always displays the current user identity.', Comment = 'Here appears the user identity of the employee who last modified the travel cost ratios. If you change data of travel records, the field will be ""corrected from"" automatically updated, so that always displays the current user identity.';
        }
    }
    actions
    {
        modify("Enter &Steps")
        {
            ToolTip = 'Enter Steps';
        }

        //Unsupported feature: Code Insertion on ""Enter &Steps"(Action 50)".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //begin
        /*
        Rec.ShowSteps();
        */
        //end;

        //Unsupported feature: Property Deletion (RunObject) on ""Enter &Steps"(Action 50)".


        //Unsupported feature: Property Deletion (RunPageView) on ""Enter &Steps"(Action 50)".


        //Unsupported feature: Property Deletion (RunPageLink) on ""Enter &Steps"(Action 50)".

    }
}

