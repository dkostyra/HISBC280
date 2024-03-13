#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
pageextension 50236 "HISKVSPSAFC Hist. Data" extends "KVSPSAFC Hist. Data"
{
    // #1..18
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     50           Add Budget Line No, Detail Line No.
    //                         54           Add Addition Fields
    layout
    {
        addafter(PSPVersionNo)
        {
            field("HISBudget Line No."; Rec."HISBudget Line No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(AmountLCY)
        {
            field("HISOverhead Level 1 (LCY)"; Rec."HISOverhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISOverhead Level 2 (LCY)"; Rec."HISOverhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISAdministrationOverhead(LCY)"; Rec."HISAdministrationOverhead(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISSales Overhead (LCY)"; Rec."HISSales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISRisk Overhead (LCY)"; Rec."HISRisk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISInterest Overhead (LCY)"; Rec."HISInterest Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISTotalCostwithOverhead (LCY)"; Rec."HISTotalCostwithOverhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(Description2)
        {
            field("HISJob Forecast Line No."; Rec."Job Forecast Line No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
        }
    }
}
#pragma warning disable AL0432 // TODO: - // ToDo : Forecast