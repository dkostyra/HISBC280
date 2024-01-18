pageextension 50521 HISpageextension50521 extends "CockpitMessageAdminList/TM"
{

    //Unsupported feature: Property Modification (Name) on ""CockpitMessageAdminList/TM"(Page 5056750)".

    Caption = 'Tastenbezug List';

    //Unsupported feature: Property Modification (SourceTable) on ""CockpitMessageAdminList/TM"(Page 5056750)".

    Editable = false;

    //Unsupported feature: Property Insertion (InsertAllowed) on ""CockpitMessageAdminList/TM"(Page 5056750)".


    //Unsupported feature: Property Insertion (DeleteAllowed) on ""CockpitMessageAdminList/TM"(Page 5056750)".


    //Unsupported feature: Property Insertion (ModifyAllowed) on ""CockpitMessageAdminList/TM"(Page 5056750)".


    //Unsupported feature: Property Insertion (CardPageID) on ""CockpitMessageAdminList/TM"(Page 5056750)".

    layout
    {
        modify(Control1900000001)
        {
            Visible = false;
        }
        modify(General)
        {
            Visible = false;
        }
        modify(SenderEmployeeNo)
        {
            Visible = false;
        }
        modify(SenderEmployeeName)
        {
            Visible = false;
        }
        modify(RecipientEmployeeNo)
        {
            Visible = false;
        }
        modify(RecipientEmployeeName)
        {
            Visible = false;
        }
        modify(LineNo)
        {
            Visible = false;
        }
        modify(SenderProcessingType)
        {
            Visible = false;
        }
        modify(SenderMessage)
        {
            Visible = false;
        }
        modify(SenderPriority)
        {
            Visible = false;
        }
        modify(SenderToFinishToDate)
        {
            Visible = false;
        }
        modify(SenderToFinishToTime)
        {
            Visible = false;
        }
        modify(RecipientProcessingType)
        {
            Visible = false;
        }
        modify(RecipientRead)
        {
            Visible = false;
        }
        modify(RecipientInProcessing)
        {
            Visible = false;
        }
        modify(RecipientComment)
        {
            Visible = false;
        }
        modify(RecipientFinished)
        {
            Visible = false;
        }
        modify(RecipientDeleted)
        {
            Visible = false;
        }
        modify(RecipientDeletedShown)
        {
            Visible = false;
        }
        modify(RecipientAutoCreateMessage)
        {
            Visible = false;
        }
        modify(ProcessingEmployeeNo)
        {
            Visible = false;
        }
        modify(ProcessingEmployeeName)
        {
            Visible = false;
        }
        modify(SenderCreatedDate)
        {
            Visible = false;
        }
        modify(SenderCreatedTime)
        {
            Visible = false;
        }
        modify(RecipientReadDate)
        {
            Visible = false;
        }
        modify(RecipientReadTime)
        {
            Visible = false;
        }
        modify(RecipientInProcessingDate)
        {
            Visible = false;
        }
        modify(RecipientInProcessingTime)
        {
            Visible = false;
        }
        modify(RecipientCommentDate)
        {
            Visible = false;
        }
        modify(RecipientCommentTime)
        {
            Visible = false;
        }
        modify(RecipientFinishedDate)
        {
            Visible = false;
        }
        modify(RecipientFinishedTime)
        {
            Visible = false;
        }
        modify(RecipientDeletedDate)
        {
            Visible = false;
        }
        modify(RecipientDeletedTime)
        {
            Visible = false;
        }
        addfirst(content)
        {
            repeater(Control1000000001)
            {
                ShowCaption = false;
                field("HISNo."; "No.")
                {
                    ApplicationArea = All;
                    Caption = 'No.';
                }
                field(HISDescription; Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                }
                field("HISDescription 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description 2';
                }
            }
        }
    }

    var
        GuStdServices: Codeunit "StandardServices/T";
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
        GuApplServices.TMUserAccessCheck('P5056750');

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
        */
        //end;
}

