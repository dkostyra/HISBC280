tableextension 50338 HIStableextension50338 extends "Property/TM"
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on "GeneralInfoEmplGroupDescrSend(Field 5023)".


        //Unsupported feature: Property Modification (Data type) on "GeneralInfoEmplGroupDescrRecip(Field 5027)".


        //Unsupported feature: Property Modification (Data type) on "EquipPayVendorName(Field 5546)".

        modify(JobMatrixJobNoRelated)
        {
            TableRelation = "Property/TM"."No." WHERE (PropertyType = CONST (Job),
                                                       JobType = FILTER ("Job Matrix"));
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
        if (GrUserLineTM.PageProperties = GrUserLineTM.PageProperties::read) or
           (GrUserLineTM.PageProperties = GrUserLineTM.PageProperties::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee.DenominationNo,Rec."No.");
    GrEmployee.SetRange(GrEmployee.DenominationLineNo,Rec."Line No.");
    if GrEmployee.Find('-') then
      Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");

    GrCGPAssTemp.Reset;
    GrCGPAssTemp.SetRange(GrCGPAssTemp.AssessmentLevelNo,Rec."No.");
    GrCGPAssTemp.SetRange(GrCGPAssTemp.AssessmentLevelLineNo,Rec."Line No.");
    if GrCGPAssTemp.Find('-') then
      Error(TgError002,GrCGPAssTemp.TableCaption,GrCGPAssTemp.StructureNo1,GrCGPAssTemp.StructureNo2);

    GrCGPGroupLine.Reset;
    GrCGPGroupLine.SetRange(GrCGPGroupLine.AssessmentLevelNo,Rec."No.");
    GrCGPGroupLine.SetRange(GrCGPGroupLine.AssessmentLevelLineNo,Rec."Line No.");
    if GrCGPGroupLine.Find('-') then
      Error(TgError002,GrCGPGroupLine.TableCaption,GrCGPGroupLine.CompGoalPotGroupNo,GrCGPGroupLine.LineNo);

    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.ClassPropertyNo,Rec."No.");
    GrProperty.SetRange(GrProperty.ClassPropertyLineNo,Rec."Line No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.GeneralInfoTypeNo,Rec."No.");
    GrProperty.SetRange(GrProperty.GeneralInfoTypeLineNo,Rec."Line No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.QualiInstituteNo,Rec."No.");
    GrProperty.SetRange(GrProperty.QualiInstituteLineNo,Rec."Line No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.QualiLocationNo,Rec."No.");
    GrProperty.SetRange(GrProperty.QualiLocationLineNo,Rec."Line No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.QualiAttainCertificateNo,Rec."No.");
    GrProperty.SetRange(GrProperty.QualiAttainCertificateLineNo,Rec."Line No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.EquipPayStatusNo,Rec."No.");
    GrProperty.SetRange(GrProperty.EquipPayStatusLineNo,Rec."Line No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.EquipPayLocationNo,Rec."No.");
    GrProperty.SetRange(GrProperty.EquipPayLocationLineNo,Rec."Line No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.JobDescrRefJobGroupNo,Rec."No.");
    GrProperty.SetRange(GrProperty.JobDescrRefJobGroupLineNo,Rec."Line No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.JobMatrixJobNoRelated,Rec."No.");
    GrProperty.SetRange(GrProperty.JobMatrixJobLineNoRelated,Rec."Line No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.AttachmentRefPropertyNo,Rec."No.");
    GrProperty.SetRange(GrProperty.AttachmentRefPropertyLineNo,Rec."Line No.");
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");

    GrPropGroupLine.Reset;
    GrPropGroupLine.SetRange(GrPropGroupLine.PropertyNo,Rec."No.");
    GrPropGroupLine.SetRange(GrPropGroupLine.PropertyLineNo,Rec."Line No.");
    if GrPropGroupLine.Find('-') then
      Error(TgError002,GrPropGroupLine.TableCaption,GrPropGroupLine.PropertyGroupNo,GrPropGroupLine.LineNo);
    GrPropGroupLine.Reset;
    GrPropGroupLine.SetRange(GrPropGroupLine.AssessmentLevelNo,"No.");
    GrPropGroupLine.SetRange(GrPropGroupLine.AssessmentLevelLineNo,"Line No.");
    if GrPropGroupLine.Find('-') then
      Error(TgError002,GrPropGroupLine.TableCaption,GrPropGroupLine.PropertyGroupNo,GrPropGroupLine.LineNo);

    GrJobDescr.Reset;
    GrJobDescr.SetRange(GrJobDescr.RefJobGroupNo,Rec."No.");
    GrJobDescr.SetRange(GrJobDescr.RefJobGroupLineNo,Rec."Line No.");
    if GrJobDescr.Find('-') then
      Error(TgError002,GrJobDescr.TableCaption,GrJobDescr."No.",GrJobDescr."Line No.");
    GrJobDescr.Reset;
    GrJobDescr.SetRange(GrJobDescr.PositionNo,Rec."No.");
    GrJobDescr.SetRange(GrJobDescr.PositionLineNo,Rec."Line No.");
    if GrJobDescr.Find('-') then
      Error(TgError002,GrJobDescr.TableCaption,GrJobDescr."No.",GrJobDescr."Line No.");
    GrJobDescr.Reset;
    GrJobDescr.SetRange(GrJobDescr.FunctionNo,Rec."No.");
    GrJobDescr.SetRange(GrJobDescr.FunctionLineNo,Rec."Line No.");
    if GrJobDescr.Find('-') then
      Error(TgError002,GrJobDescr.TableCaption,GrJobDescr."No.",GrJobDescr."Line No.");

    GrJobAdvert.Reset;
    GrJobAdvert.SetRange(GrJobAdvert.JobNo,Rec."No.");
    GrJobAdvert.SetRange(GrJobAdvert.JobLineNo,Rec."Line No.");
    if GrJobAdvert.Find('-') then
      Error(TgError002,GrJobAdvert.TableCaption,GrJobAdvert."No.",GrJobAdvert."Line No.");
    GrJobAdvert.Reset;
    GrJobAdvert.SetRange(GrJobAdvert.PlaceNo1,Rec."No.");
    GrJobAdvert.SetRange(GrJobAdvert.PlaceLineNo1,Rec."Line No.");
    if GrJobAdvert.Find('-') then
      Error(TgError002,GrJobAdvert.TableCaption,GrJobAdvert."No.",GrJobAdvert."Line No.");

    GrJobCGPGroupLine.Reset;
    GrJobCGPGroupLine.SetRange(GrJobCGPGroupLine.AssessmentLevelNo,Rec."No.");
    GrJobCGPGroupLine.SetRange(GrJobCGPGroupLine.AssessmentLevelLineNo,Rec."Line No.");
    if GrJobCGPGroupLine.Find('-') then
      Error(TgError002,GrJobCGPGroupLine.TableCaption,GrJobCGPGroupLine.JobDescriptionNo,GrJobCGPGroupLine.JobDescriptionLineNo);
    GrJobCGPGroupLine.Reset;
    GrJobCGPGroupLine.SetRange(GrJobCGPGroupLine.AssessmentLevelNoMatch,Rec."No.");
    GrJobCGPGroupLine.SetRange(GrJobCGPGroupLine.AssessmentLevelLineNoMatch,Rec."Line No.");
    if GrJobCGPGroupLine.Find('-') then
      Error(TgError002,GrJobCGPGroupLine.TableCaption,GrJobCGPGroupLine.JobDescriptionNo,GrJobCGPGroupLine.JobDescriptionLineNo);

    GrJobPropGroupLine.Reset;
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.PropertyNo,Rec."No.");
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.PropertyLineNo,Rec."Line No.");
    if GrJobPropGroupLine.Find('-') then
      Error(TgError002,GrJobPropGroupLine.TableCaption,GrJobPropGroupLine.JobDescriptionNo,GrJobPropGroupLine.JobDescriptionLineNo);
    GrJobPropGroupLine.Reset;
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.AssessmentLevelNo,Rec."No.");
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.AssessmentLevelLineNo,Rec."Line No.");
    if GrJobPropGroupLine.Find('-') then
      Error(TgError002,GrJobPropGroupLine.TableCaption,GrJobPropGroupLine.JobDescriptionNo,GrJobPropGroupLine.JobDescriptionLineNo);
    GrJobPropGroupLine.Reset;
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.AssessmentLevelNoMatch,Rec."No.");
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.AssessmentLevelLineNoMatch,Rec."Line No.");
    if GrJobPropGroupLine.Find('-') then
      Error(TgError002,GrJobPropGroupLine.TableCaption,GrJobPropGroupLine.JobDescriptionNo,GrJobPropGroupLine.JobDescriptionLineNo);

    GrCockMessage.Reset;
    GrCockMessage.SetRange(GrCockMessage.PropertyNo,Rec."No.");
    GrCockMessage.SetRange(GrCockMessage.PropertyLineNo,Rec."Line No.");
    if GrCockMessage.Find('-') then
      Error(TgError002,GrCockMessage.TableCaption,GrCockMessage.SenderEmployeeNo,GrCockMessage.RecipientEmployeeNo);

    GrCockRemProp.Reset;
    GrCockRemProp.SetRange(GrCockRemProp.PropertyNo,Rec."No.");
    GrCockRemProp.SetRange(GrCockRemProp.PropertyLineNo,Rec."Line No.");
    if GrCockRemProp.Find('-') then
      Error(TgError002,GrCockRemProp.TableCaption,GrCockRemProp."Employee No.",GrCockRemProp."Line No.");

    GrCockRemEmplProp.Reset;
    GrCockRemEmplProp.SetRange(GrCockRemEmplProp.PropertyNo,Rec."No.");
    GrCockRemEmplProp.SetRange(GrCockRemEmplProp.PropertyLineNo,Rec."Line No.");
    if GrCockRemEmplProp.Find('-') then
      Error(TgError002,GrCockRemEmplProp.TableCaption,GrCockRemEmplProp."Employee No.",GrCockRemEmplProp."Line No.");

    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.PropertyNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.PropertyLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.ClassPropertyNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.ClassPropertyLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EquipPayStatusNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.EquipPayStatusLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EquipPayLocationNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.EquipPayLocationLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EducationInstituteNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.EducationInstituteLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EducationMajorSubjectNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.EducationMajorSubjectLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EducationCertificateNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.EducationCertificateLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.CertificateInstituteNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.CertificateInstituteLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.CertificateMajorSubjectNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.CertificateMajorSubjectLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.ProfExpTitleNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.ProfExpTitleLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.ProfExpJobNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.ProfExpJobLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.ProfExpPositionNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.ProfExpPositionLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.ProfExpFunctionNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.ProfExpFunctionLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.MembershipTitleNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.MembershipTitleLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.MembershipJobNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.MembershipJobLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.MembershipPositionNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.MembershipPositionLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.MembershipFunctionNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.MembershipFunctionLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.AwardInstituteNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.AwardInstituteLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.JobPositionNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.JobPositionLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.JobFunctionNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.JobFunctionLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.StatusHistReasonEmployNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.StatusHistReasonEmployLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.StatusHistReasonLeaveNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.StatusHistReasonLeaveLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.FavouritesGenInfoTypeNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.FavouritesGenInfoTypeLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyNo,Rec."No.");
    GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyLineNo,Rec."Line No.");
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyNo,Rec."No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyLineNo,Rec."Line No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.ClassPropertyNo,Rec."No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.ClassPropertyLineNo,Rec."Line No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiInstituteNo,Rec."No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiInstituteLineNo,Rec."Line No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiAttendAssessLevelNo,Rec."No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiAttendAssessLevelLineNo,Rec."Line No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiLocationNo,Rec."No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiLocationLineNo,Rec."Line No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiSupervAssessLevelNo,Rec."No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiSupervAssessLevelLineNo,Rec."Line No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiAttainCertificateNo,Rec."No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiAttainCertificateLineNo,Rec."Line No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewLocationNo,Rec."No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewLocationLineNo,Rec."Line No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.WorkingProgAssessLevelNo,Rec."No.");
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.WorkingProgAssessLevelLineNo,Rec."Line No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");

    GrEmplCGPGroupLine.Reset;
    GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.AssessmentLevelNoDef,Rec."No.");
    GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.AssessmentLevelLineNoDef,Rec."Line No.");
    if GrEmplCGPGroupLine.Find('-') then
      Error(TgError002,GrEmplCGPGroupLine.TableCaption,GrEmplCGPGroupLine."Employee No.",GrEmplCGPGroupLine.CompGoalPotGroupNo);
    GrEmplCGPGroupLine.Reset;
    GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.AssessmentLevelNoAss,Rec."No.");
    GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.AssessmentLevelLineNoAss,Rec."Line No.");
    if GrEmplCGPGroupLine.Find('-') then
      Error(TgError002,GrEmplCGPGroupLine.TableCaption,GrEmplCGPGroupLine."Employee No.",GrEmplCGPGroupLine.CompGoalPotGroupNo);

    GrEmplPropGroupLine.Reset;
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.PropertyNo,Rec."No.");
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.PropertyLineNo,Rec."Line No.");
    if GrEmplPropGroupLine.Find('-') then
      Error(TgError002,GrEmplPropGroupLine.TableCaption,GrEmplPropGroupLine."Employee No.",GrEmplPropGroupLine.PropertyGroupNo);
    GrEmplPropGroupLine.Reset;
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.AssessmentLevelNoDef,Rec."No.");
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.AssessmentLevelLineNoDef,Rec."Line No.");
    if GrEmplPropGroupLine.Find('-') then
      Error(TgError002,GrEmplPropGroupLine.TableCaption,GrEmplPropGroupLine."Employee No.",GrEmplPropGroupLine.PropertyGroupNo);
    GrEmplPropGroupLine.Reset;
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.AssessmentLevelNoAss,Rec."No.");
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.AssessmentLevelLineNoAss,Rec."Line No.");
    if GrEmplPropGroupLine.Find('-') then
      Error(TgError002,GrEmplPropGroupLine.TableCaption,GrEmplPropGroupLine."Employee No.",GrEmplPropGroupLine.PropertyGroupNo);

    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.IssueNo,Rec."No.");
    GrEmplComplaint.SetRange(GrEmplComplaint.IssueLineNo,Rec."Line No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError002,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");
    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.MeasureNo,Rec."No.");
    GrEmplComplaint.SetRange(GrEmplComplaint.MeasureLineNo,Rec."Line No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError002,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");
    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.ConsequenceNo,Rec."No.");
    GrEmplComplaint.SetRange(GrEmplComplaint.ConsequenceLineNo,Rec."Line No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError002,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");

    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.AptitudeDegreeAssLevelNo,Rec."No.");
    GrEmplAppl.SetRange(GrEmplAppl.AptitudeDegreeAssLevelLineNo,Rec."Line No.");
    if GrEmplAppl.Find('-') then
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.OurInterestEngAssLevelNo,Rec."No.");
    GrEmplAppl.SetRange(GrEmplAppl.OurInterestEngAssLevelLineNo,Rec."Line No.");
    if GrEmplAppl.Find('-') then
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.CommApplPriority1No,Rec."No.");
    GrEmplAppl.SetRange(GrEmplAppl.CommApplPriority1LineNo,Rec."Line No.");
    if GrEmplAppl.Find('-') then
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.CommApplPriority2No,Rec."No.");
    GrEmplAppl.SetRange(GrEmplAppl.CommApplPriority2LineNo,Rec."Line No.");
    if GrEmplAppl.Find('-') then
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.CommApplPriority3No,Rec."No.");
    GrEmplAppl.SetRange(GrEmplAppl.CommApplPriority3LineNo,Rec."Line No.");
    if GrEmplAppl.Find('-') then
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.CurrentTendencyAssLevelNo,Rec."No.");
    GrEmplAppl.SetRange(GrEmplAppl.CurrentTendencyAssLevelLineNo,Rec."Line No.");
    if GrEmplAppl.Find('-') then
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");

    GrEmplApplLine.Reset;
    GrEmplApplLine.SetRange(GrEmplApplLine.ActionNo,Rec."No.");
    GrEmplApplLine.SetRange(GrEmplApplLine.ActionLineNo,Rec."Line No.");
    if GrEmplApplLine.Find('-') then
      Error(TgError002,GrEmplApplLine.TableCaption,GrEmplApplLine."Employee No.",GrEmplApplLine."Application Line No.");
    GrEmplApplLine.Reset;
    GrEmplApplLine.SetRange(GrEmplApplLine.TechnicalCommunicationNo,Rec."No.");
    GrEmplApplLine.SetRange(GrEmplApplLine.TechnicalCommunicationLineNo,Rec."Line No.");
    if GrEmplApplLine.Find('-') then
      Error(TgError002,GrEmplApplLine.TableCaption,GrEmplApplLine."Employee No.",GrEmplApplLine."Application Line No.");

    GrJobDescr.Reset;
    GrJobDescr.SetRange(GrJobDescr."No.",Rec."No.");
    GrJobDescr.SetRange(GrJobDescr."Line No.",Rec."Line No.");
    if GrJobDescr.Find('-') then begin
      GrJobDescr.Delete;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..145
    #152..421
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
        if (GrUserLineTM.PageProperties = GrUserLineTM.PageProperties::read) or
           (GrUserLineTM.PageProperties = GrUserLineTM.PageProperties::blocked) then begin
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
        if (GrUserLineTM.PageProperties = GrUserLineTM.PageProperties::read) or
           (GrUserLineTM.PageProperties = GrUserLineTM.PageProperties::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);

    if (Rec.PropertyType = Rec.PropertyType::Job) and (Rec.JobType = Rec.JobType::"Job Description") then begin
      GrJobDescr.Reset;
      GrJobDescr.SetRange(GrJobDescr."No.",Rec."No.");
      GrJobDescr.SetRange(GrJobDescr."Line No.",Rec."Line No.");
      if not GrJobDescr.Find('-') then begin
        GrJobDescr.Reset;
        GrJobDescr.Init;
        GrJobDescr."No." := Rec."No.";
        GrJobDescr."Line No." := Rec."Line No.";
        GrJobDescr.Insert;
      end;
      GrJobDescr.Description := Rec.PropertyDescription;
      GrJobDescr.Description2 := Rec.PropertyDescription2;
      GrJobDescr.JobGroup := Rec.JobDescrJobGroup;
      GrJobDescr.RefJobGroupNo := Rec.JobDescrRefJobGroupNo;
      GrJobDescr.RefJobGroupLineNo := Rec.JobDescrRefJobGroupLineNo;
      GrJobDescr.DimensionCode := Rec.PropertyDimensionCode;
      GrJobDescr.DimensionValue := Rec.PropertyDimensionValue;
      GrJobDescr.DimensionFromDate := Rec.PropertyDimensionFromDate;
      GrJobDescr.DimensionToDate := Rec.PropertyDimensionToDate;
      GrJobDescr.Modify;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..37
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
        if (GrUserLineTM.PageProperties = GrUserLineTM.PageProperties::read) or
           (GrUserLineTM.PageProperties = GrUserLineTM.PageProperties::blocked) then begin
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

