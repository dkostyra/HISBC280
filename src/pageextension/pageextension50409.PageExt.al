pageextension 50409 HISpageextension50409 extends "Soft-Terminal/T .NET"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Soft-Terminal/T .NET"(Page 5056365)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Soft-Terminal/T .NET"(Page 5056365)".

    layout
    {
        modify(SendMessage)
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
        {XXX
        MESSAGE('Exit Soft-Terminal TV');

        #4..6
        }

        GtSendMessage := 'SoftTerminalWPF' + '|' + UserId + '|' + '' + '|' + CompanyName;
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

        #1..9
        */
        //end;
}

