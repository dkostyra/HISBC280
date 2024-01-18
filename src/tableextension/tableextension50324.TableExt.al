tableextension 50324 HIStableextension50324 extends "DimensionValue/TM"
{
    fields
    {
        field(100; "HISKey Reference No."; Code[10])
        {
            Caption = 'Key Reference No.';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST ("Key Reference"));
        }
        field(110; "HISOutput Export Presence"; Boolean)
        {
            Caption = 'Output Export Presence';
        }
        field(120; "HISMinimum Capacity"; Decimal)
        {
            Caption = 'Minimum Capacity';
            NotBlank = false;
        }
        field(130; "HISTerminal Entry"; Code[10])
        {
            Caption = 'Terminal Entry';
        }
        field(200; "HISEmployee-Demand Main-Activity"; Boolean)
        {
            Caption = 'Employee-Demand Main-Activity';
        }
        field(210; "HISStatus Shift Classification"; Text[3])
        {
            Caption = 'Status Shift Classification';
        }
        field(220; HISQualification; Option)
        {
            Caption = 'Qualification';
            OptionCaption = ' ,Level 1,Level 2,Level 3,Level 4,Level 5,Level 6,Level 7,Level 8,Level 9,Level 10,Level 11,Level 12,Level 13,Level 14,Level 15,Level 16,Level 17,Level 18,Level 19,Level 20';
            OptionMembers = " ","Level 1","Level 2","Level 3","Level 4","Level 5","Level 6","Level 7","Level 8","Level 9","Level 10","Level 11","Level 12","Level 13","Level 14","Level 15","Level 16","Level 17","Level 18","Level 19","Level 20";
        }
        field(230; "HISStatus Qualified"; Boolean)
        {
            Caption = 'Status Qualified';
        }
        field(300; "HISBegin current Period"; Date)
        {
            Caption = 'Begin current Period';
        }
        field(310; "HISEnd current Period"; Date)
        {
            Caption = 'End current Period';
        }
        field(320; "Enter Period Date + 1"; Boolean)
        {
            Caption = 'Enter Period Date + 1';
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
        if (GrUserLineTM.PageDimensionValues = GrUserLineTM.PageDimensionValues::read) or
           (GrUserLineTM.PageDimensionValues = GrUserLineTM.PageDimensionValues::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee.DimensionCodeAccess1,Rec.DimensionCode);
    GrEmployee.SetRange(GrEmployee.DimensionValueAccess1,Rec.DimensionValue);
    if GrEmployee.Find('-') then
      Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");
    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee.DimensionCodeAccess2,Rec.DimensionCode);
    GrEmployee.SetRange(GrEmployee.DimensionValueAccess2,Rec.DimensionValue);
    if GrEmployee.Find('-') then
      Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");
    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee.DimensionCodeAccess3,Rec.DimensionCode);
    GrEmployee.SetRange(GrEmployee.DimensionValueAccess3,Rec.DimensionValue);
    if GrEmployee.Find('-') then
      Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");
    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee.DimensionCodeAccess4,Rec.DimensionCode);
    GrEmployee.SetRange(GrEmployee.DimensionValueAccess4,Rec.DimensionValue);
    if GrEmployee.Find('-') then
      Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");

    GrUserLineTM.Reset;
    GrUserLineTM.SetRange(GrUserLineTM.DimensionCode1,Rec.DimensionCode);
    GrUserLineTM.SetRange(GrUserLineTM.DimensionValueFrom1,Rec.DimensionValue);
    if GrUserLineTM.Find('-') then
      Error(TgError001,GrUserLineTM.TableCaption,GrUserLineTM."User No.");
    GrUserLineTM.Reset;
    GrUserLineTM.SetRange(GrUserLineTM.DimensionCode1,Rec.DimensionCode);
    GrUserLineTM.SetRange(GrUserLineTM.DimensionValueTo1,Rec.DimensionValue);
    if GrUserLineTM.Find('-') then
      Error(TgError001,GrUserLineTM.TableCaption,GrUserLineTM."User No.");
    GrUserLineTM.Reset;
    GrUserLineTM.SetRange(GrUserLineTM.DimensionCode2,Rec.DimensionCode);
    GrUserLineTM.SetRange(GrUserLineTM.DimensionValueFrom2,Rec.DimensionValue);
    if GrUserLineTM.Find('-') then
      Error(TgError001,GrUserLineTM.TableCaption,GrUserLineTM."User No.");
    GrUserLineTM.Reset;
    GrUserLineTM.SetRange(GrUserLineTM.DimensionCode2,Rec.DimensionCode);
    GrUserLineTM.SetRange(GrUserLineTM.DimensionValueTo2,Rec.DimensionValue);
    if GrUserLineTM.Find('-') then
      Error(TgError001,GrUserLineTM.TableCaption,GrUserLineTM."User No.");
    GrUserLineTM.Reset;
    GrUserLineTM.SetRange(GrUserLineTM.DimensionCodeCockpit,Rec.DimensionCode);
    GrUserLineTM.SetRange(GrUserLineTM.DimensionValueFromCockpit,Rec.DimensionValue);
    if GrUserLineTM.Find('-') then
      Error(TgError001,GrUserLineTM.TableCaption,GrUserLineTM."User No.");
    GrUserLineTM.Reset;
    GrUserLineTM.SetRange(GrUserLineTM.DimensionCodeCockpit,Rec.DimensionCode);
    GrUserLineTM.SetRange(GrUserLineTM.DimensionValueToCockpit,Rec.DimensionValue);
    if GrUserLineTM.Find('-') then
      Error(TgError001,GrUserLineTM.TableCaption,GrUserLineTM."User No.");

    GrDimValue.Reset;
    GrDimValue.SetRange(GrDimValue.DimensionCodeStructure,Rec.DimensionCode);
    GrDimValue.SetRange(GrDimValue.DimensionValueStructure,Rec.DimensionValue);
    if GrDimValue.Find('-') then
      Error(TgError002,GrDimValue.TableCaption,GrDimValue.DimensionCode,GrDimValue.DimensionValue);
    GrDimValue.Reset;
    GrDimValue.SetRange(GrDimValue.DimensionCodeGrouping,Rec.DimensionCode);
    GrDimValue.SetRange(GrDimValue.DimensionValueGrouping,Rec.DimensionValue);
    if GrDimValue.Find('-') then
      Error(TgError002,GrDimValue.TableCaption,GrDimValue.DimensionCode,GrDimValue.DimensionValue);

    GrDimGroupLine.Reset;
    GrDimGroupLine.SetRange(GrDimGroupLine.DimensionCode,Rec.DimensionCode);
    GrDimGroupLine.SetRange(GrDimGroupLine.DimensionValue,Rec.DimensionValue);
    if GrDimGroupLine.Find('-') then
      Error(TgError002,GrDimGroupLine.TableCaption,GrDimGroupLine."Dimension Group No.",GrDimGroupLine."Line No.");

    GrCGPGroupLine.Reset;
    GrCGPGroupLine.SetRange(GrCGPGroupLine.StructureNo1,Rec.DimensionCode);
    GrCGPGroupLine.SetRange(GrCGPGroupLine.StructureNo2,Rec.DimensionValue);
    if GrCGPGroupLine.Find('-') then
      Error(TgError002,GrCGPGroupLine.TableCaption,GrCGPGroupLine.CompGoalPotGroupNo,GrCGPGroupLine.LineNo);

    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.PropertyDimensionCode,Rec.DimensionCode);
    GrProperty.SetRange(GrProperty.PropertyDimensionValue,Rec.DimensionValue);
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");

    GrJobDescr.Reset;
    GrJobDescr.SetRange(GrJobDescr.DimensionCode,Rec.DimensionCode);
    GrJobDescr.SetRange(GrJobDescr.DimensionValue,Rec.DimensionValue);
    if GrJobDescr.Find('-') then
      Error(TgError002,GrJobDescr.TableCaption,GrJobDescr."No.",GrJobDescr."Line No.");

    GrJobAdvert.Reset;
    GrJobAdvert.SetRange(GrJobAdvert.DimensionCode,Rec.DimensionCode);
    GrJobAdvert.SetRange(GrJobAdvert.DimensionValue,Rec.DimensionValue);
    if GrJobAdvert.Find('-') then
      Error(TgError002,GrJobAdvert.TableCaption,GrJobAdvert."No.",GrJobAdvert."Line No.");

    GrJobCGPGroup.Reset;
    GrJobCGPGroup.SetRange(GrJobCGPGroup.DimensionCode,Rec.DimensionCode);
    GrJobCGPGroup.SetRange(GrJobCGPGroup.DimensionValue,Rec.DimensionValue);
    if GrJobCGPGroup.Find('-') then
      Error(TgError002,GrJobCGPGroup.TableCaption,GrJobCGPGroup.JobDescriptionNo,GrJobCGPGroup.JobDescriptionLineNo);

    GrJobCGPGroupLine.Reset;
    GrJobCGPGroupLine.SetRange(GrJobCGPGroupLine.DimensionCode,Rec.DimensionCode);
    GrJobCGPGroupLine.SetRange(GrJobCGPGroupLine.DimensionValue,Rec.DimensionValue);
    if GrJobCGPGroupLine.Find('-') then
      Error(TgError002,GrJobCGPGroupLine.TableCaption,GrJobCGPGroupLine.JobDescriptionNo,GrJobCGPGroupLine.JobDescriptionLineNo);

    GrJobPropGroup.Reset;
    GrJobPropGroup.SetRange(GrJobPropGroup.DimensionCode,Rec.DimensionCode);
    GrJobPropGroup.SetRange(GrJobPropGroup.DimensionValue,Rec.DimensionValue);
    if GrJobPropGroup.Find('-') then
      Error(TgError002,GrJobPropGroup.TableCaption,GrJobPropGroup.JobDescriptionNo,GrJobPropGroup.JobDescriptionLineNo);

    GrJobPropGroupLine.Reset;
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.DimensionCode,Rec.DimensionCode);
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.DimensionValue,Rec.DimensionValue);
    if GrJobPropGroupLine.Find('-') then
      Error(TgError002,GrJobPropGroupLine.TableCaption,GrJobPropGroupLine.JobDescriptionNo,GrJobPropGroupLine.JobDescriptionLineNo);

    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.DimensionCode,Rec.DimensionCode);
    GrEmplControl.SetRange(GrEmplControl.DimensionValue,Rec.DimensionValue);
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.GenInfoDisabledDimCode,Rec.DimensionCode);
    GrEmplControl.SetRange(GrEmplControl.GenInfoDisabledDimValue,Rec.DimensionValue);
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.DimensionCode,Rec.DimensionCode);
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.DimensionValue,Rec.DimensionValue);
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplGroupNo,Rec.DimensionCode);
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplGroupDescr,Rec.DimensionValue);
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");

    GrEmplCGPGroup.Reset;
    GrEmplCGPGroup.SetRange(GrEmplCGPGroup.DimensionCode,Rec.DimensionCode);
    GrEmplCGPGroup.SetRange(GrEmplCGPGroup.DimensionValue,Rec.DimensionValue);
    if GrEmplCGPGroup.Find('-') then
      Error(TgError002,GrEmplCGPGroup.TableCaption,GrEmplCGPGroup."Employee No.",GrEmplCGPGroup.CompGoalPotGroupNo);

    GrEmplCGPGroupLine.Reset;
    GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.DimensionCode,Rec.DimensionCode);
    GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.DimensionValue,Rec.DimensionValue);
    if GrEmplCGPGroupLine.Find('-') then
      Error(TgError002,GrEmplCGPGroupLine.TableCaption,GrEmplCGPGroupLine."Employee No.",GrEmplCGPGroupLine.CompGoalPotGroupNo);

    GrEmplPropGroup.Reset;
    GrEmplPropGroup.SetRange(GrEmplPropGroup.DimensionCode,Rec.DimensionCode);
    GrEmplPropGroup.SetRange(GrEmplPropGroup.DimensionValue,Rec.DimensionValue);
    if GrEmplPropGroup.Find('-') then
      Error(TgError002,GrEmplPropGroup.TableCaption,GrEmplPropGroup."Employee No.",GrEmplPropGroup.PropertyGroupNo);

    GrEmplPropGroupLine.Reset;
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.DimensionCode,Rec.DimensionCode);
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.DimensionValue,Rec.DimensionValue);
    if GrEmplPropGroupLine.Find('-') then
      Error(TgError002,GrEmplPropGroupLine.TableCaption,GrEmplPropGroup."Employee No.",GrEmplPropGroup.PropertyGroupNo);

    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.DimensionCode,Rec.DimensionCode);
    GrEmplComplaint.SetRange(GrEmplComplaint.DimensionValue,Rec.DimensionValue);
    if GrEmplComplaint.Find('-') then
      Error(TgError002,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");

    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss.DimensionCodeAccess1,Rec.DimensionCode);
    GrEmplAss.SetRange(GrEmplAss.DimensionValueAccess1,Rec.DimensionValue);
    if GrEmplAss.Find('-') then
      Error(TgError001,GrEmplAss.TableCaption,GrEmplAss."Employee No.");
    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss.DimensionCodeAccess2,Rec.DimensionCode);
    GrEmplAss.SetRange(GrEmplAss.DimensionValueAccess2,Rec.DimensionValue);
    if GrEmplAss.Find('-') then
      Error(TgError001,GrEmplAss.TableCaption,GrEmplAss."Employee No.");
    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss.DimensionCodeAccess3,Rec.DimensionCode);
    GrEmplAss.SetRange(GrEmplAss.DimensionValueAccess3,Rec.DimensionValue);
    if GrEmplAss.Find('-') then
      Error(TgError001,GrEmplAss.TableCaption,GrEmplAss."Employee No.");
    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss.DimensionCodeAccess4,Rec.DimensionCode);
    GrEmplAss.SetRange(GrEmplAss.DimensionValueAccess4,Rec.DimensionValue);
    if GrEmplAss.Find('-') then
      Error(TgError001,GrEmplAss.TableCaption,GrEmplAss."Employee No.");

    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.DimensionCode,Rec.DimensionCode);
    GrEmplAppl.SetRange(GrEmplAppl.DimensionValue,Rec.DimensionValue);
    if GrEmplAppl.Find('-') then
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..206

    GrEmplDimLine.Reset;
    GrEmplDimLine.SetRange(GrEmplDimLine."Dimension Code",Rec.DimensionCode);
    GrEmplDimLine.SetRange(GrEmplDimLine."Dimension Value",Rec.DimensionValue);
    if GrEmplDimLine.Find('-') then
      Error(TgError002,GrEmplDimLine.TableCaption,GrEmplDimLine."Employee No.",GrEmplDimLine."Line No.");

    GrEmplWorkflowLine8.Reset;
    GrEmplWorkflowLine8.SetRange(GrEmplWorkflowLine8."Dimension Code",Rec.DimensionCode);
    GrEmplWorkflowLine8.SetRange(GrEmplWorkflowLine8."Dimension Value",Rec.DimensionValue);
    if GrEmplWorkflowLine8.Find('-') then
      Error(TgError002,GrEmplWorkflowLine8.TableCaption,GrEmplWorkflowLine8."Employee No.",GrEmplWorkflowLine8."Workflow No.");

    GrWorkflow8.SetRange(GrWorkflow8."Dimension Value Description",Rec.DimensionCode);
    GrWorkflow8.SetRange(GrWorkflow8."Dimension Value",Rec.DimensionValue);
    if GrWorkflow8.Find('-') then
      Error(TgError002,GrWorkflow8.TableCaption,GrWorkflow8."Workflow No.",GrWorkflow8.Description);

    GrWorkflowLine8.SetRange(GrWorkflowLine8."Dimension Code",Rec.DimensionCode);
    GrWorkflowLine8.SetRange(GrWorkflowLine8."Dimension Value",Rec.DimensionValue);
    if GrWorkflowLine8.Find('-') then
      Error(TgError002,GrWorkflowLine8.TableCaption,GrWorkflowLine8."Workflow No.",GrWorkflowLine8."Line No.");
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
        if (GrUserLineTM.PageDimensionValues = GrUserLineTM.PageDimensionValues::read) or
           (GrUserLineTM.PageDimensionValues = GrUserLineTM.PageDimensionValues::blocked) then begin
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
        if (GrUserLineTM.PageDimensionValues = GrUserLineTM.PageDimensionValues::read) or
           (GrUserLineTM.PageDimensionValues = GrUserLineTM.PageDimensionValues::blocked) then begin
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
        if (GrUserLineTM.PageDimensionValues = GrUserLineTM.PageDimensionValues::read) or
           (GrUserLineTM.PageDimensionValues = GrUserLineTM.PageDimensionValues::blocked) then begin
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

    var
        GrEmplDimLine: Record "Employee Dimension Line/T";
        GrEmplWorkflowLine8: Record "Employee Workflow Line/8";
        GrWorkflow8: Record "Workflow/8";
        GrWorkflowLine8: Record "Workflow Line/8";
}

