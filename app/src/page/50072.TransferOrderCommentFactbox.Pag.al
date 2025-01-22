page 50072 HISTransferOrderCommentFactbox
{
    Caption = 'Transfer Order Line Comment Factbox';
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Transfer Line";

    layout
    {
        area(Content)
        {
            field(Comment; Comment)
            {
                ShowCaption = false;
                MultiLine = true;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
        JobCommentLineText: Record KVSPSAPSPJobCommentLineText;
    begin
        Comment := '';
        JobBudgetLine.Reset();
        JobBudgetLine.SetRange("Job No.", Rec."KVSPSAJob No.");
        JobBudgetLine.SetRange(Active, true);
        JobBudgetLine.SetRange("Phase Code", Rec."KVSPSAPhase Code");
        JobBudgetLine.SetRange("Task Code", Rec."KVSPSATask Code");
        JobBudgetLine.SetRange("Step Code", Rec."KVSPSAStep Code");
        JobBudgetLine.SetRange("Line No.", Rec."KVSPSABudget Line No.");
        JobBudgetLine.SetRange("Work Package Code", Rec."KVSPSAWork Package Code");
        if not JobBudgetLine.FindFirst() then
            exit;

        JobCommentLineText.Reset();
        JobCommentLineText.SetRange("Table Name", JobCommentLineText."Table Name"::"Job Budget Line");
        JobCommentLineText.SetRange("Table Line", JobBudgetLine."PSP Line No.");
        JobCommentLineText.SetRange("No.", JobBudgetLine."Job No.");
        JobCommentLineText.SetRange("Version No.", JobBudgetLine."Version No.");
        JobCommentLineText.SetRange("Job Budget Name", JobBudgetLine."Job Budget Name");
        JobCommentLineText.SetRange("Budget Line No.", JobBudgetLine."Line No.");
        if not JobCommentLineText.FindSet() then
            exit;

        repeat
            if Comment <> '' then
                Comment += '\';
            Comment += JobCommentLineText.Comment;
        until JobCommentLineText.Next() = 0;
    end;

    var
        Comment: Text;
}