pageextension 50307 "HISCRK Entry Part Account List" extends "CRK Entry Part Account List"
{
    actions
    {
        addafter("Voucher Lines")
        {
            action(HISKVS_TravelExpenseFixRate_Freilei)
            {
                ApplicationArea = All;
                Caption = 'Travel Expense fixed rate Freileitung';
                Description = 'KVS New';
                Image = Travel;

                trigger OnAction()
                var
                    CRKSetupLoc: Record "CRK Setup";
                    TravelExpensesMgtLoc: Codeunit "HISTravel Expenses Mgt.";
                begin
                    // START KVS001.stw
                    CRKSetupLoc.Get();
                    if CRKSetupLoc."HISTravel-Type Freileitung" <> Rec."Travel-Type" then
                        Error(C_KVS_TravelTypeErr, CRKSetupLoc."HISTravel-Type Freileitung")
                    else
                        TravelExpensesMgtLoc.TEFixRates(Rec);
                    // STOP KVS001.stw
                end;
            }
        }
    }

    var
        C_KVS_TravelTypeErr: Label 'This function is only available for travel-type %1.';
}
