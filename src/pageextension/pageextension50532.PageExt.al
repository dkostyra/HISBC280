pageextension 50532 HISpageextension50532 extends "CockpitMessageOutgoing/TM"
{

    //Unsupported feature: Property Modification (Name) on ""CockpitMessageOutgoing/TM"(Page 5056761)".

    Caption = 'Access Group List';

    //Unsupported feature: Property Modification (ModifyAllowed) on ""CockpitMessageOutgoing/TM"(Page 5056761)".


    //Unsupported feature: Property Modification (SourceTable) on ""CockpitMessageOutgoing/TM"(Page 5056761)".


    //Unsupported feature: Property Modification (PageType) on ""CockpitMessageOutgoing/TM"(Page 5056761)".

    Editable = false;

    //Unsupported feature: Property Insertion (CardPageID) on ""CockpitMessageOutgoing/TM"(Page 5056761)".

    layout
    {
        modify(Control1900000001)
        {
            Visible = false;
        }
        modify(Control1)
        {
            Visible = false;
        }
        modify(SenderProcessingType)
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
        modify(SenderCreatedDate)
        {
            Visible = false;
        }
        modify(SenderCreatedTime)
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
        GuApplServices.TMUserAccessCheck('P5056739');

        GrSetupTM.Get('1');

        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
          GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
          if not GrUserLineTM.Find('-') then begin
            Error(TgError997);
          end;
        end else begin
          Error(TgError997);
        end;

        GrEmployee.Reset;
        GrEmployee.SetRange(GrEmployee."Employee User ID",GrUserLineTM."User No.");
        if not GrEmployee.Find('-') then begin
          Error(TgError998);
        end;

        Rec.FilterGroup(4);
        Rec.SetRange(Rec.SenderEmployeeNo,GrEmployee."No.");
        Rec.FilterGroup(0);

        VarSetupUser;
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

