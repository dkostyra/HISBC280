codeunit 50034 HISAgilesReplacementMgt
{
    [EventSubscriber(ObjectType::Table, Database::"aWF - Time of Absence", OnAfterValidateEvent, "HISReplacement by", false, false)]
    local procedure SetManuallyChangedOnTimeOfAbsence(var Rec: Record "aWF - Time of Absence"; var xRec: Record "aWF - Time of Absence"; CurrFieldNo: Integer)
    begin
        if (Rec."HISReplacement by" <> xRec."HISReplacement by") and
           (CurrFieldNo = Rec.FieldNo("HISReplacement by"))
        then
            Rec."HISManually Changed" := true;
    end;

    // TODO - bei Agiles beantragt
    //    [EventSubscriber(ObjectType::Codeunit, Codeunit::"aWF - To-do Management", OnBeforeGetReplacement, '', false, false)]
    local procedure GetRealReplacementfromAbsence(var Replacement: Code[50]; var TempAWFEmployee: Record "aWF - Employee" temporary)
    begin
        GetReplacementFromTimeOfAbsence(Replacement, TempAWFEmployee)
    end;

    LOCAL PROCEDURE GetReplacementFromTimeOfAbsence(VAR ReplacementVar: Code[50]; aWFEmployeePar: Record 5128075);
    VAR
        aWFTimeofAbsenceLoc: Record 5128017;
    BEGIN
        aWFTimeofAbsenceLoc.RESET;
        aWFTimeofAbsenceLoc.SETCURRENTKEY("Employee Code");
        aWFTimeofAbsenceLoc.SETRANGE("Employee Code", aWFEmployeePar.Code);
        aWFTimeofAbsenceLoc.SETRANGE("Absent From", TODAY);
        IF aWFTimeofAbsenceLoc.FINDFIRST THEN BEGIN
            IF aWFTimeofAbsenceLoc."HISReplacement by" <> '' THEN BEGIN
                ReplacementVar := aWFTimeofAbsenceLoc."HISReplacement by";
            END;
        END;
    END;

    // TODO - bei Agiles beantragt
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"aWF - To-do Decision Mgt.", OnAfterGetCommentInOnlyLookupToDoDecision, '', false, false)]
    local procedure CheckMandatoryComment(VAR DecisionOptionValue: Record 5128047; VAR CommentText: Text)
    var
        C_CommetIsRequiredErr: Label 'A comment must be entered for the %1 %2.';
    begin
        IF DecisionOptionValue."HISMandatory Comment" AND
           (CommentText = '')
        THEN BEGIN
            ERROR(C_CommetIsRequiredErr, DecisionOptionValue.TABLECAPTION, DecisionOptionValue.Description);
        END;
        IF CommentText = '' THEN BEGIN
            CommentText := ' ';
        END;
    end;

    // TODO - bei Agiles beantragt
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"aWF - To-do Decision Mgt.", OnBeforeAddTextToAddToMyNoteInWriteNoteForPublicWorkflowComment, '', false, false)]
    local procedure OnBeforeAddTextToAddToMyNoteInWriteNoteForPublicWorkflowComment(ToDo: record "aWF - To-do"; DecisionValueDescription: Text[250]; var TextToAdd: Text)
    var
        UserLoc: Record 2000000120;
        aWFTodoTemplateLoc: Record 5128004;
        aWFWorkflowCommentLineLoc: Record 5128012;
        CommentLineTxtLoc: Text;
        PlaceholderTok: LAbel '-- %1 --', Locked = true;
        DecisiotnCommentTxt: Label '-- Decision Comment --';
        DecisionTok: Label '-- %1: %2: %3 --', Locked = true;
        MyStringChar1: Text[1];
        MyStringChar2: Text[1];
    begin
        MyStringChar1[1] := 10;
        MyStringChar2[1] := 13;
        aWFTodoTemplateLoc.GET(ToDo."Reference Type No.", ToDo."Template Code");
        CommentLineTxtLoc := '';
        aWFWorkflowCommentLineLoc.SETRANGE(Type, aWFWorkflowCommentLineLoc.Type::"To-do Template");
        aWFWorkflowCommentLineLoc.SETRANGE("Reference Type No.", ToDo."Reference Type No.");
        aWFWorkflowCommentLineLoc.SETRANGE("Text Type", aWFWorkflowCommentLineLoc."Text Type"::Comment);
        aWFWorkflowCommentLineLoc.SETRANGE(Code, ToDo."Template Code");
        aWFWorkflowCommentLineLoc.SETRANGE("HISShow in Notes", TRUE);
        IF aWFWorkflowCommentLineLoc.FINDSET(FALSE) THEN BEGIN
            REPEAT
                CommentLineTxtLoc := CommentLineTxtLoc + STRSUBSTNO(PlaceholderTok, aWFWorkflowCommentLineLoc.Text) + MyStringChar1;
            UNTIL aWFWorkflowCommentLineLoc.NEXT = 0;
        END;
        UserLoc.SETRANGE("User Name", USERID);
        UserLoc.FINDFIRST;
        TextToAdd :=
            STRSUBSTNO(PlaceholderTok, UserLoc."Full Name") + MyStringChar1 +
            DecisiotnCommentTxt + MyStringChar1 +
            STRSUBSTNO(DecisionTok, Todo."No.", Todo.Description, DecisionValueDescription) + MyStringChar1 +
            CommentLineTxtLoc + MyStringChar2
    end;

    // TODO - bei Agiles beantragt
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"aWF - Check Time of Absence", OnBeforeUpdateEmployeeAndEmployeeTemp, '', false, false)]
    local procedure OnBeforeUpdateEmployeeAndEmployeeTemp(var SalesPersonPurchaser: Record "aWF - Employee"; VAR TimeofAbsence: Record "aWF - Time of Absence"; VAR SalespersonPurchaserTemp: Record "aWF - Employee" TEMPORARY; var IsHandled: Boolean)
    begin
        IF NOT SalespersonPurchaser.Absent OR
            (SalespersonPurchaser."Replacement by" <> TimeofAbsence."HISReplacement by")
        THEN BEGIN
            SalespersonPurchaser.VALIDATE(Absent, TRUE);
            SalespersonPurchaser."Replacement by" := TimeofAbsence."HISReplacement by";
            SalespersonPurchaser.MODIFY(TRUE);
        END;
        IF NOT SalespersonPurchaserTemp.GET(TimeofAbsence."Employee Code") THEN BEGIN
            SalespersonPurchaserTemp.INIT;
            SalespersonPurchaserTemp.Code := TimeofAbsence."Employee Code";
            SalespersonPurchaserTemp.INSERT(FALSE);
        END;
        IsHandled := true;
    end;

    // TODO - bei Agiles beantragt
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"aWF - Check Time of Absence", OnBeforeEmployeeModifyInRunUnsetTimeofAbsence, '', false, false)]
    local procedure OnBeforeEmployeeModifyInRunUnsetTimeofAbsence(var SalesPersonPurchaser: Record "aWF - Employee")
    begin
        SalespersonPurchaser."Replacement by" := '';
    end;
}