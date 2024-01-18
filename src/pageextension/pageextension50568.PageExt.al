pageextension 50568 HISpageextension50568 extends "Terminal Rec.Type Map.List/T"
{
    layout
    {
        modify("Terminal No.")
        {
            ApplicationArea = All;
        }
        modify("Record Type")
        {
            ApplicationArea = All;
        }
        modify("Terminal Entry")
        {
            ApplicationArea = All;
        }
        modify("Terminal Entry Length")
        {
            ApplicationArea = All;
        }
        modify("Org-Form")
        {
            ApplicationArea = All;
        }
        modify("Org-Value from")
        {
            ApplicationArea = All;
        }
        modify("Org-Value to")
        {
            ApplicationArea = All;
        }
        modify("Org-Group No.")
        {
            ApplicationArea = All;
        }
        modify("Org-Form NOT")
        {
            ApplicationArea = All;
        }
        modify("Record Type Result")
        {
            ApplicationArea = All;
        }
        modify("Terminal Entry Result")
        {
            ApplicationArea = All;
        }
        modify("Clockings sequential")
        {
            ApplicationArea = All;
        }
        modify("Clockings sequential/Break")
        {
            ApplicationArea = All;
        }
        modify("Clockings sequential/Access")
        {
            ApplicationArea = All;
        }
        modify("If Last Clocking")
        {
            ApplicationArea = All;
        }
        modify("Then Additional Record Type")
        {
            ApplicationArea = All;
        }
        modify("Then Additional Terminal Entry")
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
        SetRange("Terminal No.",GcTerminalNo);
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

        SetRange("Terminal No.",GcTerminalNo);
        */
        //end;
}

