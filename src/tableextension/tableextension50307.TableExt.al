tableextension 50307 HIStableextension50307 extends "EmployeeControlAdditive/TM"
{
    fields
    {
        modify(DimensionRefEmployeeTableOpt)
        {
            OptionCaption = ' ,Company,Department,Organization Unit 1,Organization Unit 2,Organization Unit 3,Organization Unit 4,Organization Unit 5,Organization Unit 6,Organization Unit 7,Organization Unit 8,Organization Unit 9,Organization Unit 10';
        }

        //Unsupported feature: Property Modification (Data type) on "InterviewAttendEmplGroupDescr(Field 9051)".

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

    if (Rec.ProcessingType = Rec.ProcessingType::"Employee Relation Matrix") and
       (Rec.EmployeeStructureType = Rec.EmployeeStructureType::"Subordinate of") and
       (Rec.SupervisorType = Rec.SupervisorType::functional) and
       (Rec.EmployeeNoRelated <> '') then begin
      if GrEmployee.Get(Rec.EmployeeNoRelated) then begin
        GrEmployee.FunctionalSupervisor := false;
        GrEmployee.Modify;
      end;
      if GrEmployee.Get(Rec."Employee No.") then;
    end;
    if (Rec.ProcessingType = Rec.ProcessingType::"Employee Relation Matrix") and
       (Rec.EmployeeStructureType = Rec.EmployeeStructureType::"Subordinate of") and
       (Rec.SupervisorType = Rec.SupervisorType::disciplinary) and
       (Rec.EmployeeNoRelated <> '') then begin
      if GrEmployee.Get(Rec.EmployeeNoRelated) then begin
        GrEmployee.EmployeeResponsible := false;
        GrEmployee.Modify;
      end;
      if GrEmployee.Get(Rec."Employee No.") then;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..61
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

    GrSetupTM.Get('1');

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
    LcSyncMandantNeu := '';
    if Rec.ProcessingType = Rec.ProcessingType::"Employee Dimension" then begin
      if Rec.DimensionRefEmployeeTableOpt = Rec.DimensionRefEmployeeTableOpt::Company then begin
        LbSyncPersNr := true;
        LcSyncMandantNeu := Rec.DimensionValue;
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
      if GrEmployee.Get(Rec."Employee No.") then begin
        GrEmployee.SyncResourceModule := LbSyncPersNr;
        GrEmployee.Modify;
      end;
    end;
    if LcSyncMandantNeu <> '' then begin
      if GrEmployee.Get(Rec."Employee No.") then begin
        GrEmployee."Destination Company - Sync." := LcSyncMandantNeu;
        GrEmployee.Modify;
      end;
    end;

    if (Rec.ProcessingType = Rec.ProcessingType::"Employee Relation Matrix") and
       (Rec.EmployeeStructureType = Rec.EmployeeStructureType::"Subordinate of") and
       (Rec.SupervisorType = Rec.SupervisorType::functional) and
       (Rec.EmployeeNoRelated <> '') then begin
      if GrEmployee.Get(Rec.EmployeeNoRelated) then begin
        GrEmployee.FunctionalSupervisor := true;
        GrEmployee.Modify;
      end;
      if GrEmployee.Get(Rec."Employee No.") then;
    end;
    if (Rec.ProcessingType = Rec.ProcessingType::"Employee Relation Matrix") and
       (Rec.EmployeeStructureType = Rec.EmployeeStructureType::"Subordinate of") and
       (Rec.SupervisorType = Rec.SupervisorType::disciplinary) and
       (Rec.EmployeeNoRelated <> '') then begin
      if GrEmployee.Get(Rec.EmployeeNoRelated) then begin
        GrEmployee.EmployeeResponsible := true;
        GrEmployee.Modify;
      end;
      if GrEmployee.Get(Rec."Employee No.") then;
    end;
    if Rec.ProcessingType = Rec.ProcessingType::"Employee Relation Matrix" then begin
      if GrSetupTM.SyncEmplFieldLineWorkflow > 0 then begin
        if Rec.SyncEmplFieldLineWorkflow = 0 then begin
          Rec.SyncEmplFieldLineWorkflow := GrSetupTM.SyncEmplFieldLineWorkflow;
        end;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..107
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

    GrSetupTM.Get('1');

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
    LcSyncMandantNeu := '';
    if Rec.ProcessingType = Rec.ProcessingType::"Employee Dimension" then begin
      if Rec.DimensionRefEmployeeTableOpt = Rec.DimensionRefEmployeeTableOpt::Company then begin
        if (Rec.DimensionCode <> xRec.DimensionCode) or
           (Rec.DimensionValue <> xRec.DimensionValue) or
           (Rec.DimensionFromDate <> xRec.DimensionFromDate) or
           (Rec.DimensionToDate <> xRec.DimensionToDate) or
           (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
          LbSyncPersNr := true;
        end;
        if Rec.DimensionValue <> xRec.DimensionValue then begin
          LcSyncMandantNeu := Rec.DimensionValue;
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
    if LbSyncPersNr then begin
      if GrEmployee.Get(Rec."Employee No.") then begin
        GrEmployee.SyncResourceModule := LbSyncPersNr;
        GrEmployee.Modify;
      end;
    end;
    if LcSyncMandantNeu <> '' then begin
      if GrEmployee.Get(Rec."Employee No.") then begin
        GrEmployee."Destination Company - Sync." := LcSyncMandantNeu;
        GrEmployee.Modify;
      end;
    end;

    if (Rec.ProcessingType = Rec.ProcessingType::"Employee Relation Matrix") and
       (Rec.EmployeeStructureType = Rec.EmployeeStructureType::"Subordinate of") and
       (Rec.SupervisorType = Rec.SupervisorType::functional) and
       (Rec.EmployeeNoRelated <> '') then begin
      if GrEmployee.Get(Rec.EmployeeNoRelated) then begin
        GrEmployee.FunctionalSupervisor := true;
        GrEmployee.Modify;
      end;
      if GrEmployee.Get(Rec."Employee No.") then;
    end;
    if (Rec.ProcessingType = Rec.ProcessingType::"Employee Relation Matrix") and
       (Rec.EmployeeStructureType = Rec.EmployeeStructureType::"Subordinate of") and
       (Rec.SupervisorType = Rec.SupervisorType::disciplinary) and
       (Rec.EmployeeNoRelated <> '') then begin
      if GrEmployee.Get(Rec.EmployeeNoRelated) then begin
        GrEmployee.EmployeeResponsible := true;
        GrEmployee.Modify;
      end;
      if GrEmployee.Get(Rec."Employee No.") then;
    end;
    if Rec.ProcessingType = Rec.ProcessingType::"Employee Relation Matrix" then begin
      if GrSetupTM.SyncEmplFieldLineWorkflow > 0 then begin
        if Rec.SyncEmplFieldLineWorkflow = 0 then begin
          Rec.SyncEmplFieldLineWorkflow := GrSetupTM.SyncEmplFieldLineWorkflow;
        end;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..110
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
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
    if GrEmplControlAdditive.Find('+') then begin
      GiLineNo := GrEmplControlAdditive."Line No." + 1;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    if GrEmplControlAdditive.FindLast then begin
      GiLineNo := GrEmplControlAdditive."Line No." + 1;
    end;
    */
    //end;
}

