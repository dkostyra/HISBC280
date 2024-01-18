page 5056873 "HISWF-Structure/8 JS"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'WF-Structure';
    DelayedInsert = true;
    PageType = ListPart;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            usercontrol(AddIn; "Tempras.WF.JS.Structure")
            {
                ApplicationArea = All;

                trigger ControlAddInReady()
                begin
                    InitAddIn;
                end;

                trigger ControlAddInResize()
                begin
                end;

                trigger ButtonClick(index: Integer; data: Text)
                begin
                    RunPage(index, data);
                end;
            }
        }
    }

    actions
    {
    }

    trigger OnDeleteRecord(): Boolean
    begin
        IF GoPermissionType = GoPermissionType::read THEN BEGIN
            ERROR(TgError999);
        END;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        IF GoPermissionType = GoPermissionType::read THEN BEGIN
            ERROR(TgError999);
        END;
    end;

    trigger OnOpenPage()
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.OBJECTID(FALSE), GoPermissionType);
        IF GoPermissionType = GoPermissionType::read THEN BEGIN
            CurrPage.EDITABLE(FALSE);
            GbPermissionEnabled := FALSE;
        END ELSE BEGIN
            GbPermissionEnabled := TRUE;
        END;
    end;

    var
        lLanguageHelper: DotNet LanguageHelper;
        GuStdServices: Codeunit "StandardServices/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgField001: Label 'Approval';
        TgField002: Label 'Workflow-Application';
        TgField003: Label 'Employee';
        TgField004: Label 'Workflows';
        TgField005: Label 'Dimensions';
        TgField006: Label 'Approval-Levels';
        TgField007: Label 'Employee Groups';
        TgField008: Label 'Type';
        TgField009: Label 'Vacation Applications';
        TgField010: Label 'Time Corrections';
        TgField011: Label 'Modifying File Data';
        TgField012: Label 'Confirmation Feedbacks';
        TgField013: Label 'Confirmation Trainings';
        TgField014: Label 'Setup';
        TgField015: Label 'User Communication';
        TgField016: Label 'User Permission';
        TgField017: Label 'Feedback Management';
        TgField018: Label 'Timeout Management';
        TgError999: Label 'Modifying not allowed for this user';

    [Scope('Internal')]
    procedure InitAddIn()
    begin
        //InitAddIn

        CurrPage.AddIn.Init();

        lLanguageHelper := lLanguageHelper.LanguageHelper();
        lLanguageHelper.Add('lblApprove', TgField001);
        lLanguageHelper.Add('lblWFApplication', TgField002);
        lLanguageHelper.Add('lblEmployee', TgField003);
        lLanguageHelper.Add('lblWorkflows', TgField004);
        lLanguageHelper.Add('lblDimensions', TgField005);
        lLanguageHelper.Add('lblApprovalLevel', TgField006);
        lLanguageHelper.Add('lblEmplGroup', TgField007);
        lLanguageHelper.Add('lblType', TgField008);
        lLanguageHelper.Add('lblVacAppl', TgField009);
        lLanguageHelper.Add('lblTCAppl', TgField010);
        lLanguageHelper.Add('lblFileDataAppl', TgField011);
        lLanguageHelper.Add('lblConfFeedback', TgField012);
        lLanguageHelper.Add('lblConfTraining', TgField013);
        lLanguageHelper.Add('lblSetup', TgField014);
        lLanguageHelper.Add('lblWFUserComm', TgField015);
        lLanguageHelper.Add('lblWFUserPerm', TgField016);
        lLanguageHelper.Add('lblFeedbackMan', TgField017);
        lLanguageHelper.Add('lblTimeOutMan', TgField018);
        CurrPage.AddIn.SetLanguage(lLanguageHelper.Get());

        CurrPage.AddIn.Create();
    end;

    [Scope('Internal')]
    procedure RunPage(index: Integer; data: Text)
    var
        LiPageID: Integer;
    begin
        //RunPage

        IF EVALUATE(LiPageID, data) THEN BEGIN
            PAGE.RUN(LiPageID);
        END;
    end;
}

