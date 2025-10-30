reportextension 50015 "HISCustomer Detailed Aging" extends "Customer Detailed Aging"
{
    dataset
    {
        add("Cust. Ledger Entry")
        {
            column(HISJobNoText; GetJobNoText("Cust. Ledger Entry"."KVSPSAJob No."))
            {
            }
        }
    }

    local procedure GetJobNoText(JobNo: code[20]): text
    var
        JobLable: Label 'Job No.: %1';
    begin
        if JobNo <> '' then
            exit(StrSubstNo(JobLable, JobNo))
        else
            exit('');
    end;
}
