pageextension 50302 HISpageextension50302 extends "CRK Staff Car Assignment"
{
    Caption = 'TE-Staff Car Assignment';

    //Unsupported feature: Property Modification (ApplicationArea) on ""CRK Staff Car Assignment"(Page 5050286)".

    layout
    {
        modify("Charge Tachometer")
        {
            ToolTip = 'This field will determine if the milage of the tachometer will be calculated', Comment = 'This field will determine if the milage of the tachometer will be calculated';
        }
        addafter(Description)
        {
            field(HISBlocked; Blocked)
            {
                ApplicationArea = ALL;
            }
        }
        addafter(Category)
        {
            field(HISMileage; Mileage)
            {
                ApplicationArea = ALL;
                Caption = 'Mileage';
                DecimalPlaces = 0 : 2;
                Editable = false;
            }
        }
    }

    var
        Mileage: Decimal;


        //Unsupported feature: Code Insertion on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //var
        //lPartAccountDummy: Record "CRK Part Account";
        //begin
        /*
        Mileage := Rec.GetLastMileageStaffCar(lPartAccountDummy);
        */
        //end;


        //Unsupported feature: Code Insertion on "OnNewRecord".

        //trigger OnNewRecord(BelowxRec: Boolean)
        //begin
        /*
        Mileage := 0;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnOpenPage".

        //trigger OnOpenPage()
        //begin
        /*
        Rec.SetRange(Blocked,false);
        */
        //end;
}

