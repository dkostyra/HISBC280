pageextension 50598 HISpageextension50598 extends "Access Group List/T"
{

    //Unsupported feature: Property Modification (Name) on ""Access Group List/T"(Page 5056827)".

    Caption = 'Access Group Line List';

    //Unsupported feature: Property Modification (SourceTable) on ""Access Group List/T"(Page 5056827)".

    layout
    {
        modify("Access Group No.")
        {
            ApplicationArea = All;
        }
        modify("Terminal No.")
        {
            ApplicationArea = All;
        }
        modify("Terminal Description")
        {
            ApplicationArea = All;
        }
        modify("Time Profile No.")
        {
            ApplicationArea = All;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";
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
        SetRange("Access Group No.",GcAccessGroupNo);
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

        SetRange("Access Group No.",GcAccessGroupNo);
        */
        //end;
}

