pageextension 50325 HISpageextension50325 extends "CRK Part Account FactBox"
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
        addafter("Job Task Code")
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
        Vorschuss := PartAccountHooks.GetPaymentInAdvance(Rec);
        Reiseverlauf := PartAccountHooks.HasTravelSplitting(Rec);
        //TEDayTable.SETRANGE(TEDayTable."Account No","Account No.");
        #4..7
        //      Reiseverlauf := TRUE;
        //  UNTIL TEDayTable.NEXT = 0;
        EntertainmentDocExists := PartAccountHooks.EntertainmentDocExists(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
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

        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account",FieldNo("Shortcut Dimension 1 Code"),ShortcutDimension1CodeVisible,ShortcutDimension1CodeEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account",FieldNo("Shortcut Dimension 2 Code"),ShortcutDimension2CodeVisible,ShortcutDimension2CodeEditable);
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

