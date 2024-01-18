tableextension 50299 HIStableextension50299 extends "Employee/T"
{
    fields
    {
        modify(Sex)
        {
            OptionCaption = ' ,female,male,diverse';

            //Unsupported feature: Property Modification (OptionString) on "Sex(Field 15)".

        }

        //Unsupported feature: Property Modification (Data type) on ""No. Series"(Field 16)".

        modify("Dynamic Agreed Vacation")
        {
            Caption = 'Dynamic Agreed Vacation';
        }
        modify("Std. Vac. Entitlem. Days")
        {
            Caption = 'Std. Vac. Entitlem. Days';
        }
        modify("Std.Vac.Days Car.Fwd.Prev.Y.")
        {
            Caption = 'Std.Vac.Days Car.Fwd.Prev.Y.';
        }
        modify("Standard Vac. Days taken")
        {
            Caption = 'Standard Vac. Days taken';
        }
        modify("Standard Vac. Days planned")
        {
            Caption = 'Standard Vac. Days planned';
        }
        modify("Standard Vac. Entitlement Hrs.")
        {
            Caption = 'Standard Vac. Entitlement Hrs.';
        }
        modify("Std. Vac.Car.Fwd.Prev.Y.(H)")
        {
            Caption = 'Std. Vac.Car.Fwd.Prev.Y.(H)';
        }
        modify("Standard Vac. Hours taken")
        {
            Caption = 'Standard Vac. Hours taken';
        }
        modify("Standard Vac. Hours plan.")
        {
            Caption = 'Standard Vac. Hours plan.';
        }
        modify("User No. of Last Change")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("Summary of payroll data active")
        {

            //Unsupported feature: Property Modification (Name) on ""Summary of payroll data active"(Field 294)".

            Caption = 'Summary of payroll data Active';
        }

        //Unsupported feature: Property Modification (Data type) on ""Salespers./Purch. Code"(Field 9030)".


        //Unsupported feature: Property Modification (Data type) on ""Gen. Prod. Posting Group"(Field 9040)".


        //Unsupported feature: Property Deletion (Description) on ""Salespers./Purch. Code"(Field 9030)".

        field(200; HISHide; Boolean)
        {
            Caption = 'Hide';
        }
        field(250; "HISHandic.Car.Fwd.Prev.Y. Active"; Boolean)
        {
            Caption = 'Handic.Car.Fwd.Prev.Y. Active';
        }
        field(5160; HISRelationshipType; Option)
        {
            Caption = 'RelationshipType';
            OptionCaption = ' ,Marriage Partner,Brothers and Sisters,Child,Mother,Father,Others ';
            OptionMembers = " ","Marriage Partner","Brothers and Sisters",Child,Mother,Father,"Others ";
        }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if Rec."Leaving Date" = 0D then begin
      Error(TgError003);
    end;

    GrSetup.Get('1');
    if GrSetup."GE/Begin of Current Period" <> 0D then begin
      if Rec."Leaving Date" > GrSetup."GE/Begin of Current Period" then begin
        Error(TgError004);
      end;
    end;
    if UpperCase(UserId) <> '' then begin
      GrUserLine.Reset;
      GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
      if GrUserLine.Find('-') then begin
        if GrUserLine."EM/INA/Delete" then begin
          Error(TgError019);
        end;
      end;
    end;

    if (GrSetup."GE/Begin of Current Period" <> 0D) and (GrSetup."GE/End of Current Period" <> 0D) then begin
      Message(TgError017);
    end;
    if not Confirm(TgError008,false) then begin
      Error(TgError009);
    end;

    if Rec."No." <> '' then begin
      GrEmplFieldLine.Reset;
      GrEmplFieldLine.SetRange(GrEmplFieldLine."Stand-In No. 1",Rec."No.");
      if GrEmplFieldLine.Find('-') then
        Error(TgError001,GrEmplFieldLine.TableCaption,GrEmplFieldLine."Employee No.");
      GrEmplFieldLine.Reset;
      GrEmplFieldLine.SetRange(GrEmplFieldLine."Superior No. 1",Rec."No.");
      if GrEmplFieldLine.Find('-') then
        Error(TgError001,GrEmplFieldLine.TableCaption,GrEmplFieldLine."Employee No.");
    end;

    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployee = GrUserLineTM.PageEmployee::read) or
           (GrUserLineTM.PageEmployee = GrUserLineTM.PageEmployee::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrEmployee1.Reset;
    GrEmployee1.SetRange(GrEmployee1.ProcessResponsibleEmplNo,Rec."No.");
    if GrEmployee1.Find('-') then
      Error(TgError001,GrEmployee1.TableCaption,GrEmployee1."No.");
    GrEmployee1.Reset;
    GrEmployee1.SetRange(GrEmployee1.ContactPersEmergeEmplNo1,Rec."No.");
    if GrEmployee1.Find('-') then
      Error(TgError001,GrEmployee1.TableCaption,GrEmployee1."No.");
    GrEmployee1.Reset;
    GrEmployee1.SetRange(GrEmployee1.ContactPersEmergeEmplNo2,Rec."No.");
    if GrEmployee1.Find('-') then
      Error(TgError001,GrEmployee1.TableCaption,GrEmployee1."No.");

    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.AttachmentReferenceEmplNo,Rec."No.");
    if GrProperty.Find('-') then
      Error(TgError021,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.QualiInstructorEmplNoInt,Rec."No.");
    if GrProperty.Find('-') then
      Error(TgError021,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.WorkingProgSupervisorNo,Rec."No.");
    if GrProperty.Find('-') then
      Error(TgError021,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.WorkingProgStandInNo,Rec."No.");
    if GrProperty.Find('-') then
      Error(TgError021,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");

    GrJobCGPGroupLine.Reset;
    GrJobCGPGroupLine.SetRange(GrJobCGPGroupLine.MatchEmplNo,Rec."No.");
    if GrJobCGPGroupLine.Find('-') then
      Error(TgError021,GrJobCGPGroupLine.JobDescriptionNo,GrJobCGPGroupLine.JobDescriptionLineNo);

    GrJobPropGroupLine.Reset;
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.MatchEmplNo,Rec."No.");
    if GrJobPropGroupLine.Find('-') then
      Error(TgError021,GrJobPropGroupLine.JobDescriptionNo,GrJobPropGroupLine.JobDescriptionLineNo);

    GrCockControl.Reset;
    GrCockControl.SetRange(GrCockControl.Recipient1EmployeeNo,Rec."No.");
    if GrCockControl.Find('-') then
      Error(TgError001,GrCockControl.TableCaption,GrCockControl."No.");
    GrCockControl.Reset;
    GrCockControl.SetRange(GrCockControl.Recipient2EmployeeNo,Rec."No.");
    if GrCockControl.Find('-') then
      Error(TgError001,GrCockControl.TableCaption,GrCockControl."No.");

    GrCockMessage.Reset;
    GrCockMessage.SetRange(GrCockMessage.SenderEmployeeNo,Rec."No.");
    if GrCockMessage.Find('-') then
      Error(TgError021,GrCockMessage.TableCaption,GrCockMessage.SenderEmployeeNo,GrCockMessage.RecipientEmployeeNo);
    GrCockMessage.Reset;
    GrCockMessage.SetRange(GrCockMessage.RecipientEmployeeNo,Rec."No.");
    if GrCockMessage.Find('-') then
      Error(TgError021,GrCockMessage.TableCaption,GrCockMessage.SenderEmployeeNo,GrCockMessage.RecipientEmployeeNo);
    GrCockMessage.Reset;
    GrCockMessage.SetRange(GrCockMessage.ProcessingEmployeeNo,Rec."No.");
    if GrCockMessage.Find('-') then
      Error(TgError021,GrCockMessage.TableCaption,GrCockMessage.SenderEmployeeNo,GrCockMessage.RecipientEmployeeNo);

    GrCockRemEmpl.Reset;
    GrCockRemEmpl.SetRange(GrCockRemEmpl.ProcessingEmployeeNo,Rec."No.");
    if GrCockRemEmpl.Find('-') then
      Error(TgError021,GrCockRemEmpl.TableCaption,GrCockRemEmpl."Employee No.",GrCockRemEmpl."Line No.");
    GrCockRemEmpl.Reset;
    GrCockRemEmpl.SetRange(GrCockRemEmpl.Recipient1EmployeeNo,Rec."No.");
    if GrCockRemEmpl.Find('-') then
      Error(TgError021,GrCockRemEmpl.TableCaption,GrCockRemEmpl."Employee No.",GrCockRemEmpl."Line No.");
    GrCockRemEmpl.Reset;
    GrCockRemEmpl.SetRange(GrCockRemEmpl.Recipient2EmployeeNo,Rec."No.");
    if GrCockRemEmpl.Find('-') then
      Error(TgError021,GrCockRemEmpl.TableCaption,GrCockRemEmpl."Employee No.",GrCockRemEmpl."Line No.");

    GrCockRemProp.Reset;
    GrCockRemProp.SetRange(GrCockRemProp.ProcessingEmployeeNo,Rec."No.");
    if GrCockRemProp.Find('-') then
      Error(TgError021,GrCockRemProp.TableCaption,GrCockRemProp."Employee No.",GrCockRemProp."Line No.");
    GrCockRemProp.Reset;
    GrCockRemProp.SetRange(GrCockRemProp.Recipient1EmployeeNo,Rec."No.");
    if GrCockRemProp.Find('-') then
      Error(TgError021,GrCockRemProp.TableCaption,GrCockRemProp."Employee No.",GrCockRemProp."Line No.");
    GrCockRemProp.Reset;
    GrCockRemProp.SetRange(GrCockRemProp.Recipient2EmployeeNo,Rec."No.");
    if GrCockRemProp.Find('-') then
      Error(TgError021,GrCockRemProp.TableCaption,GrCockRemProp."Employee No.",GrCockRemProp."Line No.");

    GrCockRemEmplProp.Reset;
    GrCockRemEmplProp.SetRange(GrCockRemEmplProp.ProcessingEmployeeNo,Rec."No.");
    if GrCockRemEmplProp.Find('-') then
      Error(TgError021,GrCockRemEmplProp.TableCaption,GrCockRemEmplProp."Employee No.",GrCockRemEmplProp."Line No.");
    GrCockRemEmplProp.Reset;
    GrCockRemEmplProp.SetRange(GrCockRemEmplProp.Recipient1EmployeeNo,Rec."No.");
    if GrCockRemEmplProp.Find('-') then
      Error(TgError021,GrCockRemEmplProp.TableCaption,GrCockRemEmplProp."Employee No.",GrCockRemEmplProp."Line No.");
    GrCockRemEmplProp.Reset;
    GrCockRemEmplProp.SetRange(GrCockRemEmplProp.Recipient2EmployeeNo,Rec."No.");
    if GrCockRemEmplProp.Find('-') then
      Error(TgError021,GrCockRemEmplProp.TableCaption,GrCockRemEmplProp."Employee No.",GrCockRemEmplProp."Line No.");

    GrEmplGroupLine.Reset;
    GrEmplGroupLine.SetRange(GrEmplGroupLine.EmployeeNo,Rec."No.");
    if GrEmplGroupLine.Find('-') then
      Error(TgError021,GrEmplGroupLine.EmployeeGroupNo,GrEmplGroupLine.LineNo);

    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EmployeeNoRelated,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EquipPayEmplNoHandingOut,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EquipPayEmplNoApprove,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EquipPayEmplNoTakeBack,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.AwardEmployeeNo,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.JobProposedByEmplNo,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.JobPromotedByEmplNo,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.JobAcceptedBySupervisorEmplNo,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.JobAcceptedByJobHolderEmplNo,Rec."No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.EmployeeNoRelated,Rec."No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiInstructorEmplNoInt,Rec."No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplNo1,Rec."No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplNo2,Rec."No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplNo3,Rec."No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplNo4,Rec."No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.WorkingProgSupervisorNo,Rec."No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.WorkingProgStandInNo,Rec."No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");

    GrEmplCGPGroupLine.Reset;
    GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.AssessorEmplNo,Rec."No.");
    if GrEmplCGPGroupLine.Find('-') then
      Error(TgError021,GrEmplCGPGroupLine."Employee No.",GrEmplCGPGroupLine.CompGoalPotGroupNo);

    GrEmplPropGroupLine.Reset;
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.AssessorEmplNo,Rec."No.");
    if GrEmplPropGroupLine.Find('-') then
      Error(TgError021,GrEmplPropGroupLine."Employee No.",GrEmplPropGroupLine.PropertyGroupNo);

    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.FiledByEmplNo,Rec."No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError021,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");
    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.WitnessedByEmplNo1,Rec."No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError021,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");
    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.WitnessedByEmplNo2,Rec."No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError021,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");
    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.ReportedToEmplNo,Rec."No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");

    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.CorrespondProcessEmplNo,Rec."No.");
    if GrEmplAppl.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.CorrespondSignLeftEmplNo,Rec."No.");
    if GrEmplAppl.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.CorrespondSignRightEmplNo,Rec."No.");
    if GrEmplAppl.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.DeciderEngagementEmplNo,Rec."No.");
    if GrEmplAppl.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.DeciderRejectionEmplNo,Rec."No.");
    if GrEmplAppl.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");

    GrEmplApplLine.Reset;
    GrEmplApplLine.SetRange(GrEmplApplLine.SenderEmplNo,Rec."No.");
    if GrEmplApplLine.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplApplLine."Employee No.",GrEmplApplLine."Line No.");
    GrEmplApplLine.Reset;
    GrEmplApplLine.SetRange(GrEmplApplLine.RecipientEmplNo,Rec."No.");
    if GrEmplApplLine.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplApplLine."Employee No.",GrEmplApplLine."Line No.");

    GrEmplGroupLine.Reset;
    GrEmplGroupLine.SetRange(GrEmplGroupLine.EmployeeNo,Rec."No.");
    if GrEmplGroupLine.Find('-') then
      Error(TgError001,GrEmplGroupLine.TableCaption,GrEmplGroupLine.EmployeeNo);

    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.","No.");
    if GrEmplFieldLine.Find('-') then begin
      repeat
        GrEmplFieldLine.DeleteAll;
      until GrEmplFieldLine.Next = 0;
    end;

    GrTimePlan.Reset;
    GrTimePlan.SetRange(GrTimePlan."Employee No.","No.");
    if GrTimePlan.Find('-') then begin
      repeat
        GrTimePlan.DeleteAll;
      until GrTimePlan.Next = 0;
    end;

    GrATAppl.Reset;
    GrATAppl.SetRange(GrATAppl."Employee No.","No.");
    if GrATAppl.Find('-') then begin
      repeat
        GrATAppl.DeleteAll;
      until GrATAppl.Next = 0;
    end;

    GrTimeClock.Reset;
    GrTimeClock.SetRange(GrTimeClock."Employee No.","No.");
    if GrTimeClock.Find('-') then begin
      repeat
        GrTimeClock.DeleteAll;
      until GrTimeClock.Next = 0;
    end;

    GrTimeEntry.Reset;
    GrTimeEntry.SetRange(GrTimeEntry."Employee No.","No.");
    if GrTimeEntry.Find('-') then begin
      repeat
        GrTimeEntry.DeleteAll;
      until GrTimeEntry.Next = 0;
    end;

    GrPeriodEntry.Reset;
    GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.","No.");
    if GrPeriodEntry.Find('-') then begin
      repeat
        GrPeriodEntry.DeleteAll;
      until GrPeriodEntry.Next = 0;
    end;

    GrOrderEntry.Reset;
    GrOrderEntry.SetRange(GrOrderEntry."Employee No.","No.");
    if GrOrderEntry.Find('-') then begin
      repeat
        GrOrderEntry.DeleteAll;
      until GrOrderEntry.Next = 0;
    end;

    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl."Employee No.","No.");
    if GrEmplControl.Find('-') then begin
      repeat
        GrEmplControl.DeleteAll;
      until GrEmplControl.Next = 0;
    end;

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.","No.");
    if GrEmplControlAdditive.Find('-') then begin
      repeat
        GrEmplControlAdditive.DeleteAll;
      until GrEmplControlAdditive.Next = 0;
    end;

    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint."Employee No.","No.");
    if GrEmplComplaint.Find('-') then begin
      repeat
        GrEmplComplaint.DeleteAll;
      until GrEmplComplaint.Next = 0;
    end;

    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl."Employee No.","No.");
    if GrEmplAppl.Find('-') then begin
      repeat
        GrEmplAppl.DeleteAll;
      until GrEmplAppl.Next = 0;
    end;

    GrEmplApplLine.Reset;
    GrEmplApplLine.SetRange(GrEmplApplLine."Employee No.","No.");
    if GrEmplApplLine.Find('-') then begin
      repeat
        GrEmplApplLine.DeleteAll;
      until GrEmplApplLine.Next = 0;
    end;

    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss."Employee No.","No.");
    if GrEmplAss.Find('-') then begin
      repeat
        GrEmplAss.DeleteAll;
      until GrEmplAss.Next = 0;
    end;

    GrEmplCGPGroup.Reset;
    GrEmplCGPGroup.SetRange(GrEmplCGPGroup."Employee No.","No.");
    if GrEmplCGPGroup.Find('-') then begin
      repeat
        GrEmplCGPGroup.DeleteAll;
      until GrEmplCGPGroup.Next = 0;
    end;

    GrEmplCGPGroupLine.Reset;
    GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine."Employee No.","No.");
    if GrEmplCGPGroupLine.Find('-') then begin
      repeat
        GrEmplCGPGroupLine.DeleteAll;
      until GrEmplCGPGroupLine.Next = 0;
    end;

    GrEmplPropGroup.Reset;
    GrEmplPropGroup.SetRange(GrEmplPropGroup."Employee No.","No.");
    if GrEmplPropGroup.Find('-') then begin
      repeat
        GrEmplPropGroup.DeleteAll;
      until GrEmplPropGroup.Next = 0;
    end;

    GrEmplPropGroupLine.Reset;
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine."Employee No.","No.");
    if GrEmplPropGroupLine.Find('-') then begin
      repeat
        GrEmplPropGroupLine.DeleteAll;
      until GrEmplPropGroupLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..6
      if Rec."Leaving Date" >= GrSetup."GE/Begin of Current Period" then begin
    #8..10
    #20..38
    #50..82
      Error(TgError021,GrJobCGPGroupLine.TableCaption,GrJobCGPGroupLine.JobDescriptionNo,GrJobCGPGroupLine.JobDescriptionLineNo);
    #84..87
      Error(TgError021,GrJobPropGroupLine.TableCaption,GrJobPropGroupLine.JobDescriptionNo,GrJobPropGroupLine.JobDescriptionLineNo);
    #111..115
    #124..128
    #137..141
    #150..153
      Error(TgError021,GrEmplGroupLine.TableCaption,GrEmplGroupLine.EmployeeGroupNo,GrEmplGroupLine.LineNo);
    #155..228
      Error(TgError021,GrEmplCGPGroupLine.TableCaption,GrEmplCGPGroupLine."Employee No.",GrEmplCGPGroupLine.CompGoalPotGroupNo);
    #230..233
      Error(TgError021,GrEmplPropGroupLine.TableCaption,GrEmplPropGroupLine."Employee No.",GrEmplPropGroupLine.PropertyGroupNo);
    #235..250
      Error(TgError021,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");
    #252..255
      Error(TgError021,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    #257..259
      Error(TgError021,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    #261..263
      Error(TgError021,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    #265..267
      Error(TgError021,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    #269..271
      Error(TgError021,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    #273..276
      Error(TgError021,GrEmplApplLine.TableCaption,GrEmplApplLine."Employee No.",GrEmplApplLine."Line No.");
    #278..280
      Error(TgError021,GrEmplApplLine.TableCaption,GrEmplApplLine."Employee No.",GrEmplApplLine."Line No.");
    #282..287
    GrEmplGroupLine8.Reset;
    GrEmplGroupLine8.SetRange(GrEmplGroupLine8."Employee No.",Rec."No.");
    if GrEmplGroupLine8.Find('-') then
      Error(TgError001,GrEmplGroupLine8.TableCaption,GrEmplGroupLine8."Employee No.");

    GrEmplDimLine.Reset;
    GrEmplDimLine.SetRange(GrEmplDimLine."Employee No.",Rec."No.");
    if GrEmplDimLine.Find('-') then
      Error(TgError001,GrEmplDimLine.TableCaption,GrEmplDimLine."Employee No.");

    #288..290
      GrEmplFieldLine.DeleteAll;
    #294..298
      GrTimePlan.DeleteAll;
    #302..306
      GrATAppl.DeleteAll;
    #310..314
      GrTimeClock.DeleteAll;
    #318..322
      GrTimeEntry.DeleteAll;
    #326..330
      GrPeriodEntry.DeleteAll;
    #334..338
      GrOrderEntry.DeleteAll;
    #342..346
      GrEmplControl.DeleteAll;
    #350..354
      GrEmplControlAdditive.DeleteAll;
    #358..362
      GrEmplComplaint.DeleteAll;
    #366..370
      GrEmplAppl.DeleteAll;
    #374..378
      GrEmplApplLine.DeleteAll;
    #382..386
      GrEmplAss.DeleteAll;
    #390..394
      GrEmplCGPGroup.DeleteAll;
    #398..402
      GrEmplCGPGroupLine.DeleteAll;
    #406..410
      GrEmplPropGroup.DeleteAll;
    #414..418
      GrEmplPropGroupLine.DeleteAll;
    end;
    */
    //end;


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLine.Reset;
      GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
      if GrUserLine.Find('-') then begin
        if GrUserLine."EM/INA/Save" then begin
          Error(TgError999);
        end;
      end;
      FilterGroup(4);
      Reset;
    end;

    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployee = GrUserLineTM.PageEmployee::read) or
           (GrUserLineTM.PageEmployee = GrUserLineTM.PageEmployee::blocked) then begin
          Error(TgError999);
        end;
      end;
      FilterGroup(4);
      Reset;
    end;

    if "No." = '' then begin
      GrSetup.Get('1');
      GrSetup.TestField(GrSetup."GE/Employee Number Series");
      GuNoSeriesAdmin.InitSeries(GrSetup."GE/Employee Number Series",xRec."No. Series",0D,"No.","No. Series");
    end;
    GrUserLine.Reset;
    GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
    if GrUserLine.Find('-') then begin
      if GrUserLine."Def. Department Insert" <> '' then begin
        "Department No." := GrUserLine."Def. Department Insert";
      end;
      if GrUserLine."Def. Division Insert" <> '' then begin
        "Division No." := GrUserLine."Def. Division Insert";
      end;
      if GrUserLine."Def. Activity Insert" <> '' then begin
        "Activity No." := GrUserLine."Def. Activity Insert";
      end;
      if GrUserLine."Def. Company Insert" <> '' then begin
        "Company No." := GrUserLine."Def. Company Insert";
      end;
      if GrUserLine."Def. Pay Group Insert" <> '' then begin
        "Pay Group No." := GrUserLine."Def. Pay Group Insert";
      end;
      if GrUserLine."Def. Group No. 1 Insert" <> '' then begin
        "Group No. 1" := GrUserLine."Def. Group No. 1 Insert";
      end;
      if GrUserLine."Def. Group No. 2 Insert" <> '' then begin
        "Group No. 2" := GrUserLine."Def. Group No. 2 Insert";
      end;
      if GrUserLine."Def. Group No. 3 Insert" <> '' then begin
        "Group No. 3" := GrUserLine."Def. Group No. 3 Insert";
      end;
      if GrUserLine."Def. Time Object Insert" <> '' then begin
        "Time Object No." := GrUserLine."Def. Time Object Insert";
      end;
    end;

    RecordDateInsert := Today;
    RecordTimeInsert := Time;
    RecordUserNoInsert := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #26..62
    Rec.RecordDateInsert := Today;
    Rec.RecordTimeInsert := Time;
    Rec.RecordUserNoInsert := UpperCase(UserId);
    */
    //end;


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    FilterGroup(4);
    if UpperCase(UserId) <> '' then begin
      GtDynFilter := '';
      GrUserLine.Reset;
      GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
      if GrUserLine.Find('-') then begin
        GtDynFilter := '';
        if (GrUserLine."Org-Value from 1" <> '') and (GrUserLine."Org-Value to 1" <> '') then begin
          if GrUserLine."Org-Form NOT 1" then begin
            GtDynFilter := '<' + GrUserLine."Org-Value from 1" + '|' + '>' + GrUserLine."Org-Value to 1";
          end else begin
            GtDynFilter := GrUserLine."Org-Value from 1" + '..' + GrUserLine."Org-Value to 1";
          end;
        end else begin
          if GrUserLine."Org-Group No. 1" <> '' then begin
            GrOrgGrLine.Reset;
            GrOrgGrLine.SetRange(GrOrgGrLine."Organization Group No.",GrUserLine."Org-Group No. 1");
            if GrOrgGrLine.Find('-') then begin
              repeat
                if GrOrgGrLine."Organization Value" <> '' then begin
                  if GrUserLine."Org-Form NOT 1" then begin
                    if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                      if GtDynFilter = '' then begin
                        GtDynFilter := '<>' + GrOrgGrLine."Organization Value";
                      end else begin
                        GtDynFilter := GtDynFilter + '&<>' + GrOrgGrLine."Organization Value";
                      end;
                    end;
                  end else begin
                    if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                      if GtDynFilter = '' then begin
                        GtDynFilter := GrOrgGrLine."Organization Value";
                      end else begin
                        GtDynFilter := GtDynFilter + '|' + GrOrgGrLine."Organization Value";
                      end;
                    end;
                  end;
                end;
              until GrOrgGrLine.Next = 0;
            end;
          end;
        end;
        if GtDynFilter <> '' then begin
          case GrUserLine."Org-Form 1" of
            GrUserLine."Org-Form 1"::Employee:
              begin
                SetFilter("No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::Department:
              begin
                SetFilter("Department No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::Division:
              begin
                SetFilter("Division No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::Activity:
              begin
                SetFilter("Activity No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::Company:
              begin
                SetFilter("Company No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::"Pay Group":
              begin
                SetFilter("Pay Group No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::"Group 1":
              begin
                SetFilter("Group No. 1",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::"Group 2":
              begin
                SetFilter("Group No. 2",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::"Group 3":
              begin
                SetFilter("Group No. 3",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::"Time Object":
              begin
                SetFilter("Time Object No.",GtDynFilter);
              end;
          end;
        end;
        GtDynFilter := '';
        if (GrUserLine."Org-Value from 2" <> '') and (GrUserLine."Org-Value to 2" <> '') then begin
          if GrUserLine."Org-Form NOT 2" then begin
            GtDynFilter := '<' + GrUserLine."Org-Value from 2" + '|' + '>' + GrUserLine."Org-Value to 2";
          end else begin
            GtDynFilter := GrUserLine."Org-Value from 2" + '..' + GrUserLine."Org-Value to 2";
          end;
        end else begin
          if GrUserLine."Org-Group No. 2" <> '' then begin
            GrOrgGrLine.Reset;
            GrOrgGrLine.SetRange(GrOrgGrLine."Organization Group No.",GrUserLine."Org-Group No. 2");
            if GrOrgGrLine.Find('-') then begin
              repeat
                if GrOrgGrLine."Organization Value" <> '' then begin
                  if GrUserLine."Org-Form NOT 2" then begin
                    if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                      if GtDynFilter = '' then begin
                        GtDynFilter := '<>' + GrOrgGrLine."Organization Value";
                      end else begin
                        GtDynFilter := GtDynFilter + '&<>' + GrOrgGrLine."Organization Value";
                      end;
                    end;
                  end else begin
                    if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                      if GtDynFilter = '' then begin
                        GtDynFilter := GrOrgGrLine."Organization Value";
                      end else begin
                        GtDynFilter := GtDynFilter + '|' + GrOrgGrLine."Organization Value";
                      end;
                    end;
                  end;
                end;
              until GrOrgGrLine.Next = 0;
            end;
          end;
        end;
        if GtDynFilter <> '' then begin
          case GrUserLine."Org-Form 2" of
            GrUserLine."Org-Form 2"::Employee:
              begin
                SetFilter("No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::Department:
              begin
                SetFilter("Department No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::Division:
              begin
                SetFilter("Division No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::Activity:
              begin
                SetFilter("Activity No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::Company:
              begin
                SetFilter("Company No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::"Pay Group":
              begin
                SetFilter("Pay Group No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::"Group 1":
              begin
                SetFilter("Group No. 1",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::"Group 2":
              begin
                SetFilter("Group No. 2",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::"Group 3":
              begin
                SetFilter("Group No. 3",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::"Time Object":
              begin
                SetFilter("Time Object No.",GtDynFilter);
              end;
          end;
        end;
      end;
    end;
    FilterGroup(0);

    GrSetup.Get('1');
    if "Begin of Plan Continuation" = 0D then
      "Begin of Plan Continuation" := GrSetup."GE/Begin of Current Period";

    if ("Division No." <> xRec."Division No.") and (xRec."Division No." <> '') then begin
      GrATAppl.Reset;
      GrATAppl.SetRange(GrATAppl."Employee No.","No.");
      if GrATAppl.Find('-') then begin
        repeat
          GrATAppl."Division No." := "Division No.";
          GrATAppl.Modify;
        until GrATAppl.Next = 0;
      end;
    end;

    if GrSetup2."GE/Vacation/Weeks" > 0 then begin
      if "Vacation/Weeks" > 0 then begin
        if GrTimeObj.Get("Time Object No.") then begin
          "Standard Vac. Entitlement Hrs." := "Vacation/Weeks" * GrTimeObj."Target Time per Week";
        end;
      end;
      if ("Standard Vac. Entitlement Hrs." <> xRec."Standard Vac. Entitlement Hrs.") or
         ("Employment Date" <> xRec."Employment Date") or
         ("Leaving Date" <> xRec."Leaving Date") then begin
        if GrSetup2."GE/Vacation Aliquotation" then begin
          GuStdServices.CalculateAliquotInOutAbs(Rec);
        end;
      end;
    end;

    GuStdServices.ReadYear(Rec,LdBegActYear,LdEndActYear);
    if LdEndActYear >= Today then begin
      SetRange("Vacation Taken - Filter",LdBegActYear,Today);
    end else begin
      SetRange("Vacation Taken - Filter",LdBegActYear,LdEndActYear);
    end;
    SetRange("Vacation Planned - Filter",LdBegActYear,LdEndActYear);
    if not GrSetup."GE/Separated Handic. Vac." then begin
      CalcFields("Standard Vac. Days taken");
      CalcFields("Handic. Vac. 1 Days taken");
      CalcFields("Special Vac. 2 Days taken");
      CalcFields("Special Vac. 3 Days taken");
      CalcFields("Adaptation Vacation Days");
      "Rem. Vac. Days taken" := "Std. Vac. Entitlem. Days" +
        "Handic. Vac. Entitlem. Days" +
        "Vacation Payed Days" +
        "Spec. Vac.3 Entitlem. Days" +
        "Std.Vac.Days Car.Fwd.Prev.Y." +
        "Handic. Vac.1 Days Car. Fwd." +
        "Vacation Expired Days" +
        "Adaptation Vacation Days" +
        "Vacation Add. Limited Days" -
        "Standard Vac. Days taken" -
        "Handic. Vac. 1 Days taken" -
        "Special Vac. 2 Days taken" -
        "Special Vac. 3 Days taken";
      CalcFields("Standard Vac. Days planned");
      CalcFields("Handic. Vac. 1 Days planned");
      CalcFields("Special Vac. 2 Days planned");
      CalcFields("Special Vac. 3 Days planned");
      "Rem. Vac. Days planned" := "Std. Vac. Entitlem. Days" +
        "Handic. Vac. Entitlem. Days" +
        "Vacation Payed Days" +
        "Spec. Vac.3 Entitlem. Days" +
        "Std.Vac.Days Car.Fwd.Prev.Y." +
        "Handic. Vac.1 Days Car. Fwd." +
        "Vacation Expired Days" +
        "Adaptation Vacation Days" +
        "Vacation Add. Limited Days" -
        "Standard Vac. Days planned" -
        "Handic. Vac. 1 Days planned" -
        "Special Vac. 2 Days planned" -
        "Special Vac. 3 Days planned";
      CalcFields("Standard Vac. Hours taken");
      CalcFields("Adaptation Vacation Hours");
      "Rem. Vac. Hours taken" := "Standard Vac. Entitlement Hrs." +
        "Handic. Vac.1 Entitlement Hrs." +
        "Special Vac.2 Entitlement (H)" +
        "Adaptation Vacation Hours" +
        "Std. Vac.Car.Fwd.Prev.Y.(H)" +
        "Handic. Vac.1 Hours Car. Fwd." +
        "Spec. Vac.2 Hours Car. Fwd." -
        "Standard Vac. Hours taken";
      CalcFields("Standard Vac. Hours plan.");
      "Rem. Vac. Hrs. Planned" := "Standard Vac. Entitlement Hrs." +
        "Handic. Vac.1 Entitlement Hrs." +
        "Special Vac.2 Entitlement (H)" +
        "Adaptation Vacation Hours" +
        "Std. Vac.Car.Fwd.Prev.Y.(H)" +
        "Handic. Vac.1 Hours Car. Fwd." +
        "Spec. Vac.2 Hours Car. Fwd." -
        "Standard Vac. Hours plan.";
    end else begin
      CalcFields("Standard Vac. Days taken");
      CalcFields("Special Vac. 2 Days taken");
      CalcFields("Special Vac. 3 Days taken");
      CalcFields("Adaptation Vacation Days");
      "Rem. Vac. Days taken" := "Std. Vac. Entitlem. Days" +
        "Vacation Payed Days" +
        "Spec. Vac.3 Entitlem. Days" +
        "Std.Vac.Days Car.Fwd.Prev.Y." +
        "Vacation Expired Days" +
        "Adaptation Vacation Days" +
        "Vacation Add. Limited Days" -
        "Standard Vac. Days taken" -
        "Special Vac. 2 Days taken" -
        "Special Vac. 3 Days taken";
      CalcFields("Standard Vac. Days planned");
      CalcFields("Special Vac. 2 Days planned");
      CalcFields("Special Vac. 3 Days planned");
      "Rem. Vac. Days planned" := "Std. Vac. Entitlem. Days" +
        "Vacation Payed Days" +
        "Spec. Vac.3 Entitlem. Days" +
        "Std.Vac.Days Car.Fwd.Prev.Y." +
        "Vacation Expired Days" +
        "Adaptation Vacation Days" +
        "Vacation Add. Limited Days" -
        "Standard Vac. Days planned" -
        "Special Vac. 2 Days planned" -
        "Special Vac. 3 Days planned";
      CalcFields("Standard Vac. Hours taken");
      CalcFields("Adaptation Vacation Hours");
      "Rem. Vac. Hours taken" := "Standard Vac. Entitlement Hrs." +
        "Special Vac.2 Entitlement (H)" +
        "Adaptation Vacation Hours" +
        "Std. Vac.Car.Fwd.Prev.Y.(H)" +
        "Spec. Vac.2 Hours Car. Fwd." -
        "Standard Vac. Hours taken";
      CalcFields("Standard Vac. Hours plan.");
      "Rem. Vac. Hrs. Planned" := "Standard Vac. Entitlement Hrs." +
        "Special Vac.2 Entitlement (H)" +
        "Adaptation Vacation Hours" +
        "Std. Vac.Car.Fwd.Prev.Y.(H)" +
        "Spec. Vac.2 Hours Car. Fwd." -
        "Standard Vac. Hours plan.";
    end;
    if GrSetup."GE/Handic. Rem. Vacation" then begin
      CalcFields("Handic. Vac. 1 Days taken");
      "Rem. Handic. Vac. Days taken" := "Handic. Vac. Entitlem. Days" +
        "Handic. Vac.1 Days Car. Fwd." -
        "Handic. Vac. 1 Days taken";
      CalcFields("Handic. Vac. 1 Days planned");
      "Rem. Handic. Vac. Days planned" := "Handic. Vac. Entitlem. Days" +
        "Handic. Vac.1 Days Car. Fwd." -
        "Handic. Vac. 1 Days planned";
    end;

    "Date of Last Change" := Today;
    "Time of Last Change" := Time;
    "User No. of Last Change" := UpperCase(UserId);

    if "No." <> xRec."No." then begin
      SyncResourceModule := true;
    end;
    if "ID No." <> xRec."ID No." then begin
      SyncResourceModule := true;
    end;
    if "Search Item" <> xRec."Search Item" then begin
      SyncResourceModule := true;
    end;
    if Name <> xRec.Name then begin
      SyncResourceModule := true;
    end;
    if "Last Name" <> xRec."Last Name" then begin
      SyncResourceModule := true;
    end;
    if "First Name" <> xRec."First Name" then begin
      SyncResourceModule := true;
    end;
    if Street <> xRec.Street then begin
      SyncResourceModule := true;
    end;
    if "Post Code" <> xRec."Post Code" then begin
      SyncResourceModule := true;
    end;
    if City <> xRec.City then begin
      SyncResourceModule := true;
    end;
    if "Company Phone No." <> xRec."Company Phone No." then begin
      SyncResourceModule := true;
    end;
    if "Private Phone No." <> xRec."Private Phone No." then begin
      SyncResourceModule := true;
    end;
    if Fax <> xRec.Fax then begin
      SyncResourceModule := true;
    end;
    if "E-Mail" <> xRec."E-Mail" then begin
      SyncResourceModule := true;
    end;
    if Homepage <> xRec.Homepage then begin
      SyncResourceModule := true;
    end;
    if Sex <> xRec.Sex then begin
      SyncResourceModule := true;
    end;
    if "Employee No. - Payroll" <> xRec."Employee No. - Payroll" then begin
      SyncResourceModule := true;
    end;
    if "Employee No. - Resource" <> xRec."Employee No. - Resource" then begin
      SyncResourceModule := true;
    end;
    if "Date of Birth" <> xRec."Date of Birth" then begin
      SyncResourceModule := true;
    end;
    if "Employment Date" <> xRec."Employment Date" then begin
      SyncResourceModule := true;
    end;
    if "Leaving Date" <> xRec."Leaving Date" then begin
      SyncResourceModule := true;
    end;
    if "Fixed-term Contract until" <> xRec."Fixed-term Contract until" then begin
      SyncResourceModule := true;
    end;
    if "Medical Checkup" <> xRec."Medical Checkup" then begin
      SyncResourceModule := true;
    end;
    if "Begin Time of Probation" <> xRec."Begin Time of Probation" then begin
      SyncResourceModule := true;
    end;
    if "End Time of Probation" <> xRec."End Time of Probation" then begin
      SyncResourceModule := true;
    end;
    if "Begin Work Permit" <> xRec."Begin Work Permit" then begin
      SyncResourceModule := true;
    end;
    if "End Work Permit" <> xRec."End Work Permit" then begin
      SyncResourceModule := true;
    end;
    if "Contract No. - Payroll" <> xRec."Contract No. - Payroll" then begin
      SyncResourceModule := true;
    end;
    if "Department No." <> xRec."Department No." then begin
      SyncResourceModule := true;
    end;
    if "Division No." <> xRec."Division No." then begin
      SyncResourceModule := true;
    end;
    if "Activity No." <> xRec."Activity No." then begin
      SyncResourceModule := true;
    end;
    if "Company No." <> xRec."Company No." then begin
      SyncResourceModule := true;
    end;
    if "Pay Group No." <> xRec."Pay Group No." then begin
      SyncResourceModule := true;
    end;
    if "State No." <> xRec."State No." then begin
      SyncResourceModule := true;
    end;
    if "Group No. 1" <> xRec."Group No. 1" then begin
      SyncResourceModule := true;
    end;
    if "Group No. 2" <> xRec."Group No. 2" then begin
      SyncResourceModule := true;
    end;
    if "Group No. 3" <> xRec."Group No. 3" then begin
      SyncResourceModule := true;
    end;
    if "Time Object No." <> xRec."Time Object No." then begin
      SyncResourceModule := true;
    end;
    if "Employee User ID" <> xRec."Employee User ID" then begin
      SyncResourceModule := true;
    end;
    if "Std. Vac. Entitlem. Days" <> xRec."Std. Vac. Entitlem. Days" then begin
      SyncResourceModule := true;
    end;
    if "Handic. Vac. Entitlem. Days" <> xRec."Handic. Vac. Entitlem. Days" then begin
      SyncResourceModule := true;
    end;
    if "Vacation Payed Days" <> xRec."Vacation Payed Days" then begin
      SyncResourceModule := true;
    end;
    if "Spec. Vac.3 Entitlem. Days" <> xRec."Spec. Vac.3 Entitlem. Days" then begin
      SyncResourceModule := true;
    end;
    if "Std.Vac.Days Car.Fwd.Prev.Y." <> xRec."Std.Vac.Days Car.Fwd.Prev.Y." then begin
      SyncResourceModule := true;
    end;
    if "Handic. Vac.1 Days Car. Fwd." <> xRec."Handic. Vac.1 Days Car. Fwd." then begin
      SyncResourceModule := true;
    end;
    if "Vacation Expired Days" <> xRec."Vacation Expired Days" then begin
      SyncResourceModule := true;
    end;
    if "Vacation Add. Limited Days" <> xRec."Vacation Add. Limited Days" then begin
      SyncResourceModule := true;
    end;
    if "Standard Vac. Entitlement Hrs." <> xRec."Standard Vac. Entitlement Hrs." then begin
      SyncResourceModule := true;
    end;
    if "Handic. Vac.1 Entitlement Hrs." <> xRec."Handic. Vac.1 Entitlement Hrs." then begin
      SyncResourceModule := true;
    end;
    if "Special Vac.2 Entitlement (H)" <> xRec."Special Vac.2 Entitlement (H)" then begin
      SyncResourceModule := true;
    end;
    if "Std. Vac.Car.Fwd.Prev.Y.(H)" <> xRec."Std. Vac.Car.Fwd.Prev.Y.(H)" then begin
      SyncResourceModule := true;
    end;
    if "Handic. Vac.1 Hours Car. Fwd." <> xRec."Handic. Vac.1 Hours Car. Fwd." then begin
      SyncResourceModule := true;
    end;
    if "Spec. Vac.2 Hours Car. Fwd." <> xRec."Spec. Vac.2 Hours Car. Fwd." then begin
      SyncResourceModule := true;
    end;
    if PrivateMobilePhoneNo <> xRec.PrivateMobilePhoneNo then begin
      SyncResourceModule := true;
    end;
    if "c/o" <> xRec."c/o" then begin
      SyncResourceModule := true;
    end;
    if "Unique-ID Badge" <> xRec."Unique-ID Badge" then begin
      SyncResourceModule := true;
    end;
    if "Contract Percent" <> xRec."Contract Percent" then begin
      SyncResourceModule := true;
    end;
    if "Alternative ID No." <> xRec."Alternative ID No." then begin
      SyncResourceModule := true;
    end;
    if ShortSign <> xRec.ShortSign then begin
      SyncResourceModule := true;
    end;
    if Initials <> xRec.Initials then begin
      SyncResourceModule := true;
    end;
    if County <> xRec.County then begin
      SyncResourceModule := true;
    end;
    if CountryRegionCode <> xRec.CountryRegionCode then begin
      SyncResourceModule := true;
    end;
    if LanguageCode <> xRec.LanguageCode then begin
      SyncResourceModule := true;
    end;
    if NationalityCode <> xRec.NationalityCode then begin
      SyncResourceModule := true;
    end;
    if CompanyPhoneNoExtension <> xRec.CompanyPhoneNoExtension then begin
      SyncResourceModule := true;
    end;
    if CompanyMobilePhoneNo <> xRec.CompanyMobilePhoneNo then begin
      SyncResourceModule := true;
    end;
    if OfficeRoom <> xRec.OfficeRoom then begin
      SyncResourceModule := true;
    end;
    if CountryOfBirthCode <> xRec.CountryOfBirthCode then begin
      SyncResourceModule := true;
    end;
    if PlaceOfBirth <> xRec.PlaceOfBirth then begin
      SyncResourceModule := true;
    end;
    if NameOfBirth <> xRec.NameOfBirth then begin
      SyncResourceModule := true;
    end;
    if SocialSecurityNumber <> xRec.SocialSecurityNumber then begin
      SyncResourceModule := true;
    end;
    if BeginRetirementExpected <> xRec.BeginRetirementExpected then begin
      SyncResourceModule := true;
    end;
    if SeniorityDate <> xRec.SeniorityDate then begin
      SyncResourceModule := true;
    end;
    if CommitteeElectionAccepted <> xRec.CommitteeElectionAccepted then begin
      SyncResourceModule := true;
    end;
    if ProcessResponsibleEmplNo <> xRec.ProcessResponsibleEmplNo then begin
      SyncResourceModule := true;
    end;
    if ResidencePermit <> xRec.ResidencePermit then begin
      SyncResourceModule := true;
    end;
    if BeginResidencePermit <> xRec.BeginResidencePermit then begin
      SyncResourceModule := true;
    end;
    if EndResidencePermit <> xRec.EndResidencePermit then begin
      SyncResourceModule := true;
    end;
    if ResidencePermitExposed <> xRec.ResidencePermitExposed then begin
      SyncResourceModule := true;
    end;
    if WorkPermit <> xRec.WorkPermit then begin
      SyncResourceModule := true;
    end;
    if WorkPermitExposed <> xRec.WorkPermitExposed then begin
      SyncResourceModule := true;
    end;
    if ContactPersEmergeEmplNo1 <> xRec.ContactPersEmergeEmplNo1 then begin
      SyncResourceModule := true;
    end;
    if ContactPersEmergeEmplNo2 <> xRec.ContactPersEmergeEmplNo2 then begin
      SyncResourceModule := true;
    end;
    if DenominationNo <> xRec.DenominationNo then begin
      SyncResourceModule := true;
    end;
    if DenominationLineNo <> xRec.DenominationLineNo then begin
      SyncResourceModule := true;
    end;
    if PrivateEMail <> xRec.PrivateEMail then begin
      SyncResourceModule := true;
    end;
    if PrivateHomepage <> xRec.PrivateHomepage then begin
      SyncResourceModule := true;
    end;
    if FamilyStatus <> xRec.FamilyStatus then begin
      SyncResourceModule := true;
    end;
    if NumberOfChildren <> xRec.NumberOfChildren then begin
      SyncResourceModule := true;
    end;
    if PayScaleAgreement <> xRec.PayScaleAgreement then begin
      SyncResourceModule := true;
    end;
    if SalaryGroup <> xRec.SalaryGroup then begin
      SyncResourceModule := true;
    end;
    if CareerGroup <> xRec.CareerGroup then begin
      SyncResourceModule := true;
    end;
    if NumberOfContracts <> xRec.NumberOfContracts then begin
      SyncResourceModule := true;
    end;
    if Executive <> xRec.Executive then begin
      SyncResourceModule := true;
    end;
    if ReadyForRelocation <> xRec.ReadyForRelocation then begin
      SyncResourceModule := true;
    end;
    if FavoredLocation <> xRec.FavoredLocation then begin
      SyncResourceModule := true;
    end;
    if RiscOfLoss <> xRec.RiscOfLoss then begin
      SyncResourceModule := true;
    end;
    if ConsequencesOfLoss <> xRec.ConsequencesOfLoss then begin
      SyncResourceModule := true;
    end;
    if HoursPerWeek <> xRec.HoursPerWeek then begin
      SyncResourceModule := true;
    end;
    if TeamSize <> xRec.TeamSize then begin
      SyncResourceModule := true;
    end;
    if NumberOfSubordinatesDisci <> xRec.NumberOfSubordinatesDisci then begin
      SyncResourceModule := true;
    end;
    if ProcessingStatus <> xRec.ProcessingStatus then begin
      SyncResourceModule := true;
    end;
    if EmployeeStatus <> xRec.EmployeeStatus then begin
      SyncResourceModule := true;
    end;
    if PerformanceAssessmentsActive <> xRec.PerformanceAssessmentsActive then begin
      SyncResourceModule := true;
    end;

    RecordDateInsert := Today;
    RecordTimeInsert := Time;
    RecordUserNoInsert := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #171..317
    #322..631
    #318..320
    */
    //end;


    //Unsupported feature: Code Modification on "OnRename".

    //trigger OnRename()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    RecordDateInsert := Today;
    RecordTimeInsert := Time;
    RecordUserNoInsert := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    "Date of Last Change" := Today;
    "Time of Last Change" := Time;
    "User No. of Last Change" := UpperCase(UserId);
    */
    //end;


    //Unsupported feature: Code Modification on "ValidateHistory(PROCEDURE 5)".

    //procedure ValidateHistory();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if not GrEmployee.Get(PcEmplNo) then begin
      exit;
    end;

    GrEmplField.Reset;
    GrEmplField.SetRange(GrEmplField."Org-Form Code",'HISTORY');
    GrEmplField.SetRange(GrEmplField."Org-Form Type",10);
    if not GrEmplField.Find('-') then begin
      GrEmplField.Init;
      GrEmplField."Org-Form Code" := 'HISTORY';
      GrEmplField."Org-Form Type" := 10;
      GrEmplField.Insert;
      GrEmplField.Description := TgText150;
    #14..271

    if PtParameter = 'Std. Vac. Entitlem. Days' then begin
      if (PnValueDecimal <> 0) and (GrEmployee."Std. Vac. Entitlem. Days" = 0) then begin
        LoVacField := LoVacField::Tarif;
        FillHistoryVac1(LoVacField,PnValueDecimal,GrEmployee."Std. Vac. Entitlem. Days");
      end;
      if (PnValueDecimal = 0) and (GrEmployee."Std. Vac. Entitlem. Days" <> 0) then begin
        LoVacField := LoVacField::Tarif;
        FillHistoryVac2(LoVacField,PnValueDecimal,GrEmployee."Std. Vac. Entitlem. Days");
      end;
      if (PnValueDecimal <> 0) and (GrEmployee."Std. Vac. Entitlem. Days" <> 0) and
         (PnValueDecimal <> GrEmployee."Std. Vac. Entitlem. Days") then begin
        LoVacField := LoVacField::Tarif;
        FillHistoryVac3(LoVacField,PnValueDecimal,GrEmployee."Std. Vac. Entitlem. Days");
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5
    GrEmplField.SetRange(GrEmplField."Org-Form Code",TgConstHISTORY);
    #7..9
      GrEmplField."Org-Form Code" := TgConstHISTORY;
    #11..274
        LoVacField := LoVacField::Urlaub;
    #276..278
        LoVacField := LoVacField::Urlaub;
    #280..283
        LoVacField := LoVacField::Urlaub;
    #285..287
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryDate1(PROCEDURE 18)".

    //procedure FillHistoryDate1();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #21..26
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #6..11
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #13..16
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #18..29
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryDate2(PROCEDURE 17)".

    //procedure FillHistoryDate2();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Date Field",PoDate);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Date Value",PdxRecDate);
    if GrEmplFieldLine.Find('-') then begin
    #7..18
        end;
      until GrEmplFieldLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..21
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryDate3(PROCEDURE 16)".

    //procedure FillHistoryDate3();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Date Field",PoDate);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Date Value",PdxRecDate);
    if GrEmplFieldLine.Find('-') then begin
    #7..21
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #42..46
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..24
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #27..32
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #34..37
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #39..49
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryDecimal1(PROCEDURE 24)".

    //procedure FillHistoryDecimal1();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #21..26
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #6..11
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #13..16
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #18..29
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryDecimal2(PROCEDURE 23)".

    //procedure FillHistoryDecimal2();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Decimal Field",PoDecimal);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Decimal Value",PnxRecDecimal);
    if GrEmplFieldLine.Find('-') then begin
    #7..14
        end;
      until GrEmplFieldLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..17
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryDecimal3(PROCEDURE 22)".

    //procedure FillHistoryDecimal3();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Decimal Field",PoDecimal);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Decimal Value",PnxRecDecimal);
    if GrEmplFieldLine.Find('-') then begin
    #7..17
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #38..42
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..20
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #23..28
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #30..33
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #35..45
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryCode1(PROCEDURE 27)".

    //procedure FillHistoryCode1();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #21..26
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #6..11
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #13..16
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #18..29
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryCode2(PROCEDURE 26)".

    //procedure FillHistoryCode2();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Code Field",PoCode);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Code Value",PcxRecCode);
    if GrEmplFieldLine.Find('-') then begin
    #7..14
        end;
      until GrEmplFieldLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..17
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryCode3(PROCEDURE 25)".

    //procedure FillHistoryCode3();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Code Field",PoCode);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Code Value",PcxRecCode);
    if GrEmplFieldLine.Find('-') then begin
    #7..17
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #38..42
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..20
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #23..28
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #30..33
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #35..45
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryText1(PROCEDURE 1113500007)".

    //procedure FillHistoryText1();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #21..26
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #6..11
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #13..16
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #18..29
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryText2(PROCEDURE 1113500006)".

    //procedure FillHistoryText2();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Text Field",PoText);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Text Value",PtxRecText);
    if GrEmplFieldLine.Find('-') then begin
    #7..14
        end;
      until GrEmplFieldLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..17
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryText3(PROCEDURE 1113500005)".

    //procedure FillHistoryText3();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Text Field",PoText);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Text Value",PtxRecText);
    if GrEmplFieldLine.Find('-') then begin
    #7..17
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #38..42
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..20
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #23..28
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #30..33
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #35..45
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryOrgForm1(PROCEDURE 7)".

    //procedure FillHistoryOrgForm1();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #21..25
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #6..11
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #13..16
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #18..28
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryOrgForm2(PROCEDURE 9)".

    //procedure FillHistoryOrgForm2();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Org-Form History",PoOrgForm);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Org-Value History",PcxRecCode);
    if GrEmplFieldLine.Find('-') then begin
    #7..18
        end;
      until GrEmplFieldLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..21
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryOrgForm3(PROCEDURE 10)".

    //procedure FillHistoryOrgForm3();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Org-Form History",PoOrgForm);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Org-Value History",PcxRecCode);
    if GrEmplFieldLine.Find('-') then begin
    #7..21
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #42..46
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..24
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #27..32
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #34..37
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #39..49
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryVac1(PROCEDURE 8)".

    //procedure FillHistoryVac1();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #21..25
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #6..11
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #13..16
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #18..28
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryVac2(PROCEDURE 11)".

    //procedure FillHistoryVac2();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Vacation Field",PoVacField);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Vacation Value",PnxRecDecimal);
    if GrEmplFieldLine.Find('-') then begin
    #7..14
        end;
      until GrEmplFieldLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..17
    */
    //end;


    //Unsupported feature: Code Modification on "FillHistoryVac3(PROCEDURE 12)".

    //procedure FillHistoryVac3();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Vacation Field",PoVacField);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Vacation Value",PnxRecDecimal);
    if GrEmplFieldLine.Find('-') then begin
    #7..17
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    if GrEmplFieldLine.Find('+') then begin
      repeat
        LiLineNo := GrEmplFieldLine."Line No." + 10000;
      until GrEmplFieldLine.Next = 0;
    end;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
    if not GrEmplFieldLine.Find('-') then begin
      GrEmplFieldLine.Init;
      GrEmplFieldLine."Employee No." := GrEmployee."No.";
      GrEmplFieldLine."Empl. Field No." := 'HISTORY';
      GrEmplFieldLine."Line No." := LiLineNo;
      GrEmplFieldLine.Insert;
    end;
    #38..42
    GrEmplFieldLine."Time of Last Change" := Time;
    GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
    GrEmplFieldLine.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #4..20
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    if GrEmplFieldLine.FindLast then begin
    #23..28
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
    #30..33
      GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
    #35..45
    */
    //end;

    //Unsupported feature: Property Modification (OptionString) on "ValidateHistory(PROCEDURE 5).LoVacField(Variable 1113500001)".


    //Unsupported feature: Property Modification (OptionString) on "FillHistoryVac1(PROCEDURE 8).PoVacField(Parameter 1113500000)".


    //Unsupported feature: Property Modification (OptionString) on "FillHistoryVac2(PROCEDURE 11).PoVacField(Parameter 1113500000)".


    //Unsupported feature: Property Modification (OptionString) on "FillHistoryVac3(PROCEDURE 12).PoVacField(Parameter 1113500000)".



    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500025)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GrUserLine2: Record "User Line Vol.2/T";

    var
        GrEmplGroupLine8: Record "Employee Group Line/8";

    var
        GrEmplDimLine: Record "Employee Dimension Line/T";

    var
        TgConstHISTORY: Label 'HISTORY';
}

