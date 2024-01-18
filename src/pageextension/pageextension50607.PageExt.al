pageextension 50607 HISpageextension50607 extends "CockpitReminderLicence/TM"
{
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
        modify(DimensionFromDate1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceConfirmed)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceDateConfirmed)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceTimeConfirmed)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceTermConfirmed)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceTolerance)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceExceeding)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceChipNo)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceType)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceClass)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceNo)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceNationIssue)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceOfficeIssue)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceDateIssue)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceDateBegin)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceDateEnd)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceCheckIntMonth)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfoDaysBef)
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1000000066)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "TgError999(Variable 1000000058)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgError999 : 1000000058;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgError999 : 1000000070;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "TgError999(Variable 1000000058)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgError999 : DEU="Falsches System-Passwort - raus hier ";ENU=Passwort invalid - get out;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgError999 : DEU=Bearbeitung des Datensatzes für diesen Benutzer nicht gestattet!;ENU=Modifying not allowed for this user;
    //Variable type has not been exported.

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;


        //Unsupported feature: Code Modification on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        */
        //end;
        //>>>> MODIFIED CODE:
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
        GuApplServices.TMUserAccessCheck('P5056836');

        GrSetupTM.Get('1');

        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
          GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
          if GrUserLineTM.Find('-') then begin
            if GrUserLineTM.EmplSpecialSkillProject = GrUserLineTM.EmplSpecialSkillProject::blocked then begin
              LbExit := true;
            end;
        #13..21
        RecSetFilter;
        Rec.SetRange(Rec.SpecSkillLicenceConfirmed,false);
        Rec.SetRange(Rec.SpecSkillLicenceDeviating,true);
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
        #2..9
            if GrUserLineTM.PageLicenceCheck = GrUserLineTM.PageLicenceCheck::blocked then begin
              LbExit := true;
            end;
        #10..24
        */
        //end;
}

