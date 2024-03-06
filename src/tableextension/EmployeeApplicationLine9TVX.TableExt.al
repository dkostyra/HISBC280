tableextension 50343 "HISEmployeeApplicationLine9TVX" extends EmployeeApplicationLine9TVX
{
    fields
    {
        //Unsupported feature: Property Modification (Data type) on "EmployeeGroupDescrSender(Field 5101)".

        //Unsupported feature: Property Modification (Data type) on "EmployeeGroupDescrRecipient(Field 5201)".

        //Unsupported feature: Property Insertion (FieldClass) on "ActionDescr(Field 6003)".

        //Unsupported feature: Property Insertion (CalcFormula) on "ActionDescr(Field 6003)".

        //Unsupported feature: Property Insertion (Editable) on "ActionDescr(Field 6003)".

        //Unsupported feature: Property Insertion (FieldClass) on "TechnicalCommunicationDescr(Field 6103)".

        //Unsupported feature: Property Insertion (CalcFormula) on "TechnicalCommunicationDescr(Field 6103)".

        //Unsupported feature: Property Insertion (Editable) on "TechnicalCommunicationDescr(Field 6103)".

        //Unsupported feature: Deletion (FieldCollection) on "AssessmentScale1(Field 6600)".

        //Unsupported feature: Deletion (FieldCollection) on "AssessmentScale2(Field 6610)".

        //Unsupported feature: Deletion (FieldCollection) on "AssessmentScale3(Field 6620)".

        //Unsupported feature: Deletion (FieldCollection) on "AssessmentScale4(Field 6630)".

        //Unsupported feature: Deletion (FieldCollection) on "AssessmentScale5(Field 6640)".

        //Unsupported feature: Deletion (FieldCollection) on "AssessmentScale6(Field 6650)".

        //Unsupported feature: Deletion (FieldCollection) on "AssessmentScale7(Field 6660)".

        //Unsupported feature: Deletion (FieldCollection) on "AssessmentScale8(Field 6670)".

        //Unsupported feature: Deletion (FieldCollection) on "AssessmentScale9(Field 6680)".

        //Unsupported feature: Deletion (FieldCollection) on "AssessmentScale10(Field 6690)".

        field(5212; HISRecipientEmplFilter; Text[250])
        {
            Caption = 'RecipientEmplFilter';
            DataClassification = CustomerContent;
            TableRelation = "EmployeeTVX"."No.";
        }
    }

    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::read) or
           (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    NewLineNumber;
    Rec."Line No." := GiLineNo;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);

    if Rec."Employee No." = '' then begin
      Error(TgError001);
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..21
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
        if (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::read) or
           (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);

    if Rec."Employee No." = '' then begin
      Error(TgError001);
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..18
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
        if (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::read) or
           (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::blocked) then begin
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
    GrEmplApplLine.Reset;
    GrEmplApplLine.SetRange(GrEmplApplLine."Employee No.",Rec."Employee No.");
    GrEmplApplLine.SetRange(GrEmplApplLine."Application Line No.",Rec."Application Line No.");
    if GrEmplApplLine.Find('+') then begin
      GiLineNo := GrEmplApplLine."Line No." + 100;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4
    if GrEmplApplLine.FindLast then begin
      GiLineNo := GrEmplApplLine."Line No." + 100;
    end;
    */
    //end;
}
