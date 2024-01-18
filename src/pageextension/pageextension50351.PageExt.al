pageextension 50351 HISpageextension50351 extends "Employee FactBox/T"
{
    layout
    {
        modify(GtCurrentPeriod)
        {
            ApplicationArea = All;
        }
        modify("Values Car. Fwd.")
        {
            ApplicationArea = All;
        }
        modify("Balances Period")
        {
            ApplicationArea = All;
        }
        modify("Balances Total")
        {
            ApplicationArea = All;
        }
        modify(GnVacEntitle)
        {
            ApplicationArea = All;
        }
        modify("Rem. Vac. Days taken")
        {
            ApplicationArea = All;
        }
        modify("Rem. Vac. Days planned")
        {
            ApplicationArea = All;
        }
        modify("Presence Times")
        {
            ApplicationArea = All;
        }
        modify("Approved Overtime")
        {
            ApplicationArea = All;
        }
        modify("unapproved Overtime")
        {
            ApplicationArea = All;
        }
        modify("Not approved Absences")
        {
            ApplicationArea = All;
        }
        modify("Medical Appointments")
        {
            ApplicationArea = All;
        }
        modify(Errands)
        {
            ApplicationArea = All;
        }
        modify("Break Exceedings")
        {
            ApplicationArea = All;
        }
        modify("Core Time Violation")
        {
            ApplicationArea = All;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup.Get('1');

        GtCurrentPeriod := Format(GrSetup."GE/Begin of Current Period") + ' - ' + Format(GrSetup."GE/End of Current Period");
        #4..30
            "Std.Vac.Days Car.Fwd.Prev.Y." + "Handic. Vac.1 Days Car. Fwd." +
            "Vacation Expired Days" + "Vacation Add. Limited Days";
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;

        #1..33
        */
        //end;
}

