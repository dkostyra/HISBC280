pageextension 50307 HISpageextension50307 extends "CRK Entry Part Account List"
{
    // #1..31
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     217          New Action "Reisepauschalen"
    layout
    {

    }
    actions
    {


        addafter("Voucher Lines")
        {
            action(HISKVS_TravelExpenseFixRate_Freilei)
            {
                Caption = 'Travel Expense fixed rate Freileitung';
                Description = 'KVS New';
                Image = Travel;

                trigger OnAction()
                var
                    _KVSLoc_: Boolean;
                    CRKSetupLoc: Record "CRK Setup";
                    TravelExpensesMgtLoc: Codeunit "hisTravel Expenses Mgt.";
                begin
                    // START KVS001.stw
                    CRKSetupLoc.Get;
                    if CRKSetupLoc."hisTravel-Type Freileitung" <> Rec."Travel-Type" then begin
                        Error(C_KVS_TravelTypeErr, CRKSetupLoc."hisTravel-Type Freileitung");
                    end else begin
                        TravelExpensesMgtLoc.TEFixRates(Rec);
                    end;
                    // STOP KVS001.stw
                end;
            }
        }

    }



    var
        RecalcMealDeductionVisible: Boolean;
        C_KVS_TravelTypeErr: Label 'This function is only available for travel-type %1.';



}

