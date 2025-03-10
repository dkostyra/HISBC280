report 50063 "HISWrite Budget Change Log"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Write Budget Change Log';
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem("Change Log Entry"; "Change Log Entry")
        {

            trigger OnPreDataItem()
            begin
                SetRange("Table No.", Database::KVSPSAJobPSPLine);
                SetRange("Field No.", PSPLine.FieldNo("Total Price (LCY)"));
                BudgetEntry.SetFilter("Change Log Entry No.", '<>%1', 0);

                if BudgetEntry.FindLast() then
                    SetFilter("Entry No.", '>%1', BudgetEntry."Change Log Entry No.");
                BudgetEntry.Reset();
            end;

            trigger OnAfterGetRecord()
            begin
                BudgetEntry.InsertNewRecord("Change Log Entry");
            end;
        }
    }

    labels { }

    var
        BudgetEntry: Record "HISJob Budget Change Log";
        PSPLine: Record KVSPSAJobPSPLine;
}
