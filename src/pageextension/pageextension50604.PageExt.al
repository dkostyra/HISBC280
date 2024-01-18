pageextension 50604 HISpageextension50604 extends "EmployeeControlLicenceList/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""EmployeeControlLicenceList/TM"(Page 5056833)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""EmployeeControlLicenceList/TM"(Page 5056833)".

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
        modify(AttachmentExisting)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceAttachExist)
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
        modify(SpecSkillLicenceType1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceClass1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceType2)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceClass2)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceType3)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceClass3)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceType4)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceClass4)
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
        modify(SpecSkillLicenceReminderInfo1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfo1Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceReminderInfo2)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfo2Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceReminderInfo3)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfo3Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceReminderInfo4)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfo4Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfoDaysBef)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceDeviating)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceEscEMail1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceEscEMail1Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceEscEMail2)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceEscEMail2Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceEscNumDays)
        {
            ApplicationArea = All;
        }
        modify(PropertyNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription1)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeAccess1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueAccess1)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeAccess2)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueAccess2)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeAccess3)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueAccess3)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeAccess4)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueAccess4)
        {
            ApplicationArea = All;
        }
        modify("Department No.")
        {
            ApplicationArea = All;
        }
        modify("Division No.")
        {
            ApplicationArea = All;
        }
        modify("Activity No.")
        {
            ApplicationArea = All;
        }
        modify("Company No.")
        {
            ApplicationArea = All;
        }
        modify("Pay Group No.")
        {
            ApplicationArea = All;
        }
        modify("Group No. 1")
        {
            ApplicationArea = All;
        }
        modify("Group No. 2")
        {
            ApplicationArea = All;
        }
        modify("Group No. 3")
        {
            ApplicationArea = All;
        }
        modify("Time Object No.")
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify(DateOfEntry)
        {
            ApplicationArea = All;
        }
        modify("<GtDropZone>")
        {

            //Unsupported feature: Property Modification (Name) on ""<GtDropZone>"(Control 1113500019)".


            //Unsupported feature: Property Modification (ControlAddIn) on ""<GtDropZone>"(Control 1113500019)".

            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "AttachmentExisting(Control 1000000005).OnAssistEdit".

        //trigger OnAssistEdit()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec.AttachmentExisting = 0 then begin
          exit;
        end;
        if (Rec."Employee No." = '') or (Rec."Line No." = 0) or (Rec.PropertyType = 0) then begin
          exit;
        end;

        GoRelatedInformation1 := GoRelatedInformation1::Attachment;
        GoRelatedInformation2 := GoRelatedInformation;
        Clear(GfPropertyList);
        GfPropertyList.Def(Rec."Employee No.",Rec."Line No.",GoRelatedInformation1,GoRelatedInformation2,'','',false);
        GfPropertyList.Def3(true);
        GfPropertyList.LookupMode(true);
        GfPropertyList.RunModal;

        if Rec."Employee No." <> '' then begin
          GuApplServices.EmplCalcAttachmentExisting(Rec."Employee No.");
        end;

        LbFlag := false;
        GrEmplControlAdditive1.Reset;
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1."Employee No.",Rec."Employee No.");
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1.PropertyType,GrEmplControlAdditive1.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive1.Find('-') then begin
          repeat
            if GrEmplControlAdditive1.AttachmentExisting > 0 then begin
              LbFlag := true;
            end;
          until (GrEmplControlAdditive1.Next = 0) or LbFlag;
        end;
        GrEmplControlAdditive1.Reset;
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1."Employee No.",Rec."Employee No.");
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1.PropertyType,GrEmplControlAdditive1.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive1.Find('-') then begin
          repeat
            if LbFlag then begin
              GrEmplControlAdditive1.SpecSkillLicenceAttachExist := true;
            end else begin
              GrEmplControlAdditive1.SpecSkillLicenceAttachExist := false;
            end;
            GrEmplControlAdditive1.Modify;
          until GrEmplControlAdditive1.Next = 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
        GfPropertyList.Def(Rec."Employee No.",0,GoRelatedInformation1,GoRelatedInformation2,'','',false);
        #12..15
        GrEmplControlAdditive.Reset;
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.ProcessingType,GrEmplControlAdditive.ProcessingType::"Employee Property");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType,GrEmplControlAdditive.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive.Find('-') then begin
          repeat
            GrEmplControlAdditive.AttachmentExisting := 0;
            GrEmplControlAdditive.Modify;
            if (GrEmplControlAdditive.PropertyType <> GrEmplControlAdditive.PropertyType::Attachment) and
               (GrEmplControlAdditive.PropertyType <> GrEmplControlAdditive.PropertyType::Template) then begin
              if (GrEmplControlAdditive.PropertyNo <> '') and (GrEmplControlAdditive.PropertyLineNo > 0 ) then begin
                GrEmplControl.Reset;
                GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
                GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Property");
                GrEmplControl.SetRange(GrEmplControl.PropertyType,GrEmplControl.PropertyType::Attachment);
                GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyNo,GrEmplControlAdditive.PropertyNo);
                GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyLineNo,GrEmplControlAdditive.PropertyLineNo);
                GrEmplControlAdditive.AttachmentExisting := GrEmplControl.Count;
                GrEmplControlAdditive.Modify;
              end;
            end;
          until GrEmplControlAdditive.Next = 0;
        #18..20
        GrEmplControlAdditive.Reset;
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType,GrEmplControlAdditive.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive.Find('-') then begin
          repeat
            if GrEmplControlAdditive.AttachmentExisting > 0 then begin
              LbFlag := true;
            end;
          until (GrEmplControlAdditive.Next = 0) or LbFlag;
        end;
        GrEmplControlAdditive.Reset;
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType,GrEmplControlAdditive.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive.Find('-') then begin
          repeat
            if LbFlag then begin
              GrEmplControlAdditive.SpecSkillLicenceAttachExist := true;
            end else begin
              GrEmplControlAdditive.SpecSkillLicenceAttachExist := false;
            end;
            GrEmplControlAdditive.Modify;
          until GrEmplControlAdditive.Next = 0;
        end;
        */
        //end;
        modify(SpecSkillLicenceTimeConfirmed)
        {
            Visible = false;
        }
        modify(SpecSkillLicenceTermConfirmed)
        {
            Visible = false;
        }


        //Unsupported feature: Code Modification on ""<GtDropZone>"(Control 1113500019).OnControlAddIn".

        //trigger OnControlAddIn()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        FileDropped(Index, Data);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        */
        //end;

        //Unsupported feature: Property Deletion (CaptionML) on ""<GtDropZone>"(Control 1113500019)".

        addafter(SpecSkillLicenceDateConfirmed)
        {
            field(HISSpecSkillLicenceTimeConfirmed; SpecSkillLicenceTimeConfirmed)
            {
                ApplicationArea = All;
                Caption = 'Spec Skill Licence Time Confirmed';
            }
            field(HISSpecSkillLicenceTermConfirmed; SpecSkillLicenceTermConfirmed)
            {
                ApplicationArea = All;
                Caption = 'Spec Skill Licence Term Confirmed';
            }
        }
    }
    actions
    {
        modify("<Action1113500163>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500164>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500166>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500167>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500172>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action38>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500168>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500190>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500169>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500170>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500171>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action46>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action47>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""<Action1113500164>"(Action 1000000006).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not Confirm(TgText057,false) then begin
          exit;
        end;
        #4..75
                GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyNo,GrSetupTM.SpecSkillLicencePropertyNo);
                GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyLineNo,GrSetupTM.SpecSkillLicencePropertyLineNo);
                GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceConfirmed,true);
                if GrEmplControlAdditive.Find('+') then begin
                  LdDate := GuStdServices.TvGoMonth(
                    GrEmplControlAdditive.DimensionFromDate,GrSetupTM.SpecSkillLicenceCheckIntMonth,false,false);
                  LbFlag := true;
        #83..94
                  LiLineNumber := 1;
                  GrEmplControlAdditive.Reset;
                  GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",GrEmployee."No.");
                  if GrEmplControlAdditive.Find('+') then begin
                    LiLineNumber := GrEmplControlAdditive."Line No." + 1;
                  end;
                  GrEmplControlAdditive.Reset;
        #102..158
          end;
        end;
        UpdateDeviating;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..78
                if GrEmplControlAdditive.FindLast then begin
        #80..97
                  if GrEmplControlAdditive.FindLast then begin
        #99..161
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action38>"(Action 1000000009).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrSetupTM.GoingUnderground <> 'THE JAM' then begin
          Error(TgError999);
        end;

        if Confirm(TgText047,false) then begin
          GuLicenceServices.CallRun;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GrSetupTM.GoingUnderground <> 'THE JAM' then begin
          Error(TgError996);
        #3..7
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action1113500170>"(Action 1000000014).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrSetupTM.GoingUnderground <> 'THE JAM' then begin
          Error(TgError999);
        end;

        if not Confirm(TgText058,false) then begin
        #6..84
            until GrEmployee.Next = 0;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GrSetupTM.GoingUnderground <> 'THE JAM' then begin
          Error(TgError996);
        #3..87
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action1113500171>"(Action 1000000004).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrSetupTM.GoingUnderground <> 'THE JAM' then begin
          Error(TgError999);
        end;

        if not Confirm(TgText059,false) then begin
        #6..44
            until GrEmployee.Next = 0;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GrSetupTM.GoingUnderground <> 'THE JAM' then begin
          Error(TgError996);
        #3..47
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action46>"(Action 1113500064).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LoSource := LoSource::SpecialProp;
        LoRecPointer := LoRecPointer::EmplControlAdditive;
        GuApplServices.FillBlobImport(LoSource,LoRecPointer,GrEmplControl,Rec,GrEmplAppl,GrProperty,GoRelatedInformation);

        LbFlag := false;
        GrEmplControlAdditive1.Reset;
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1."Employee No.",Rec."Employee No.");
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1.PropertyType,GrEmplControlAdditive1.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive1.Find('-') then begin
          repeat
            if GrEmplControlAdditive1.AttachmentExisting > 0 then begin
              LbFlag := true;
            end;
          until (GrEmplControlAdditive1.Next = 0) or LbFlag;
        end;
        GrEmplControlAdditive1.Reset;
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1."Employee No.",Rec."Employee No.");
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1.PropertyType,GrEmplControlAdditive1.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive1.Find('-') then begin
          repeat
            if LbFlag then begin
              GrEmplControlAdditive1.SpecSkillLicenceAttachExist := true;
            end else begin
              GrEmplControlAdditive1.SpecSkillLicenceAttachExist := false;
            end;
            GrEmplControlAdditive1.Modify;
          until GrEmplControlAdditive1.Next = 0;
        end;

        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        GrEmplControlAdditive.Reset;
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.ProcessingType,GrEmplControlAdditive.ProcessingType::"Employee Property");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType,GrEmplControlAdditive.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive.Find('-') then begin
          repeat
            GrEmplControlAdditive.AttachmentExisting := 0;
            GrEmplControlAdditive.Modify;
            if (GrEmplControlAdditive.PropertyType <> GrEmplControlAdditive.PropertyType::Attachment) and
               (GrEmplControlAdditive.PropertyType <> GrEmplControlAdditive.PropertyType::Template) then begin
              if (GrEmplControlAdditive.PropertyNo <> '') and (GrEmplControlAdditive.PropertyLineNo > 0 ) then begin
                GrEmplControl.Reset;
                GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
                GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Property");
                GrEmplControl.SetRange(GrEmplControl.PropertyType,GrEmplControl.PropertyType::Attachment);
                GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyNo,GrEmplControlAdditive.PropertyNo);
                GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyLineNo,GrEmplControlAdditive.PropertyLineNo);
                GrEmplControlAdditive.AttachmentExisting := GrEmplControl.Count;
                GrEmplControlAdditive.Modify;
              end;
            end;
          until GrEmplControlAdditive.Next = 0;
        end;

        LbFlag := false;
        GrEmplControlAdditive.Reset;
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType,GrEmplControlAdditive.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive.Find('-') then begin
          repeat
            if GrEmplControlAdditive.AttachmentExisting > 0 then begin
              LbFlag := true;
            end;
          until (GrEmplControlAdditive.Next = 0) or LbFlag;
        end;
        GrEmplControlAdditive.Reset;
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType,GrEmplControlAdditive.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive.Find('-') then begin
          repeat
            if LbFlag then begin
              GrEmplControlAdditive.SpecSkillLicenceAttachExist := true;
            end else begin
              GrEmplControlAdditive.SpecSkillLicenceAttachExist := false;
            end;
            GrEmplControlAdditive.Modify;
          until GrEmplControlAdditive.Next = 0;
        #30..32
        */
        //end;
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1000000066)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "TgText061(Variable 1113500127)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText061 : DEU=Die Eingabe von <Dimensionscode> und <Dimensionswert> ist zwingend erforderlich - bitte vervollständigen;ENU=<Dimension Code> and <Dimension Value> are required - please complete;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText061 : DEU=Die Eingabe von <Dimension Code> und <Dimension Wert> ist zwingend erforderlich - bitte vervollständigen;ENU=<Dimension Code> and <Dimension Value> are required - please complete;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "TgError999(Variable 1000000058)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgError999 : 1000000058;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgError999 : 1000000073;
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

    var
        TgError996: Label 'Passwort invalid - get out';


        //Unsupported feature: Code Modification on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..10
        if LbExit then begin
          Error(TgError997);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..13
        */
        //end;


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..26
        if Rec.DateOfEntry = 0D then begin
          Rec.DateOfEntry := Today;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..29
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056833');

        GrSetupTM.Get('1');

        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
          GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
          if GrUserLineTM.Find('-') then begin
            if GrUserLineTM.EmplSpecialSkillProject = GrUserLineTM.EmplSpecialSkillProject::blocked then begin
              LbExit := true;
            end;
        #13..31
        if GrSetupTM.DropZoneInactive then begin
          GbDropZone := false;
        end;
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
        #10..34

        GrEmplControlAdditive.Reset;
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.ProcessingType,GrEmplControlAdditive.ProcessingType::"Employee Property");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType,GrEmplControlAdditive.PropertyType::"Special Skill/Project");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceType1,1,7);
        if GrEmplControlAdditive.Find('-') then begin
          repeat
            GrEmplControlAdditive.AttachmentExisting := 0;
            GrEmplControlAdditive.Modify;
            if (GrEmplControlAdditive.PropertyType <> GrEmplControlAdditive.PropertyType::Attachment) and
               (GrEmplControlAdditive.PropertyType <> GrEmplControlAdditive.PropertyType::Template) then begin
              if (GrEmplControlAdditive.PropertyNo <> '') and (GrEmplControlAdditive.PropertyLineNo > 0 ) then begin
                GrEmplControl.Reset;
                GrEmplControl.SetRange(GrEmplControl."Employee No.",GrEmplControlAdditive."Employee No.");
                GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Property");
                GrEmplControl.SetRange(GrEmplControl.PropertyType,GrEmplControl.PropertyType::Attachment);
                GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyNo,GrEmplControlAdditive.PropertyNo);
                GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyLineNo,GrEmplControlAdditive.PropertyLineNo);
                GrEmplControlAdditive.AttachmentExisting := GrEmplControl.Count;
                GrEmplControlAdditive.Modify;
              end;
            end;
          until GrEmplControlAdditive.Next = 0;
        end;
        */
        //end;

    trigger OnFileDropped(index: Integer; data: Text)
    begin
        FileDropped(index, data);
    end;


    //Unsupported feature: Code Modification on "OpenNextPeriod(PROCEDURE 1000000001)".

    //procedure OpenNextPeriod();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    //OpenNextPeriod

    if (Rec."Employee No." <> '') and (Rec."Line No." > 0) and (Rec.DimensionFromDate <> 0D) and
    #4..14
        LiLineNumber := 1;
        GrEmplControlAdditive.Reset;
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
        if GrEmplControlAdditive.Find('+') then begin
          LiLineNumber := GrEmplControlAdditive."Line No." + 1;
        end;
        GrEmplControlAdditive.Reset;
    #22..51
        GrEmplControlAdditive.SpecSkillLicenceEscEMail1 := Rec.SpecSkillLicenceEscEMail1;
        GrEmplControlAdditive.SpecSkillLicenceEscEMail2 := Rec.SpecSkillLicenceEscEMail2;
        GrEmplControlAdditive.SpecSkillLicenceEscNumDays := Rec.SpecSkillLicenceEscNumDays;
        LbFlag := false;
        GrEmplControlAdditive1.Reset;
        GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1."Employee No.",Rec."Employee No.");
    #58..66
        if LbFlag then begin
          Rec.SpecSkillLicenceAttachExist := true;
          GrEmplControlAdditive.SpecSkillLicenceAttachExist := true;
          GrEmplControlAdditive1.Reset;
          GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1."Employee No.",Rec."Employee No.");
          GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1.PropertyType,GrEmplControlAdditive1.PropertyType::"Special Skill/Project");
    #73..83
      end;
    end;
    CurrPage.Update;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..17
        if GrEmplControlAdditive.FindLast then begin
    #19..54

        GrEmplControl.Reset;
        GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
        GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Property");
        GrEmplControl.SetRange(GrEmplControl.PropertyType,GrEmplControl.PropertyType::Attachment);
        GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyNo,Rec.PropertyNo);
        GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyLineNo,Rec.PropertyLineNo);
        GrEmplControlAdditive.AttachmentExisting := GrEmplControl.Count;

    #55..69

    #70..86
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: LbFlag) (VariableCollection) on "FileDropped(PROCEDURE 1000000008)".



    //Unsupported feature: Code Modification on "FileDropped(PROCEDURE 1000000008)".

    //procedure FileDropped();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplControlAdditive1.Reset;
    GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1."Employee No.",Rec."Employee No.");
    GrEmplControlAdditive1.SetRange(GrEmplControlAdditive1.PropertyType,GrEmplControlAdditive1.PropertyType::"Special Skill/Project");
    #4..9
    end;
    LoSource := LoSource::SpecialProp;
    LoRecPointer := LoRecPointer::EmplControlAdditive;
    GuApplServices.FillDropZone(PtData,LoSource,LoRecPointer,GrEmplControl,Rec,GrEmplAppl,GrProperty,GoRelatedInformation);
    //XXX GuApplServices.FillDropZoneJS(PtData,LoSource,LoRecPointer,GrEmplControl,Rec,GrEmplAppl,GrProperty,GoRelatedInformation);
    CurrPage.Update;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..12
    //GuApplServices.FillDropZone(data,LoSource,LoRecPointer,GrEmplControl,Rec,GrEmplAppl,GrProperty,GoRelatedInformation);
    GuApplServices.FillDropZoneJS(data,LoSource,LoRecPointer,GrEmplControl,Rec,GrEmplAppl,GrProperty,GoRelatedInformation);

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.ProcessingType,GrEmplControlAdditive.ProcessingType::"Employee Property");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType,GrEmplControlAdditive.PropertyType::"Special Skill/Project");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceType1,1,7);
    if GrEmplControlAdditive.Find('-') then begin
      repeat
        GrEmplControlAdditive.AttachmentExisting := 0;
        GrEmplControlAdditive.Modify;
        if (GrEmplControlAdditive.PropertyType <> GrEmplControlAdditive.PropertyType::Attachment) and
           (GrEmplControlAdditive.PropertyType <> GrEmplControlAdditive.PropertyType::Template) then begin
          if (GrEmplControlAdditive.PropertyNo <> '') and (GrEmplControlAdditive.PropertyLineNo > 0 ) then begin
            GrEmplControl.Reset;
            GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
            GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Property");
            GrEmplControl.SetRange(GrEmplControl.PropertyType,GrEmplControl.PropertyType::Attachment);
            GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyNo,GrEmplControlAdditive.PropertyNo);
            GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyLineNo,GrEmplControlAdditive.PropertyLineNo);
            GrEmplControlAdditive.AttachmentExisting := GrEmplControl.Count;
            GrEmplControlAdditive.Modify;
          end;
        end;
      until GrEmplControlAdditive.Next = 0;
    end;

    LbFlag := false;
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType,GrEmplControlAdditive.PropertyType::"Special Skill/Project");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceType1,1,7);
    if GrEmplControlAdditive.Find('-') then begin
      repeat
        if GrEmplControlAdditive.AttachmentExisting > 0 then begin
          LbFlag := true;
        end;
      until (GrEmplControlAdditive.Next = 0) or LbFlag;
    end;
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType,GrEmplControlAdditive.PropertyType::"Special Skill/Project");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.SpecSkillLicenceType1,1,7);
    if GrEmplControlAdditive.Find('-') then begin
      repeat
        if LbFlag then begin
          GrEmplControlAdditive.SpecSkillLicenceAttachExist := true;
        end else begin
          GrEmplControlAdditive.SpecSkillLicenceAttachExist := false;
        end;
        GrEmplControlAdditive.Modify;
      until GrEmplControlAdditive.Next = 0;
    end;

    CurrPage.Update;
    */
    //end;

    //Unsupported feature: Property Modification (Name) on "FileDropped(PROCEDURE 1000000008).PiIndex(Parameter 1000000000)".


    //Unsupported feature: Property Modification (Name) on "FileDropped(PROCEDURE 1000000008).PtData(Parameter 1000000001)".

}

