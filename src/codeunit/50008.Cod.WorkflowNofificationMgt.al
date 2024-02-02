codeunit 50008 "HISWorkflow Nofification Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     1428         Created
    //                         1466         New Functions:
    //                                      - CreateRecordNotesOnAfterCalcWorkflowStatus
    //                                      - WriteNoteForPublicWorkflowComment


    trigger OnRun()
    begin
    end;

    var
        ManualCompleteTxt: Label '-- %1: %2: manual completion by %3 --';
        FieldExaminationTxt: Label '-- %1: %2: field examinatino completed by %3 --';
        UserNameTextLbl: Label '-- %1 --';
    // ToDo : Workflow Notification CustomizeMailSubject
    // [EventSubscriber(ObjectType::Codeunit, 5128411, 'OnSendMailBySMTPBeforeSMTPMailCreateMessage', '', false, false)]
    // local procedure CustomizeMailSubjectBeforeCreateSMTPMail(var SenderName: Text; var SenderAddress: Text; var RecipientAddress: Text; var Subject: Text; var Body: Text; var aWFNotifiBodyTextBufferKeywordTemp: Record "aWF - Notifi. Body Text Buffer" temporary; var aWFNotifiBodyTextBufferCommentTemp: Record "aWF - Notifi. Body Text Buffer" temporary; Todo: Record "aWF - To-do"; xTodo: Record "aWF - To-do"; TodoStatusName: Text[30]; xTodoStatusName: Text[30]; UrlRTCSource: Text; UrlRTCTodo: Text; UrlWebClientSource: Text; UrlWebClientTodo: Text; RepetitionofNotification: Integer)
    // var
    //     TemplateLoc: Record "aWF - To-do Template";
    //     RecRefLoc: RecordRef;
    //     FieldRefLoc: FieldRef;
    //     DocumentNoLoc: Code[20];
    //     DocTypeLoc: Text;
    //     SalesHeaderLoc: Record "Sales Header";
    //     PurchaseHeaderLoc: Record "Purchase Header";
    // begin
    //     TemplateLoc.Get(Todo."Reference Type No.", Todo."Template Code");
    //     if TemplateLoc."HISE-Mail Subject" <> '' then begin
    //         DocumentNoLoc := '';
    //         DocTypeLoc := '';
    //         if Todo."Reference Type No." in [DATABASE::"Sales Header", DATABASE::"Purchase Header"] then begin
    //             RecRefLoc.Get(Todo."Assigned To RecordID");
    //             FieldRefLoc := RecRefLoc.Field(3); // Document No.
    //             DocumentNoLoc := FieldRefLoc.Value;
    //             FieldRefLoc := RecRefLoc.Field(1); // Document Type
    //             if Todo."Reference Type No." = DATABASE::"Sales Header" then begin
    //                 SalesHeaderLoc.Get(FieldRefLoc.Value, DocumentNoLoc);
    //                 DocTypeLoc := Format(SalesHeaderLoc."Document Type");
    //             end else begin
    //                 PurchaseHeaderLoc.Get(FieldRefLoc.Value, DocumentNoLoc);
    //                 DocTypeLoc := Format(PurchaseHeaderLoc."Document Type");
    //             end;
    //         end;
    //         Subject := StrSubstNo(TemplateLoc."HISE-Mail Subject", Todo."Workflow Code", DocTypeLoc, DocumentNoLoc);
    //     end;
    // end;

    [EventSubscriber(ObjectType::Codeunit, 5128002, 'OnCalcWorkflowStatusEnd', '', false, false)]
    local procedure CreateRecordNotesOnAfterCalcWorkflowStatus(var Todo: Record "aWF - To-do")
    var
        TodoTemplateLoc: Record "aWF - To-do Template";
        RecordLinkLoc: Record "Record Link";
        FinishedByLoc: Text;
        CommentTextLoc: Text;
        UserLoc: Record User;
        CommentLineLoc: Record "aWF - Workflow Comment Line";
        CRStringChar: Text[1];
        LFStringChar: Text[1];
    begin
        if not Todo.Closed or
           not GuiAllowed or
           not (Todo."To-do Type" in [Todo."To-do Type"::"Manual Completion", Todo."To-do Type"::"Field Examination"])
        then
            exit;
        TodoTemplateLoc.Get(Todo."Reference Type No.", Todo."Template Code");
        if not TodoTemplateLoc."HISShow in Notes" then
            exit;

        CRStringChar[1] := 13;
        LFStringChar[1] := 10;

        CommentLineLoc.SetRange(Type, CommentLineLoc.Type::"To-do Template");
        CommentLineLoc.SetRange("Reference Type No.", TodoTemplateLoc."Reference Type No.");
        CommentLineLoc.SetRange(Code, TodoTemplateLoc.Code);
        CommentLineLoc.SetRange("Text Type", CommentLineLoc."Text Type"::Comment);
        CommentLineLoc.SetRange("HISShow in Notes", true);
        if CommentLineLoc.FINDSET(FALSE) then begin
            CommentTextLoc += CRStringChar + LFStringChar;
            repeat
                CommentTextLoc += CommentLineLoc.Text + CRStringChar + LFStringChar;
            until CommentLineLoc.Next = 0;
        end;

        UserLoc.Get(UserSecurityId);
        FinishedByLoc := UserLoc."Full Name";

        case Todo."To-do Type" of
            Todo."To-do Type"::"Manual Completion":
                begin
                    WriteNoteForPublicWorkflowComment(Todo, StrSubstNo(ManualCompleteTxt, Todo."No.", Todo.Description, FinishedByLoc) + CommentTextLoc);
                end;
            Todo."To-do Type"::"Field Examination":
                begin
                    WriteNoteForPublicWorkflowComment(Todo, StrSubstNo(FieldExaminationTxt, Todo."No.", Todo.Description, FinishedByLoc) + CommentTextLoc);
                end;
        end;
    end;

    local procedure WriteNoteForPublicWorkflowComment(var ToDo: Record "aWF - To-do"; MyNoteText: Text)
    var
        Workflow: Record "aWF - Workflow";
        UserLoc: Record User;
        AssignRecRef: RecordRef;
        WKFLMiscManagement: Codeunit "aWF - WKFL Misc. Management";
        TargetAssgntURIMgt: Codeunit "aWF - Target Asgmt. URI Mgt.";
        MyUrl: Text[1024];
        MyDescription: Text[250];
        HideDialog: Boolean;
        Notify: Boolean;
        MyStringChar1: Text[1];
    begin
        // Based on WriteNoteForPublicWorkflowComment in Codeunit 5128027
        with ToDo do begin
            if not Workflow.Get("Workflow Code") then
                exit;

            MyStringChar1[1] := 10;

            UserLoc.Get(UserSecurityId);
            MyNoteText :=
              StrSubstNo(UserNameTextLbl, UserLoc."Full Name") + MyStringChar1 +
              MyNoteText;

            HideDialog := false;
            Notify := false;
            AssignRecRef.Get(Workflow."Assigned To RecordID");
            MyUrl := TargetAssgntURIMgt.PickRecordAndBuildURI(AssignRecRef, HideDialog);
            AssignRecRef.Get(Workflow."Assigned To RecordID");
            MyDescription := Format(AssignRecRef.RecordId);
            if "Copy Comment as Note to User" <> '' then
                Notify := true;
            WKFLMiscManagement.AddLinkNote(AssignRecRef, MyUrl, MyDescription, MyNoteText, Notify, "Copy Comment as Note to User");
        end;
    end;
}

