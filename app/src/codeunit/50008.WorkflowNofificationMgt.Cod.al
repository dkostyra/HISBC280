codeunit 50008 "HISWorkflow Nofification Mgt."
{
    local procedure WriteNoteForPublicWorkflowComment(var ToDo: Record "aWF - To-do"; MyNoteText: Text)
    var
        AWFWorkflow: Record "aWF - Workflow";
        User: Record User;
        AWFTargetAssgntURIMgt: Codeunit "aWF - Target Asgmt. URI Mgt.";
        AWFWKFLMiscManagement: Codeunit "aWF - WKFL Misc. Management";
        AssignRecRef: RecordRef;
        HideDialog, Notify : Boolean;
        UserNameTextLbl: Label '-- %1 --', Locked = true;
        MyStringChar1: Text[1];
        MyDescription: Text[250];
        MyUrl: Text[1024];
    begin
        // Based on WriteNoteForPublicWorkflowComment in Codeunit 5128027
        if not AWFWorkflow.Get(ToDo."Workflow Code") then
            exit;

        MyStringChar1[1] := 10;

        User.Get(UserSecurityId());
        MyNoteText :=
          StrSubstNo(UserNameTextLbl, User."Full Name") + MyStringChar1 +
          MyNoteText;

        HideDialog := false;
        Notify := false;
        AssignRecRef.Get(AWFWorkflow."Assigned To RecordID");
        MyUrl := copystr(AWFTargetAssgntURIMgt.PickRecordAndBuildURI(AssignRecRef, HideDialog), 1, 250);
        AssignRecRef.Get(AWFWorkflow."Assigned To RecordID");
        MyDescription := Format(AssignRecRef.RecordId);
        if ToDo."Copy Comment as Note to User" <> '' then
            Notify := true;
        AWFWKFLMiscManagement.AddLinkNote(AssignRecRef, MyUrl, MyDescription, MyNoteText, Notify, ToDo."Copy Comment as Note to User");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"aWF - Wkfl Notification Mgt.", OnSendMailBySMTPBeforeSMTPMailCreateMessage, '', false, false)]
    local procedure CustomizeMailSubjectBeforeCreateSMTPMail(Todo: Record "aWF - To-do"; var Subject: Text)
    var
        AWFToDoTemplate: Record "aWF - To-do Template";
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        DocumentNo: Code[20];
        PurchaseDocumentType: Enum "Purchase Document Type";
        SalesDocumentType: Enum "Sales Document Type";
        DocumentType: Text;
    begin
        AWFToDoTemplate.Get(Todo."Reference Type No.", Todo."Template Code");
        if AWFToDoTemplate."HISE-Mail Subject" <> '' then begin
            DocumentNo := '';
            DocumentType := '';
            if Todo."Reference Type No." in [Database::"Sales Header", Database::"Purchase Header"] then begin
                RecordRef.Get(Todo."Assigned To RecordID");
                FieldRef := RecordRef.Field(3); // Document No.
                DocumentNo := FieldRef.Value;
                FieldRef := RecordRef.Field(1); // Document Type
                if Todo."Reference Type No." = Database::"Sales Header" then begin
                    Evaluate(SalesDocumentType, FieldRef.Value);
                    SalesHeader.Get(SalesDocumentType, DocumentNo);
                    DocumentType := Format(SalesHeader."Document Type");
                end else begin
                    Evaluate(PurchaseDocumentType, FieldRef.Value);
                    PurchaseHeader.Get(PurchaseDocumentType, DocumentNo);
                    DocumentType := Format(PurchaseHeader."Document Type");
                end;
            end;
            Subject := StrSubstNo(AWFToDoTemplate."HISE-Mail Subject", Todo."Workflow Code", DocumentType, DocumentNo);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"aWF - To-do Management", OnCalcWorkflowStatusEnd, '', false, false)]
    local procedure CreateRecordNotesOnAfterCalcWorkflowStatus(var Todo: Record "aWF - To-do")
    var
        AWFToDoTemplate: Record "aWF - To-do Template";
        AWFWorkflowCommentLine: Record "aWF - Workflow Comment Line";
        User: Record User;
        FieldExaminationTxt: Label '-- %1: %2: field examination completed by %3 --';
        ManualCompleteTxt: Label '-- %1: %2: manual completion by %3 --';
        CommentText, FinishedBy : Text;
        CRStringChar, LFStringChar : Text[1];
    begin
        if not Todo.Closed or
           not GuiAllowed or
           not (Todo."To-do Type" in [Todo."To-do Type"::"Manual Completion", Todo."To-do Type"::"Field Examination"])
        then
            exit;
        AWFToDoTemplate.Get(Todo."Reference Type No.", Todo."Template Code");
        if not AWFToDoTemplate."HISShow in Notes" then
            exit;

        CRStringChar[1] := 13;
        LFStringChar[1] := 10;

        AWFWorkflowCommentLine.SetRange(Type, AWFWorkflowCommentLine.Type::"To-do Template");
        AWFWorkflowCommentLine.SetRange("Reference Type No.", AWFToDoTemplate."Reference Type No.");
        AWFWorkflowCommentLine.SetRange(Code, AWFToDoTemplate.Code);
        AWFWorkflowCommentLine.SetRange("Text Type", AWFWorkflowCommentLine."Text Type"::Comment);
        AWFWorkflowCommentLine.SetRange("HISShow in Notes", true);
        if AWFWorkflowCommentLine.FindSet(false) then begin
            CommentText += CRStringChar + LFStringChar;
            repeat
                CommentText += AWFWorkflowCommentLine."Preview Text" + CRStringChar + LFStringChar;
            until AWFWorkflowCommentLine.Next() = 0;
        end;

        User.Get(UserSecurityId());
        FinishedBy := User."Full Name";

        case Todo."To-do Type" of
            Todo."To-do Type"::"Manual Completion":

                WriteNoteForPublicWorkflowComment(Todo, StrSubstNo(ManualCompleteTxt, Todo."No.", Todo.Description, FinishedBy) + CommentText);
            Todo."To-do Type"::"Field Examination":

                WriteNoteForPublicWorkflowComment(Todo, StrSubstNo(FieldExaminationTxt, Todo."No.", Todo.Description, FinishedBy) + CommentText);
        end;
    end;
}
