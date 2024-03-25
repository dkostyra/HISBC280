pageextension 50307 "HISCRK Entry Part Account List" extends "CRK Entry Part Account List"
{
    actions
    {
        addbefore(Splitting)
        {
            action(HISTravelExpenseFixRateFreilei)
            {
                ApplicationArea = All;
                Caption = 'Travel Expense fixed rate Freileitung';

                Image = Travel;

                trigger OnAction()
                var
                    CRKSetup: Record "CRK Setup";
                    TravelExpensesMgt: Codeunit "HISTravel Expenses Mgt.";
                    C_KVS_TravelTypeErr: Label 'This function is only available for travel-type %1.';
                begin
                    CRKSetup.Get();
                    if CRKSetup."HISTravel-Type Freileitung" <> Rec."Travel-Type" then
                        Error(C_KVS_TravelTypeErr, CRKSetup."HISTravel-Type Freileitung");

                    TravelExpensesMgt.TEFixRates(Rec);
                end;
            }
        }
    }
}
