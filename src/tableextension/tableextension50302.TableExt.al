tableextension 50302 HIStableextension50302 extends "DimensionCode/TM"
{
    fields
    {
        modify(DimensionRefOrgFormTV)
        {
            OptionCaption = ' ,Department,Division,Activity,Company,Pay Group,Group 1,Group 2,Group 3,Time Object';

            //Unsupported feature: Property Modification (OptionString) on "DimensionRefOrgFormTV(Field 5030)".

        }
    }

    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageDimensionCodes = GrUserLineTM.PageDimensionCodes::read) or
           (GrUserLineTM.PageDimensionCodes = GrUserLineTM.PageDimensionCodes::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee.DimensionCodeAccess1,Rec."No.");
    if GrEmployee.Find('-') then
      Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");
    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee.DimensionCodeAccess2,Rec."No.");
    if GrEmployee.Find('-') then
      Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");
    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee.DimensionCodeAccess3,Rec."No.");
    if GrEmployee.Find('-') then
      Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");
    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee.DimensionCodeAccess4,Rec."No.");
    if GrEmployee.Find('-') then
      Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");

    GrSetupTM.Reset;
    GrSetupTM.SetRange(GrSetupTM.DimensionCodeAccess1,Rec."No.");
    if GrSetupTM.Find('-') then
      Error(TgError002,GrSetupTM.TableCaption,GrSetupTM."No.",GrSetupTM.Description);
    GrSetupTM.Reset;
    GrSetupTM.SetRange(GrSetupTM.DimensionCodeAccess2,Rec."No.");
    if GrSetupTM.Find('-') then
      Error(TgError002,GrSetupTM.TableCaption,GrSetupTM."No.",GrSetupTM.Description);
    GrSetupTM.Reset;
    GrSetupTM.SetRange(GrSetupTM.DimensionCodeAccess3,Rec."No.");
    if GrSetupTM.Find('-') then
      Error(TgError002,GrSetupTM.TableCaption,GrSetupTM."No.",GrSetupTM.Description);
    GrSetupTM.Reset;
    GrSetupTM.SetRange(GrSetupTM.DimensionCodeAccess4,Rec."No.");
    if GrSetupTM.Find('-') then
      Error(TgError002,GrSetupTM.TableCaption,GrSetupTM."No.",GrSetupTM.Description);

    GrUserLineTM.Reset;
    GrUserLineTM.SetRange(GrUserLineTM.DimensionCode1,Rec."No.");
    if GrUserLineTM.Find('-') then
      Error(TgError001,GrUserLineTM.TableCaption,GrUserLineTM."User No.");
    GrUserLineTM.Reset;
    GrUserLineTM.SetRange(GrUserLineTM.DimensionCode2,Rec."No.");
    if GrUserLineTM.Find('-') then
      Error(TgError001,GrUserLineTM.TableCaption,GrUserLineTM."User No.");
    GrUserLineTM.Reset;
    GrUserLineTM.SetRange(GrUserLineTM.DimensionCodeCockpit,Rec."No.");
    if GrUserLineTM.Find('-') then
      Error(TgError001,GrUserLineTM.TableCaption,GrUserLineTM."User No.");

    GrDimValue.Reset;
    GrDimValue.SetRange(GrDimValue.DimensionCode,Rec."No.");
    if GrDimValue.Find('-') then
      Error(TgError002,GrDimValue.TableCaption,GrDimValue.DimensionCode,GrDimValue.DimensionValue);
    GrDimValue.Reset;
    GrDimValue.SetRange(GrDimValue.DimensionCodeStructure,Rec."No.");
    if GrDimValue.Find('-') then
      Error(TgError002,GrDimValue.TableCaption,GrDimValue.DimensionCode,GrDimValue.DimensionValue);
    GrDimValue.Reset;
    GrDimValue.SetRange(GrDimValue.DimensionCodeGrouping,Rec."No.");
    if GrDimValue.Find('-') then
      Error(TgError002,GrDimValue.TableCaption,GrDimValue.DimensionCode,GrDimValue.DimensionValue);

    GrDimGroupLine.Reset;
    GrDimGroupLine.SetRange(GrDimGroupLine.DimensionCode,Rec."No.");
    if GrDimGroupLine.Find('-') then
      Error(TgError002,GrDimGroupLine.TableCaption,GrDimGroupLine."Dimension Group No.",GrDimGroupLine."Line No.");

    GrCGPGroupLine.Reset;
    GrCGPGroupLine.SetRange(GrCGPGroupLine.StructureNo1,Rec."No.");
    if GrCGPGroupLine.Find('-') then
      Error(TgError002,GrCGPGroupLine.TableCaption,GrCGPGroupLine.CompGoalPotGroupNo,GrCGPGroupLine.LineNo);

    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.PropertyDimensionCode,Rec."No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");

    GrJobDescr.Reset;
    GrJobDescr.SetRange(GrJobDescr.DimensionCode,Rec."No.");
    if GrJobDescr.Find('-') then
      Error(TgError002,GrJobDescr.TableCaption,GrJobDescr."No.",GrJobDescr."Line No.");

    GrJobAdvert.Reset;
    GrJobAdvert.SetRange(GrJobAdvert.DimensionCode,Rec."No.");
    if GrJobAdvert.Find('-') then
      Error(TgError002,GrJobAdvert.TableCaption,GrJobAdvert."No.",GrJobAdvert."Line No.");

    GrJobCGPGroup.Reset;
    GrJobCGPGroup.SetRange(GrJobCGPGroup.DimensionCode,Rec."No.");
    if GrJobCGPGroup.Find('-') then
      Error(TgError002,GrJobCGPGroup.TableCaption,GrJobCGPGroup.JobDescriptionNo,GrJobCGPGroup.JobDescriptionLineNo);

    GrJobCGPGroupLine.Reset;
    GrJobCGPGroupLine.SetRange(GrJobCGPGroupLine.DimensionCode,Rec."No.");
    if GrJobCGPGroupLine.Find('-') then
      Error(TgError002,GrJobCGPGroupLine.TableCaption,GrJobCGPGroupLine.JobDescriptionNo,GrJobCGPGroupLine.JobDescriptionLineNo);

    GrJobPropGroup.Reset;
    GrJobPropGroup.SetRange(GrJobPropGroup.DimensionCode,Rec."No.");
    if GrJobPropGroup.Find('-') then
      Error(TgError002,GrJobPropGroup.TableCaption,GrJobPropGroup.JobDescriptionNo,GrJobPropGroup.JobDescriptionLineNo);

    GrJobPropGroupLine.Reset;
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.DimensionCode,Rec."No.");
    if GrJobPropGroupLine.Find('-') then
      Error(TgError002,GrJobPropGroupLine.TableCaption,GrJobPropGroupLine.JobDescriptionNo,GrJobPropGroupLine.JobDescriptionLineNo);

    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.DimensionCode,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.GenInfoDisabledDimCode,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.DimensionCode,Rec."No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplGroupNo,Rec."No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");

    GrEmplCGPGroup.Reset;
    GrEmplCGPGroup.SetRange(GrEmplCGPGroup.DimensionCode,Rec."No.");
    if GrEmplCGPGroup.Find('-') then
      Error(TgError002,GrEmplCGPGroup.TableCaption,GrEmplCGPGroup."Employee No.",GrEmplCGPGroup.CompGoalPotGroupNo);

    GrEmplCGPGroupLine.Reset;
    GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.DimensionCode,Rec."No.");
    if GrEmplCGPGroupLine.Find('-') then
      Error(TgError002,GrEmplCGPGroupLine.TableCaption,GrEmplCGPGroupLine."Employee No.",GrEmplCGPGroupLine.CompGoalPotGroupNo);

    GrEmplPropGroup.Reset;
    GrEmplPropGroup.SetRange(GrEmplPropGroup.DimensionCode,Rec."No.");
    if GrEmplPropGroup.Find('-') then
      Error(TgError002,GrEmplPropGroup.TableCaption,GrEmplPropGroup."Employee No.",GrEmplPropGroup.PropertyGroupNo);

    GrEmplPropGroupLine.Reset;
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.DimensionCode,Rec."No.");
    if GrEmplPropGroupLine.Find('-') then
      Error(TgError002,GrEmplPropGroupLine.TableCaption,GrEmplPropGroup."Employee No.",GrEmplPropGroup.PropertyGroupNo);

    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.DimensionCode,Rec."No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError002,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");

    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss.DimensionCodeAccess1,Rec."No.");
    if GrEmplAss.Find('-') then
      Error(TgError001,GrEmplAss.TableCaption,GrEmplAss."Employee No.");
    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss.DimensionCodeAccess2,Rec."No.");
    if GrEmplAss.Find('-') then
      Error(TgError001,GrEmplAss.TableCaption,GrEmplAss."Employee No.");
    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss.DimensionCodeAccess3,Rec."No.");
    if GrEmplAss.Find('-') then
      Error(TgError001,GrEmplAss.TableCaption,GrEmplAss."Employee No.");
    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss.DimensionCodeAccess4,Rec."No.");
    if GrEmplAss.Find('-') then
      Error(TgError001,GrEmplAss.TableCaption,GrEmplAss."Employee No.");

    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.DimensionCode,Rec."No.");
    if GrEmplAppl.Find('-') then
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..180
    */
    //end;


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageDimensionCodes = GrUserLineTM.PageDimensionCodes::read) or
           (GrUserLineTM.PageDimensionCodes = GrUserLineTM.PageDimensionCodes::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..14
    */
    //end;


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageDimensionCodes = GrUserLineTM.PageDimensionCodes::read) or
           (GrUserLineTM.PageDimensionCodes = GrUserLineTM.PageDimensionCodes::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..14
    */
    //end;


    //Unsupported feature: Code Modification on "OnRename".

    //trigger OnRename()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageDimensionCodes = GrUserLineTM.PageDimensionCodes::read) or
           (GrUserLineTM.PageDimensionCodes = GrUserLineTM.PageDimensionCodes::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..14
    */
    //end;
}

