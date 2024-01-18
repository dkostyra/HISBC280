pageextension 50415 HISpageextension50415 extends "Time Entry List/T"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""Time Entry List/T"(Page 5056371)".

    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify("Current Date")
        {
            ApplicationArea = All;
        }
        modify("Department No.")
        {
            ApplicationArea = All;
        }
        modify("Time Account No.")
        {
            ApplicationArea = All;
        }
        modify("Time Account Descr.")
        {
            ApplicationArea = All;
        }
        modify("Time Account Value")
        {
            ApplicationArea = All;
        }
        modify("TA Class (Vacation Reduction)")
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "TgText052(Variable 1113500068)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText052 : DEU=Tarifurlaub verplant;ENU=Agreed Vacation Planned;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText052 : DEU=Urlaub verplant;ENU=Agreed Vacation Planned;
    //Variable type has not been exported.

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
        if GrTAGroup.Get('1') then begin
          GrTAGrLine.Reset;
          GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTAGroup."No.");
        #4..271
          SetFilter("Current Date",GtDatefilter);
          FilterGroup(0);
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

        #1..274
        */
        //end;
}

