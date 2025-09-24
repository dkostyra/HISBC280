codeunit 50167 HISContiniaExpenseEventSub
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Per Diem-Post", OnAfterPostPerDiem, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostPerDiem(var PerDiem: Record "CEM Per Diem")
    var
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
    begin
        SAPPayrollDataManagement.FillPayrollDataBufferForCEMPerDiem(PerDiem."Continia User ID", PerDiem);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Settlement-Post", OnAfterExpensePostGenJnlLine2, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostSettlementExpense(Expense: Record "CEM Expense")
    var
        CEMPostingSetup: Record "CEM Posting Setup";
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
    begin
        SAPPayrollDataManagement.FillPayrollDataBufferForCEM(Expense."Continia User ID", CEMPostingSetup.Type::Expense, Expense."Document Date", Expense."Expense Type", Expense.Amount, Expense."Created Doc. ID");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Settlement-Post", OnAfterMileagePostGenJnlLine, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostSettlementMileage1(Mileage: Record "CEM Mileage")
    var
        CEMPostingSetup: Record "CEM Posting Setup";
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
    begin
        SAPPayrollDataManagement.FillPayrollDataBufferForCEM(Mileage."Continia User ID", CEMPostingSetup.Type::Mileage, Mileage."Posting Date", Mileage."Vehicle Code", Mileage."Amount (LCY)", Mileage."Created Doc. ID");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Settlement-Post", OnAfterMileagePostJobJnlLine, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostSettlementMileage2(Mileage: Record "CEM Mileage")
    var
        CEMPostingSetup: Record "CEM Posting Setup";
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
    begin
        SAPPayrollDataManagement.FillPayrollDataBufferForCEM(Mileage."Continia User ID", CEMPostingSetup.Type::Mileage, Mileage."Posting Date", Mileage."Vehicle Code", Mileage."Amount (LCY)", Mileage."Created Doc. ID");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Settlement-Post", OnAfterPostExpenseReportOnBeforeStopPreviewAndCommit, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostSettlementPerDiem(var ExpenseReport: Record "CEM Expense Header"; PostedSettlementNo: Code[20])
    var
        PerDiem: Record "CEM Per Diem";
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
    begin
        PerDiem.SetCurrentKey("Settlement No.", "Settlement Line No.");
        PerDiem.SetRange("Settlement No.", ExpenseReport."No.");
        if PerDiem.FindSet() then
            repeat
                SAPPayrollDataManagement.FillPayrollDataBufferForCEMPerDiem(PerDiem."Continia User ID", PerDiem);
            until PerDiem.Next() = 0;
    end;
}