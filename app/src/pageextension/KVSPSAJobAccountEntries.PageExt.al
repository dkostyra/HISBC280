pageextension 50221 "HISKVSPSA Job Account Entries" extends "KVSPSA Job Account Entries"
{
    layout
    {
        addafter("Total Price")
        {
            field("HISOverhead Level 1 (LCY)"; JobAccountEntryAdd."HISOverhead Level 1 (LCY)")
            {
                ApplicationArea = All;
            }
            field("HISOverhead Level 2 (LCY)"; JobAccountEntryAdd."HISOverhead Level 2 (LCY)")
            {
                ApplicationArea = All;
            }
            field("HISAdministrationOverhead(LCY)"; JobAccountEntryAdd."HISAdministrationOverhead(LCY)")
            {
                ApplicationArea = All;
            }
            field("HISSales Overhead (LCY)"; JobAccountEntryAdd."HISSales Overhead (LCY)")
            {
                ApplicationArea = All;
            }
            field("HISRisk Overhead (LCY)"; JobAccountEntryAdd."HISRisk Overhead (LCY)")
            {
                ApplicationArea = All;
            }
            field("HISInterest Overhead (LCY)"; JobAccountEntryAdd."HISInterest Overhead (LCY)")
            {
                ApplicationArea = All;
            }
            field("HISTotalCostwithOverhead (LCY)"; JobAccountEntryAdd."HISTotalCostwithOverhead (LCY)")
            {
                ApplicationArea = All;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.GetAdditionEntry(JobAccountEntryAdd);
    end;

    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
}
