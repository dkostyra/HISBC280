pageextension 50520 HISpageextension50520 extends "CockpitMessageInBoxList/TM"
{

    //Unsupported feature: Property Modification (Name) on ""CockpitMessageInBoxList/TM"(Page 5056749)".

    Caption = 'Access Group Card';

    //Unsupported feature: Property Modification (SourceTable) on ""CockpitMessageInBoxList/TM"(Page 5056749)".


    //Unsupported feature: Property Modification (PageType) on ""CockpitMessageInBoxList/TM"(Page 5056749)".

    layout
    {
        modify(SenderEmployeeNo)
        {

            //Unsupported feature: Property Modification (Name) on "SenderEmployeeNo(Control 1113500000)".

            Caption = 'Record UserNo Modify';

            //Unsupported feature: Property Modification (SourceExpr) on "SenderEmployeeNo(Control 1113500000)".


            //Unsupported feature: Property Modification (ImplicitType) on "SenderEmployeeNo(Control 1113500000)".

            ApplicationArea = All;
        }
        modify(RecipientAutoCreateMessage)
        {

            //Unsupported feature: Property Modification (Name) on "RecipientAutoCreateMessage(Control 1113500002)".

            Caption = 'Record Date Modify';

            //Unsupported feature: Property Modification (SourceExpr) on "RecipientAutoCreateMessage(Control 1113500002)".


            //Unsupported feature: Property Modification (ImplicitType) on "RecipientAutoCreateMessage(Control 1113500002)".

            ApplicationArea = All;
        }
        modify(ProcessingEmployeeName)
        {

            //Unsupported feature: Property Modification (Name) on "ProcessingEmployeeName(Control 1113500001)".

            Caption = 'Record Time Modify';

            //Unsupported feature: Property Modification (SourceExpr) on "ProcessingEmployeeName(Control 1113500001)".


            //Unsupported feature: Property Modification (ImplicitType) on "ProcessingEmployeeName(Control 1113500001)".

            ApplicationArea = All;
        }
        modify(Control1)
        {
            Visible = false;
        }
        modify(RecipientProcessingType)
        {
            Visible = false;
        }
        modify(SenderEmployeeNo)
        {
            Visible = false;
        }
        modify(SenderEmployeeNo)
        {
            Visible = false;
        }

        //Unsupported feature: Property Deletion (Editable) on "SenderEmployeeNo(Control 1113500000)".

        modify(SenderEmployeeName)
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
        modify(ProcessingEmployeeNo)
        {
            Visible = false;
        }
        addfirst(Content)
        {
            group(HISGeneral)
            {
                Caption = 'General';
                field("HISNo."; "No.")
                {
                    ApplicationArea = All;
                    Caption = 'No.';
                }
                field(HISDescription; Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';

                    trigger OnValidate()
                    begin
                        if "Description 2" = '' then begin
                            if (StrLen(Description) > 0) and (StrLen(Description) <= 10) then begin
                                "Description 2" := PadStr(Description, StrLen(Description));
                            end else begin
                                "Description 2" := PadStr(Description, 10);
                            end;
                        end;
                    end;
                }
                field("HISDescription 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description 2';
                }
            }
            group(HISParameter)
            {
                Caption = 'Parameter';
            }
        }
        moveafter(Control1900000001; RecipientAutoCreateMessage)
    }
    actions
    {

        addfirst(processing)
        {
            group("<Action1113500001>")
            {
                Caption = 'F&unctions';
                action("<Action21>")
                {
                    ApplicationArea = All;
                    Caption = '&Copy to';
                    Enabled = GbPermissionEnabled;
                    Image = CreateInteraction;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+K';
                }
            }
        }
    }


    //Unsupported feature: Property Modification (Id) on "TgText001(Variable 1113500010)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText001 : 1113500010;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText001 : 1113500015;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "TgText001(Variable 1113500010)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText001 : DEU=Bitte die Page verlassen und neu aufrufen, damit die Änderung des Gelöscht-Filters wirksam wird;ENU=Please restart this page, to activate the Deleted-Filter;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText001 : DEU=Kopieren nicht erfolgreich - Ziel-Nummer bereits vorhanden;ENU=Copying not successful - number already exists.;
    //Variable type has not been exported.

    var
        GfCopyTo: Page "Copy to/T";
        GuStdServices: Codeunit "StandardServices/T";
        GrAccGroup1: Record "Access Group/T";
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
        GuApplServices.TMUserAccessCheck('P5056749');

        GrSetupTM.Get('1');

        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
          GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
          if not GrUserLineTM.Find('-') then begin
            Error(TgError997);
          end;
        end;

        GrEmployee.Reset;
        GrEmployee.SetRange(GrEmployee."Employee User ID",GrUserLineTM."User No.");
        if not GrEmployee.Find('-') then begin
          Error(TgError998);
        end;

        LbRecipientDeletedShown := false;
        GrCockMessage.Reset;
        GrCockMessage.SetRange(GrCockMessage.RecipientEmployeeNo,GrEmployee."No.");
        GrCockMessage.SetRange(GrCockMessage.RecipientDeletedShown,true);
        if GrCockMessage.Find('-') then begin
          LbRecipientDeletedShown := true;
        end;

        Rec.FilterGroup(4);
        Rec.SetRange(Rec.RecipientEmployeeNo,GrEmployee."No.");
        if not LbRecipientDeletedShown then begin
          Rec.SetRange(Rec.RecipientDeleted,false);
        end;
        Rec.FilterGroup(0);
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

        //Unsupported feature: Property Deletion (InsertAllowed).


        //Unsupported feature: Property Deletion (DeleteAllowed).

}

