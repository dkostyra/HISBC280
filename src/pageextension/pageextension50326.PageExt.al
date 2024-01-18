pageextension 50326 HISpageextension50326 extends "CRK Posted Part Acc.  FactBox"
{
    layout
    {

        //Unsupported feature: Code Insertion on "HasSplitting(Control 1113400010)".

        //trigger OnDrillDown()
        //begin
        /*
        Rec.ShowJobSplitting();
        */
        //end;
        addafter("Job Task")
        {
            field("HISVoucherTypeStaffCar.Description"; VoucherTypeStaffCar.Description)
            {
                ApplicationArea = All;
                Caption = 'Staff Car';
                Visible = NOT StaffCarUnvisible;
            }
            field("HISDrive Type"; "Drive Type")
            {
                ApplicationArea = All;
                Visible = NOT StaffCarUnvisible;
            }
            field("HISTachometer Departure"; "Tachometer Departure")
            {
                ApplicationArea = All;
                Visible = NOT StaffCarUnvisible;
            }
            field("HISTachometer Arrival"; "Tachometer Arrival")
            {
                ApplicationArea = All;
                Visible = NOT StaffCarUnvisible;
            }
        }
    }

    var
        VoucherTypeStaffCar: Record "CRK Voucher Type";

    var
        StaffCarUnvisible: Boolean;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Vorschuss := PostedAccountHooks.GetPaymentInAdvance(Rec);
        Reiseverlauf := PostedAccountHooks.HasTravelSplitting(Rec);
        EntertainmentDocExists := PostedAccountHooks.EntertainmentDocExists(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        if not VoucherTypeStaffCar.Get(Rec."Staff Car") then
          VoucherTypeStaffCar.Description := Rec."Staff Car";
        */
        //end;


        //Unsupported feature: Code Modification on "SetFieldVisibilities(PROCEDURE 1113400010)".

        //procedure SetFieldVisibilities();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        lSetup.Get;
        TravelCourseUnvisible := lSetup."Travel Course Unvisible";
        SplittingUnvisible := lSetup."Splitting Unvisible";
        CommentsUnvisible := lSetup."Comments Unvisible";
        DocumentUnvisible := lSetup."Scan Document Unvisible";

        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Posted Part Account",FieldNo("Shortcut Dimension 1 Code"),ShortcutDimension1CodeVisible,ShortcutDimension1CodeEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Posted Part Account",FieldNo("Shortcut Dimension 2 Code"),ShortcutDimension2CodeVisible,ShortcutDimension2CodeEditable);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        StaffCarUnvisible := lSetup."Staff Car Unvisible";
        #6..8
        */
        //end;
}

