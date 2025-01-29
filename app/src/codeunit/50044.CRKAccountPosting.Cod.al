// TODO HIS Reisekosten Neues Modul Continia?
codeunit 50044 HISCRKAccountPosting
{
    local procedure TransferPostedPartAccounts(TEPostedAccount: Record "CRK Posted Account")
    var
        CRKPostedPartAccount: Record "CRK Posted Part Account";
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
    begin
        CRKPostedPartAccount.Reset();
        CRKPostedPartAccount.SetRange("Account No.", TEPostedAccount."No.");
        if CRKPostedPartAccount.FindSet(true) then
            repeat
                SAPPayrollDataManagement.FillPayrollDataBuffer(CRKPostedPartAccount."Account No.", CRKPostedPartAccount."Part Account No.", false);
            until CRKPostedPartAccount.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CRK Account Posting", OnAfterPostAccount, '', false, false)]
    local procedure TransferPostedAccountToSAP(TEPostedAccount: Record "CRK Posted Account")
    var
        SAPPayrollDataManagement: Codeunit "HISSAP Payroll Data Management";
    begin
        case TEPostedAccount."Account State" of
            TEPostedAccount."Account State"::Posted:
                TransferPostedPartAccounts(TEPostedAccount);
            TEPostedAccount."Account State"::Reversed:
                begin
                    TEPostedAccount.TestField("Account No.");
                    SAPPayrollDataManagement.FillPayrollDataBuffer(TEPostedAccount."Account No.", 0, true);
                end;
        end;
    end;
}