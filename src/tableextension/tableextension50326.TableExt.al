tableextension 50326 HIStableextension50326 extends "EmployeeControl/TM"
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on "EquipPayVendorName(Field 7161)".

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
        if (GrUserLineTM.PageEmployeeControl = GrUserLineTM.PageEmployeeControl::read) or
           (GrUserLineTM.PageEmployeeControl = GrUserLineTM.PageEmployeeControl::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    if Rec.DimensionRefEmployeeTable then begin
      if not Confirm(TgError900,false) then begin
        Error('');
      end;
    end;

    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.PropertyType,GrProperty.PropertyType::Attachment);
    GrProperty.SetRange(GrProperty.AttachmentReferenceEmplNo,Rec."Employee No.");
    GrProperty.SetRange(GrProperty.AttachmentRefPropertyType,Rec.PropertyType);
    GrProperty.SetRange(GrProperty.AttachmentRefPropertyNo,Rec.PropertyNo);
    GrProperty.SetRange(GrProperty.AttachmentRefPropertyLineNo,Rec.PropertyLineNo);
    if GrProperty.Find('-') then begin
      repeat
        GrProperty.Delete;
      until GrProperty.Next = 0;
    end;

    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
    GrEmplControl.SetRange(GrEmplControl.PropertyType,GrEmplControl.PropertyType::Attachment);
    GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyType,Rec.PropertyType);
    GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyNo,Rec.PropertyNo);
    GrEmplControl.SetRange(GrEmplControl.AttachmentRefPropertyLineNo,Rec.PropertyLineNo);
    if GrEmplControl.Find('-') then begin
      repeat
        GrEmplControl.Delete;
      until GrEmplControl.Next = 0;
    end;

    LbDelete := false;
    case Rec.PropertyType of
      Rec.PropertyType::Qualification:
        begin
          LbDelete := true;
        end;
      Rec.PropertyType::"Special Skill/Project":
        begin
          LbDelete := true;
        end;
      Rec.PropertyType::"Working Program":
        begin
          LbDelete := true;
        end;
      Rec.PropertyType::Interview:
        begin
          LbDelete := true;
        end;
    end;
    if LbDelete then begin
      GrEmplControlAdditive.Reset;
      GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
      GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyNo,Rec.PropertyNo);
      GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyLineNo,Rec.PropertyLineNo);
      if GrEmplControlAdditive.Find('-') then begin
        repeat
          GrEmplControlAdditive.DeleteAll;
        until GrEmplControlAdditive.Next = 0;
      end;
    end;
    if Rec.ProcessingType = Rec.ProcessingType::"Employee Relation Matrix" then begin
      GrEmplControlAdditive.Reset;
      GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
      GrEmplControlAdditive.SetRange(GrEmplControlAdditive.ProcessingType,Rec.ProcessingType);
      GrEmplControlAdditive.SetRange(GrEmplControlAdditive.EmployeeStructureType,Rec.EmployeeStructureType);
      GrEmplControlAdditive.SetRange(GrEmplControlAdditive.EmployeeNoRelated,Rec.EmployeeNoRelated);
      if GrEmplControlAdditive.Find('-') then begin
        repeat
          GrEmplControlAdditive.DeleteAll;
        until GrEmplControlAdditive.Next = 0;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..24
      GrProperty.DeleteAll;
    #28..36
      GrEmplControl.DeleteAll;
    #40..66
        GrEmplControlAdditive.DeleteAll;
    #70..78
        GrEmplControlAdditive.DeleteAll;
      end;
    end;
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
        if (GrUserLineTM.PageEmployeeControl = GrUserLineTM.PageEmployeeControl::read) or
           (GrUserLineTM.PageEmployeeControl = GrUserLineTM.PageEmployeeControl::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    NewLineNumber;
    Rec."Line No." := GiLineNo;
    if Rec.InternalDescendingLineNo = 0 then begin
      NewMinLineNumber;
    end;

    if GrEmployee.Get(Rec."Employee No.") then begin
      Rec.DimensionCodeAccess1 := GrEmployee.DimensionCodeAccess1;
      Rec.DimensionValueAccess1 := GrEmployee.DimensionValueAccess1;
      Rec.DimensionCodeAccess2 := GrEmployee.DimensionCodeAccess2;
      Rec.DimensionValueAccess2 := GrEmployee.DimensionValueAccess2;
      Rec.DimensionCodeAccess3 := GrEmployee.DimensionCodeAccess3;
      Rec.DimensionValueAccess3 := GrEmployee.DimensionValueAccess3;
      Rec.DimensionCodeAccess4 := GrEmployee.DimensionCodeAccess4;
      Rec.DimensionValueAccess4 := GrEmployee.DimensionValueAccess4;
      Rec."Department No." := GrEmployee."Department No.";
      Rec."Division No." := GrEmployee."Division No.";
      Rec."Activity No." := GrEmployee."Activity No.";
      Rec."Company No." := GrEmployee."Company No.";
      Rec."Pay Group No." := GrEmployee."Pay Group No.";
      Rec."Group No. 1" := GrEmployee."Group No. 1";
      Rec."Group No. 2" := GrEmployee."Group No. 2";
      Rec."Group No. 3" := GrEmployee."Group No. 3";
      Rec."Time Object No." := GrEmployee."Time Object No.";
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);

    if (Rec."Employee No." = '') or (Rec.ProcessingType = 0) then begin
      Error(TgError001);
    end;

    LbSyncPersNr := false;
    if Rec.ProcessingType = Rec.ProcessingType::"Employee Dimension" then begin
      if Rec.DimensionRefEmployeeTableOpt = Rec.DimensionRefEmployeeTableOpt::Company then begin
        LbSyncPersNr := true;
      end;
      if Rec.DimensionRefEmployeeTableOpt = Rec.DimensionRefEmployeeTableOpt::Department then begin
        LbSyncPersNr := true;
      end;
    end;
    if Rec.ProcessingType = Rec.ProcessingType::"Employee Property" then begin
      if (Rec.PropertyType = Rec.PropertyType::Job) or
         (Rec.PropertyType = Rec.PropertyType::Position) or
         (Rec.PropertyType = Rec.PropertyType::"General Info") or
         (Rec.PropertyType = Rec.PropertyType::Contract) or
         (Rec.PropertyType = Rec.PropertyType::"Status History") then begin
        LbSyncPersNr := true;
      end;
    end;
    if LbSyncPersNr then begin
      Rec.DimensionRefSynchronized := false;
      if GrEmployee.Get(Rec."Employee No.") then begin
        GrEmployee.SyncResourceModule := LbSyncPersNr;
        GrEmployee.Modify;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..70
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
        if (GrUserLineTM.PageEmployeeControl = GrUserLineTM.PageEmployeeControl::read) or
           (GrUserLineTM.PageEmployeeControl = GrUserLineTM.PageEmployeeControl::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    if Rec.InternalDescendingLineNo = 0 then begin
      NewMinLineNumber;
    end;

    if GrEmployee.Get(Rec."Employee No.") then begin
      Rec.DimensionCodeAccess1 := GrEmployee.DimensionCodeAccess1;
      Rec.DimensionValueAccess1 := GrEmployee.DimensionValueAccess1;
      Rec.DimensionCodeAccess2 := GrEmployee.DimensionCodeAccess2;
      Rec.DimensionValueAccess2 := GrEmployee.DimensionValueAccess2;
      Rec.DimensionCodeAccess3 := GrEmployee.DimensionCodeAccess3;
      Rec.DimensionValueAccess3 := GrEmployee.DimensionValueAccess3;
      Rec.DimensionCodeAccess4 := GrEmployee.DimensionCodeAccess4;
      Rec.DimensionValueAccess4 := GrEmployee.DimensionValueAccess4;
      Rec."Department No." := GrEmployee."Department No.";
      Rec."Division No." := GrEmployee."Division No.";
      Rec."Activity No." := GrEmployee."Activity No.";
      Rec."Company No." := GrEmployee."Company No.";
      Rec."Pay Group No." := GrEmployee."Pay Group No.";
      Rec."Group No. 1" := GrEmployee."Group No. 1";
      Rec."Group No. 2" := GrEmployee."Group No. 2";
      Rec."Group No. 3" := GrEmployee."Group No. 3";
      Rec."Time Object No." := GrEmployee."Time Object No.";
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);

    if (Rec."Employee No." = '') or (Rec.ProcessingType = 0) then begin
      Error(TgError001);
    end;

    LbSyncPersNr := false;
    if Rec.ProcessingType = Rec.ProcessingType::"Employee Dimension" then begin
      if Rec.DimensionRefEmployeeTableOpt = Rec.DimensionRefEmployeeTableOpt::Company then begin
        if (Rec.DimensionCode <> xRec.DimensionCode) or
           (Rec.DimensionValue <> xRec.DimensionValue) or
           (Rec.DimensionFromDate <> xRec.DimensionFromDate) or
           (Rec.DimensionToDate <> xRec.DimensionToDate) or
           (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
          LbSyncPersNr := true;
        end;
      end;
      if Rec.DimensionRefEmployeeTableOpt = Rec.DimensionRefEmployeeTableOpt::Department then begin
        if (Rec.DimensionCode <> xRec.DimensionCode) or
           (Rec.DimensionValue <> xRec.DimensionValue) or
           (Rec.DimensionFromDate <> xRec.DimensionFromDate) or
           (Rec.DimensionToDate <> xRec.DimensionToDate) or
           (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
          LbSyncPersNr := true;
        end;
      end;
    end;
    if Rec.ProcessingType = Rec.ProcessingType::"Employee Property" then begin
      if (Rec.PropertyType = Rec.PropertyType::Job) or
         (Rec.PropertyType = Rec.PropertyType::Position) or
         (Rec.PropertyType = Rec.PropertyType::"General Info") or
         (Rec.PropertyType = Rec.PropertyType::Contract) or
         (Rec.PropertyType = Rec.PropertyType::"Status History") then begin
        if (Rec.PropertyType <> xRec.PropertyType) or
           (Rec.PropertyNo <> xRec.PropertyNo) or
           (Rec.PropertyLineNo <> xRec.PropertyLineNo) or
           (Rec.DimensionCode <> xRec.DimensionCode) or
           (Rec.DimensionValue <> xRec.DimensionValue) or
           (Rec.DimensionFromDate <> xRec.DimensionFromDate) or
           (Rec.DimensionToDate <> xRec.DimensionToDate) or
           (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
          LbSyncPersNr := true;
        end;
        if Rec.PropertyType = Rec.PropertyType::"General Info" then begin
          if Rec.PropertyNo = 'AI000001' then begin
            LbSyncPersNr := true;
          end;
        end;
        if Rec.PropertyType = Rec.PropertyType::Contract then begin
          if (Rec.ContractWorkTimeFactorPercent <> xRec.ContractWorkTimeFactorPercent) or
             (Rec.ContractType <> xRec.ContractType) then begin
            LbSyncPersNr := true;
          end;
        end;
        if Rec.PropertyType = Rec.PropertyType::"Status History" then begin
          if (Rec.StatusHistEmployeeStatus <> xRec.StatusHistEmployeeStatus) or
             (Rec.StatusHistEmploymentDate <> xRec.StatusHistEmploymentDate) or
             (Rec.StatusHistReasonEmployNo <> xRec.StatusHistReasonEmployNo) or
             (Rec.StatusHistReasonEmployLineNo <> xRec.StatusHistReasonEmployLineNo) or
             (Rec.StatusHistLeavingDate <> xRec.StatusHistLeavingDate) or
             (Rec.StatusHistReasonLeaveNo <> xRec.StatusHistReasonLeaveNo) or
             (Rec.StatusHistReasonLeaveLineNo <> xRec.StatusHistReasonLeaveLineNo) or
             (Rec.StatusHistSeniorityDate <> xRec.StatusHistSeniorityDate) or
             (Rec.StatusHistEndTimeOfProbation <> xRec.StatusHistEndTimeOfProbation) then begin
            LbSyncPersNr := true;
          end;
        end;
      end;
    end;
    if LbSyncPersNr then begin
      Rec.DimensionRefSynchronized := false;
      if GrEmployee.Get(Rec."Employee No.") then begin
        GrEmployee.SyncResourceModule := LbSyncPersNr;
        GrEmployee.Modify;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..113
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
        if (GrUserLineTM.PageEmployeeControl = GrUserLineTM.PageEmployeeControl::read) or
           (GrUserLineTM.PageEmployeeControl = GrUserLineTM.PageEmployeeControl::blocked) then begin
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


    //Unsupported feature: Code Modification on "NewLineNumber(PROCEDURE 1)".

    //procedure NewLineNumber();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GiLineNo := 1;
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
    if GrEmplControl.Find('+') then begin
      GiLineNo := GrEmplControl."Line No." + 1;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    if GrEmplControl.FindLast then begin
      GiLineNo := GrEmplControl."Line No." + 1;
    end;
    */
    //end;
}

