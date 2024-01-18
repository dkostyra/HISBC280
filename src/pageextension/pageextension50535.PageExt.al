pageextension 50535 HISpageextension50535 extends "MailEntryList/TM"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""MailEntryList/TM"(Page 5056764)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""MailEntryList/TM"(Page 5056764)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""MailEntryList/TM"(Page 5056764)".

    layout
    {
        modify("Mail No.")
        {
            ApplicationArea = All;
        }
        modify(Type)
        {
            ApplicationArea = All;
        }
        modify("Sender Employee No.")
        {
            ApplicationArea = All;
        }
        modify("Sender Name")
        {
            ApplicationArea = All;
        }
        modify("Sender Mail")
        {
            ApplicationArea = All;
        }
        modify("Recipient Employee No.")
        {
            ApplicationArea = All;
        }
        modify("Recipient Name")
        {
            ApplicationArea = All;
        }
        modify("Recipient Mail")
        {
            ApplicationArea = All;
        }
        modify(Subject)
        {
            ApplicationArea = All;
        }
        modify(Reference)
        {
            ApplicationArea = All;
        }
        modify(Processed)
        {
            ApplicationArea = All;
        }
        modify(Status)
        {
            ApplicationArea = All;
        }
        modify("Last Error")
        {
            ApplicationArea = All;
        }
        modify("Delivery Date")
        {
            ApplicationArea = All;
        }
        modify("Delivery Time")
        {
            ApplicationArea = All;
        }
        modify("Delivery User No")
        {
            ApplicationArea = All;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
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
        GuApplServices.TMUserAccessCheck('P5056752');

        GrSetupTM.Get('1');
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

        GrSetupTM.Get('1');
        */
        //end;
}

