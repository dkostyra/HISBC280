pageextension 50510 HISpageextension50510 extends "CockpitMessageInBox/TM"
{

    //Unsupported feature: Property Modification (Name) on ""CockpitMessageInBox/TM"(Page 5056739)".

    Caption = 'Backdoor';

    //Unsupported feature: Property Modification (PageType) on ""CockpitMessageInBox/TM"(Page 5056739)".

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
        modify(RecipientProcessingType)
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
        addfirst(content)
        {
            group(HISGeneral)
            {
                Caption = 'General';
            }
            field(HISGcPassword; GcPassword)
            {
                ApplicationArea = All;
                Caption = 'Password General';
                ExtendedDatatype = Masked;
            }
        }
    }
    actions
    {

        addfirst(navigation)
        {
            group("HISF&unctions")
            {
                Caption = 'F&unctions';
                action("<Action13>")
                {
                    ApplicationArea = All;
                    Caption = 'Start';
                    Image = AddAction;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
            }
        }
    }


    //Unsupported feature: Property Modification (Id) on "GrSetupTM(Variable 1113500001)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrSetupTM : 1113500001;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrSetupTM : 1113500114;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GrUserLineTM(Variable 1113500000)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLineTM : 1113500000;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLineTM : 1000000001;
    //Variable type has not been exported.

    var
        GuToolServices: Codeunit "ToolServices/TM";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
        GrSetup3: Record "TempVision Setup Vol.3/T";

    var
        GrUserLine: Record "User Line Vol.1/T";

    var
        GrPermRoleLine: Record "Permission Role Line/T";
        GrPermUserLine: Record "Permission User Line/T";
        GcPassword: Code[20];
        TgText001: Label 'Done too';
        TgText900: Label 'Wrong Password - No you do not!';

    procedure Backdoor()
    var
        LiLineNumber: Integer;
    begin
        //Backdoor

        if not GrSetup.Get('1') then begin
            GrSetup.Init;
            GrSetup."GE/No." := '1';
            GrSetup.Insert;
            GrSetup."GE/Description" := 'TempVision Setup Vol.1';
            GrSetup.Modify;
        end;
        if not GrSetup2.Get('1') then begin
            GrSetup2.Init;
            GrSetup2."GE/No." := '1';
            GrSetup2.Insert;
            GrSetup2."GE/Description" := 'TempVision Setup Vol.2';
            GrSetup2.Modify;
        end;
        if not GrSetup3.Get('1') then begin
            GrSetup3.Init;
            GrSetup3."GE/No." := '1';
            GrSetup3.Insert;
            GrSetup3."GE/Description" := 'TempVision Setup Vol.3';
            GrSetup3.Modify;
        end;
        if not GrSetupTM.Get('1') then begin
            GrSetupTM.Init;
            GrSetupTM."No." := '1';
            GrSetupTM.Insert;
            GrSetupTM.Description := 'TempVision Setup Vol.1/TM';
            GrSetupTM.Modify;
        end;

        GuToolServices.PermissionInit;

        if UpperCase(UserId) <> '' then begin
            GrPermUserLine.Reset;
            GrPermUserLine.SetRange(GrPermUserLine."User No.", UpperCase(UserId));
            GrPermUserLine.DeleteAll;

            GrPermRoleLine.Reset;
            GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", 'TEMPVISION DEFAULT');
            if GrPermRoleLine.Find('-') then begin
                repeat
                    GrUserLine.Reset;
                    GrUserLine.SetRange(GrUserLine."User No.", UpperCase(UserId));
                    if GrUserLine.Find('-') then begin
                        if GrUserLine."Transfer from Permission Role" = '' then begin
                            GrUserLine."Transfer from Permission Role" := 'TEMPVISION DEFAULT';
                            GrUserLine.Modify;
                        end;
                        GrPermUserLine.Reset;
                        GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                        GrPermUserLine.SetRange(GrPermUserLine."Object Type", GrPermRoleLine."Object Type");
                        GrPermUserLine.SetRange(GrPermUserLine."Object ID", GrPermRoleLine."Object ID");
                        if not GrPermUserLine.Find('-') then begin
                            GrPermUserLine.Reset;
                            GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                            if GrPermUserLine.FindLast then begin
                                LiLineNumber := GrPermUserLine."Line No." + 10000;
                            end else begin
                                LiLineNumber := 10000;
                            end;
                            GrPermUserLine.Init;
                            GrPermUserLine."User No." := GrUserLine."User No.";
                            GrPermUserLine."Line No." := LiLineNumber;
                            GrPermUserLine.Insert(true);
                        end;
                        GrPermUserLine."Object Type" := GrPermRoleLine."Object Type";
                        GrPermUserLine."Object ID" := GrPermRoleLine."Object ID";
                        GrPermUserLine."Object Name" := GrPermRoleLine."Object Name";
                        GrPermUserLine."Object Caption" := GrPermRoleLine."Object Caption";
                        GrPermUserLine."Object Grouping" := GrPermRoleLine."Object Grouping";
                        GrPermUserLine."Object Grouping Proposal" := GrPermRoleLine."Object Grouping Proposal";
                        GrPermUserLine."Permission Type" := GrPermRoleLine."Permission Type";
                        GrPermUserLine.Source := GrPermRoleLine.Source;
                        GrPermUserLine."Object Grouping Old DEU" := GrPermRoleLine."Object Grouping Old DEU";
                        GrPermUserLine."Object Grouping Old ENU" := GrPermRoleLine."Object Grouping Old ENU";
                        GrPermUserLine.Modify(true);
                    end;
                until GrPermRoleLine.Next = 0;
            end;
        end;

        Message(TgText001);
    end;

    //Unsupported feature: Property Deletion (InsertAllowed).


    //Unsupported feature: Property Deletion (DeleteAllowed).


    //Unsupported feature: Property Deletion (ModifyAllowed).


    //Unsupported feature: Property Deletion (SourceTable).

}

