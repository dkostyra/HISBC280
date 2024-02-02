#pragma implicitwith disable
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
        GuaranteeStatement: Record "HISGuarantee Statement";
    begin
        Rec.TestField(Status, Rec.Status::Registered);
        if GuaranteeStatement.Get(Rec."Created Doc. No.") then
            PAGE.Run(PAGE::"HISGuarantee Statement Card", GuaranteeStatement)
    end;
}

#pragma implicitwith restore

