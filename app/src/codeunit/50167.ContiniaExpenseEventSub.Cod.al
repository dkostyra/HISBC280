codeunit 50167 HISContiniaExpenseEventSub
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Per Diem-Post", OnAfterPostPerDiem, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostPerDiem(var PerDiem: Record "CEM Per Diem")
    var
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
    begin
        SAPPayrollDataManagement.FillPayrollDataBufferForCEMPerDiem(PerDiem."Continia User ID", PerDiem);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Expense-Post", OnBeforePostExpense, '', false, false)]
    local procedure SetExpensePostOnBeforePostExpense(var Expense: Record "CEM Expense")
    var
        SingleInstanceManagement: Codeunit "HISSingleInstanceManagement";
    begin
        SingleInstanceManagement.SetExpensePost(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Settlement-Post", OnAfterExpensePostGenJnlLine2, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostSettlementExpense(Expense: Record "CEM Expense")
    var
        CEMPostingSetup: Record "CEM Posting Setup";
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
        SingleInstanceManagement: Codeunit "HISSingleInstanceManagement";
    begin
        if SingleInstanceManagement.GetExpensePost() then
            SAPPayrollDataManagement.FillPayrollDataBufferForCEM(Expense."Continia User ID", CEMPostingSetup.Type::Expense, Expense."Document Date", Expense."Expense Type", Expense.Amount, Expense."Created Doc. ID");
        SingleInstanceManagement.SetExpensePost(false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Settlement-Post", OnAfterPostExpenseReportOnBeforeStopPreviewAndCommit, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostSettlementPerDiem(var ExpenseReport: Record "CEM Expense Header"; PostedSettlementNo: Code[20])
    var
        Expense: Record "CEM Expense";
        Mileage: Record "CEM Mileage";
        PerDiem: Record "CEM Per Diem";
        CEMPostingSetup: Record "CEM Posting Setup";
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
    begin
        Expense.SetCurrentKey("Settlement No.", "Settlement Line No.");
        Expense.SetRange("Settlement No.", ExpenseReport."No.");
        if Expense.FindSet() then
            repeat
                SAPPayrollDataManagement.FillPayrollDataBufferForCEM(Expense."Continia User ID", CEMPostingSetup.Type::Expense, Expense."Document Date", Expense."Expense Type", Expense.Amount, Expense."Created Doc. ID");
            until Expense.Next() = 0;

        Mileage.SetCurrentKey("Settlement No.", "Settlement Line No.");
        Mileage.SetRange("Settlement No.", ExpenseReport."No.");
        if Mileage.FindSet() then
            repeat
                SAPPayrollDataManagement.FillPayrollDataBufferForCEM(Mileage."Continia User ID", CEMPostingSetup.Type::Mileage, Mileage."Registration Date", Mileage."Vehicle Code", Mileage."Amount (LCY)", Mileage."Created Doc. ID");
            until Mileage.Next() = 0;

        PerDiem.SetCurrentKey("Settlement No.", "Settlement Line No.");
        PerDiem.SetRange("Settlement No.", ExpenseReport."No.");
        if PerDiem.FindSet() then
            repeat
                SAPPayrollDataManagement.FillPayrollDataBufferForCEMPerDiem(PerDiem."Continia User ID", PerDiem);
            until PerDiem.Next() = 0;
    end;
}