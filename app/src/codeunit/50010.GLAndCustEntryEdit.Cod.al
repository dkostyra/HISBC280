codeunit 50010 HISGLAndCustEntryEdit
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Cust. Entry-Edit", OnBeforeCustLedgEntryModify, '', false, false)]
    local procedure TransferHISDueDate(var CustLedgEntry: Record "Cust. Ledger Entry"; FromCustLedgEntry: Record "Cust. Ledger Entry")
    begin
        CustLedgEntry."HISDue Date adjusted" := FromCustLedgEntry."HISDue Date adjusted";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"G/L Entry-Edit", OnBeforeGLLedgEntryModify, '', false, false)]
    local procedure TransferHISMarkers(var GLEntry: Record "G/L Entry"; FromGLEntry: Record "G/L Entry")
    begin
        GLEntry.HISMark1 := FromGLEntry.HISMark1;
        GLEntry.HISMark2 := FromGLEntry.HISMark2;
    end;
}
