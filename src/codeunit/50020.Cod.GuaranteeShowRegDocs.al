codeunit 50020 "HISGuarantee - Show Reg. Docs."
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-01  TEN   1622        Guarantee Statements: Object created

    TableNo = "CDC Document";

    trigger OnRun()
    var
        GuaranteeStatement: Record "Guarantee Statement";
    begin
        TestField(Status, Status::Registered);
        if GuaranteeStatement.Get("Created Doc. No.") then
            PAGE.Run(PAGE::"Guarantee Statement Card", GuaranteeStatement)
    end;
}

