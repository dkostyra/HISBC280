codeunit 50034 HISAgilesReplacementMgt

{
    Permissions = tabledata "aWF - Time of Absence" = R;
    local procedure GetReplacementFromTimeOfAbsence(var ReplacementVar: Code[50]; aWFEmployeePar: Record "aWF - Employee");
    var
        AWFTimeofAbsence: Record "aWF - Time of Absence";
    begin
        AWFTimeofAbsence.Reset();
        AWFTimeofAbsence.SetCurrentKey("Employee Code");
        AWFTimeofAbsence.SetRange("Employee Code", aWFEmployeePar.Code);
        AWFTimeofAbsence.SetRange("Absent From", Today);
        if AWFTimeofAbsence.FindFirst() then
            if AWFTimeofAbsence."HISReplacement by" <> '' then
                ReplacementVar := AWFTimeofAbsence."HISReplacement by";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"aWF - To-do Decision Mgt.", OnAfterGetCommentTextOnOnlyLookupToDoDecisionValue, '', false, false)]
    local procedure CheckMandatoryComment(var DecisionOptionValue: Record "aWF - Decision Option Value"; var CommentText: Text)
    var
        CommentIsRequiredErr: Label 'A comment must be entered for the %1 %2.';
    begin
        if DecisionOptionValue."HISMandatory Comment" and
           (CommentText = '')
        then
            Error(CommentIsRequiredErr, DecisionOptionValue.TableCaption, DecisionOptionValue.Description);
        if CommentText = '' then
            CommentText := ' ';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"aWF - To-do Management", OnBeforeGetReplacement, '', false, false)]
    local procedure GetRealReplacementfromAbsence(var Replacement: Code[50]; var EmployeeTemp: Record "aWF - Employee" temporary)
    begin
        GetReplacementFromTimeOfAbsence(Replacement, EmployeeTemp)
    end;
    /* Dies ist die alternative Funktion für die Obsolete Funktion weiter unten. Allerdings fehlt die Decision value.
    [EventSubscriber(ObjectType::codeunit, Codeunit::"aWF - Workflow Comment",OnAfterAddAdditionalInfoToNoteText,'',false,false)]
    local procedure x(Todo: Record "aWF - To-do";var MyNoteText: Text)
    var
            AWFTodoTemplate: Record "aWF - To-do Template";
            AWFWorkflowCommentLine: Record "aWF - Workflow Comment Line";
            User: Record User;
            DecisionCommentTxt: Label '-- Decision Comment --';
            DecisionTok: Label '-- %1: %2: %3 --', Locked = true;
            PlaceholderTok: Label '-- %1 --', Locked = true;
            CommentLineTextBuilder: TextBuilder;
            MyNoteTextBuilder: TextBuilder;
        begin
            AWFTodoTemplate.Get(ToDo."Reference Type No.", ToDo."Template Code");
            CommentLineTextBuilder.Clear();
            AWFWorkflowCommentLine.SetRange(Type, AWFWorkflowCommentLine.Type::"To-do Template");
            AWFWorkflowCommentLine.SetRange("Reference Type No.", ToDo."Reference Type No.");
            AWFWorkflowCommentLine.SetRange("Text Type", AWFWorkflowCommentLine."Text Type"::Comment);
            AWFWorkflowCommentLine.SetRange(Code, ToDo."Template Code");
            AWFWorkflowCommentLine.SetRange("HISShow in Notes", true);
            if AWFWorkflowCommentLine.FindSet(false) then
                repeat
                    CommentLineTextBuilder.AppendLine(StrSubstNo(PlaceholderTok, AWFWorkflowCommentLine."Preview Text"));
                until AWFWorkflowCommentLine.Next() = 0;
            User.Get(UserSecurityId());

            MyNoteTextBuilder.Clear();
            MyNoteTextBuilder.AppendLine(StrSubstNo(PlaceholderTok, User."Full Name"));
            MyNoteTextBuilder.AppendLine(DecisionCommentTxt);
            MyNoteTextBuilder.AppendLine(StrSubstNo(DecisionTok, ToDo."No.", ToDo.Description, DecisionValueDescription));
            MyNoteTextBuilder.Append(CommentLineTextBuilder.ToText());
            MyNoteText := MyNoteTextBuilder.ToText();
        end;

        [EventSubscriber(ObjectType::Codeunit, Codeunit::"aWF - To-do Decision Mgt.", OnBeforeCreateNoteForPublicComment, '', false, false)]
        local procedure OnBeforeAddTextToAddToMyNoteInWriteNoteForPublicWorkflowComment(ToDo: Record "aWF - To-do"; DecisionValueDescription: Text[250]; var MyNoteText: Text; var IsHandled: Boolean)
        var
            AWFTodoTemplate: Record "aWF - To-do Template";
            AWFWorkflowCommentLine: Record "aWF - Workflow Comment Line";
            User: Record User;
            DecisionCommentTxt: Label '-- Decision Comment --';
            DecisionTok: Label '-- %1: %2: %3 --', Locked = true;
            PlaceholderTok: Label '-- %1 --', Locked = true;
            CommentLineTextBuilder: TextBuilder;
            MyNoteTextBuilder: TextBuilder;
        begin
            AWFTodoTemplate.Get(ToDo."Reference Type No.", ToDo."Template Code");
            CommentLineTextBuilder.Clear();
            AWFWorkflowCommentLine.SetRange(Type, AWFWorkflowCommentLine.Type::"To-do Template");
            AWFWorkflowCommentLine.SetRange("Reference Type No.", ToDo."Reference Type No.");
            AWFWorkflowCommentLine.SetRange("Text Type", AWFWorkflowCommentLine."Text Type"::Comment);
            AWFWorkflowCommentLine.SetRange(Code, ToDo."Template Code");
            AWFWorkflowCommentLine.SetRange("HISShow in Notes", true);
            if AWFWorkflowCommentLine.FindSet(false) then
                repeat
                    CommentLineTextBuilder.AppendLine(StrSubstNo(PlaceholderTok, AWFWorkflowCommentLine."Preview Text"));
                until AWFWorkflowCommentLine.Next() = 0;
            User.Get(UserSecurityId());

            MyNoteTextBuilder.Clear();
            MyNoteTextBuilder.AppendLine(StrSubstNo(PlaceholderTok, User."Full Name"));
            MyNoteTextBuilder.AppendLine(DecisionCommentTxt);
            MyNoteTextBuilder.AppendLine(StrSubstNo(DecisionTok, ToDo."No.", ToDo.Description, DecisionValueDescription));
            MyNoteTextBuilder.Append(CommentLineTextBuilder.ToText());
            MyNoteText := MyNoteTextBuilder.ToText();
            IsHandled := true;
        end;
    */
    [EventSubscriber(ObjectType::Table, Database::"aWF - Time of Absence", OnAfterValidateEvent, "HISReplacement by", false, false)]
    local procedure SetManuallyChangedOnTimeOfAbsence(var Rec: Record "aWF - Time of Absence"; var xRec: Record "aWF - Time of Absence"; CurrFieldNo: Integer)
    begin
        if (Rec."HISReplacement by" <> xRec."HISReplacement by") and
           (CurrFieldNo = Rec.FieldNo("HISReplacement by"))
        then
            Rec."HISManually Changed" := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"aWF - Employee", OnAfterValidateEvent, Absent, false, false)]
    local procedure SetReplacementByAfterValidateAbsent(var Rec: Record "aWF - Employee"; var xRec: Record "aWF - Employee")
    var
        AWFTimeOfAbsence: Record "aWF - Time of Absence";
    begin
        if xRec.Absent = Rec.Absent then
            exit;

        if not Rec.Absent then
            Rec."Replacement by" := ''
        else begin
            AWFTimeOfAbsence.Reset();
            AWFTimeOfAbsence.SetRange("Employee Code", Rec.Code);
            AWFTimeOfAbsence.SetFilter("Absent From", '..%1', Today);
            AWFTimeOfAbsence.SetFilter("Absent To", '%1|%2..', 0D, Today);
            AWFTimeOfAbsence.SetFilter("HISReplacement by", '<>%1', '');
            if AWFTimeOfAbsence.FindFirst() then
                Rec."Replacement by" := AWFTimeOfAbsence."HISReplacement by";
        end;
    end;
}