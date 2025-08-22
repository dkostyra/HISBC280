codeunit 50167 HISContiniaExpenseEventSub
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Expense-Post", OnAfterPostExpense, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostExpense(var Expense: Record "CEM Expense"; sender: Codeunit "CEM Expense-Post")
    var
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
        CEMPostingSetup: Record "CEM Posting Setup";
    begin
        SAPPayrollDataManagement.FillPayrollDataBufferForCEM(Expense."Continia User ID", CEMPostingSetup.Type::Expense, Expense."Document Date", Expense."Expense Type", Expense.Amount);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Mileage-Post", OnAfterPostMileage, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostMileage(var Mileage: Record "CEM Mileage")
    var
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
        CEMPostingSetup: Record "CEM Posting Setup";
    begin
        SAPPayrollDataManagement.FillPayrollDataBufferForCEM(Mileage."Continia User ID", CEMPostingSetup.Type::Mileage, Mileage."Posting Date", Mileage."Vehicle Code", Mileage."Amount (LCY)");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CEM Per Diem-Post", OnAfterPostPerDiem, '', false, false)]
    local procedure FillPayrollDataBufferForCEMOnAfterPostPerDiem(var PerDiem: Record "CEM Per Diem")
    var
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
    begin
        SAPPayrollDataManagement.FillPayrollDataBufferForCEMPerDiem(PerDiem."Continia User ID", PerDiem);
    end;
}