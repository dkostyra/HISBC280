pageextension 50343 HISpageextension50343 extends "Time Clockings Sub/T"
{
    layout
    {
        modify("Current Date")
        {
            ApplicationArea = All;
        }
        modify(Weekday)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "Weekday(Control 70)".

            ApplicationArea = All;
        }
        modify(KomOrig)
        {
            ApplicationArea = All;
        }
        modify(KomOrigBez)
        {
            ApplicationArea = All;
        }
        modify(KomIst)
        {
            ApplicationArea = All;
        }
        modify(KomIstBez)
        {
            ApplicationArea = All;
        }
        modify(KomSoll)
        {
            ApplicationArea = All;
        }
        modify(KomSollBez)
        {
            ApplicationArea = All;
        }
        modify(KomHerk)
        {
            ApplicationArea = All;
        }
        modify(KomTerm)
        {
            ApplicationArea = All;
        }
        modify(GehOrig)
        {
            ApplicationArea = All;
        }
        modify(GehOrigBez)
        {
            ApplicationArea = All;
        }
        modify(GehIst)
        {
            ApplicationArea = All;
        }
        modify(GehIstBez)
        {
            ApplicationArea = All;
        }
        modify(GehSoll)
        {
            ApplicationArea = All;
        }
        modify(GehSollBez)
        {
            ApplicationArea = All;
        }
        modify(GehHerk)
        {
            ApplicationArea = All;
        }
        modify(GehTerm)
        {
            ApplicationArea = All;
        }
        modify(DieOrig)
        {
            ApplicationArea = All;
        }
        modify(DieOrigBez)
        {
            ApplicationArea = All;
        }
        modify(DieIst)
        {
            ApplicationArea = All;
        }
        modify(DieIstBez)
        {
            ApplicationArea = All;
        }
        modify(DieHerk)
        {
            ApplicationArea = All;
        }
        modify(DieTerm)
        {
            ApplicationArea = All;
        }
        modify(KostOrig)
        {
            ApplicationArea = All;
        }
        modify(KostOrigBez)
        {
            ApplicationArea = All;
        }
        modify(KostIst)
        {
            ApplicationArea = All;
        }
        modify(KostIstBez)
        {
            ApplicationArea = All;
        }
        modify(KostHerk)
        {
            ApplicationArea = All;
        }
        modify(KostTerm)
        {
            ApplicationArea = All;
        }
        modify(KostEing)
        {
            ApplicationArea = All;
        }
        modify(PauOrig)
        {
            ApplicationArea = All;
        }
        modify(PauOrigBez)
        {
            ApplicationArea = All;
        }
        modify(PauIst)
        {
            ApplicationArea = All;
        }
        modify(PauIstBez)
        {
            ApplicationArea = All;
        }
        modify(PauHerk)
        {
            ApplicationArea = All;
        }
        modify(PauTerm)
        {
            ApplicationArea = All;
        }
        modify(ZugOrig)
        {
            ApplicationArea = All;
        }
        modify(ZugOrigBez)
        {
            ApplicationArea = All;
        }
        modify(ZugIst)
        {
            ApplicationArea = All;
        }
        modify(ZugIstBez)
        {
            ApplicationArea = All;
        }
        modify(ZugHerk)
        {
            ApplicationArea = All;
        }
        modify(ZugTerm)
        {
            ApplicationArea = All;
        }
        modify("Target Time")
        {
            ApplicationArea = All;
        }
        modify(Present)
        {
            ApplicationArea = All;
        }
        modify(Overtime)
        {
            ApplicationArea = All;
        }
        modify("Absent Time")
        {
            ApplicationArea = All;
        }
        modify("Value Car. Fwd.")
        {
            ApplicationArea = All;
        }
        modify(Balance)
        {
            ApplicationArea = All;
        }
        modify("Absent Day")
        {
            ApplicationArea = All;
        }
    }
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
        GrSetup2.Get('1');
        ComOrigVisible := true;
        #4..111
          AccSourVisible := false;
          AccTermVisible := false;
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

        #1..114
        */
        //end;
}

