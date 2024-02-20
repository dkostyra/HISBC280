pageextension 50129 HISpageextension50129 extends "Responsibility Center Card"
{
    // #1..17
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-02  stw     156          Add Action for Addition Rates
    actions
    {
        addafter("&Resp. Ctr.")
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'KVS NEw';

                action(HISJobAdditionRates)
                {
                    ApplicationArea = All;
                    Caption = 'Job Addition Rates';
                    Description = 'KVS New';
                    Image = LineDiscount;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    RunObject = page "HISAddition Rates";
                    RunPageLink = "Responsibility Center" = field(Code);
                    RunPageView = sorting("Responsibility Center", "Job No.", "Addition Code", "Gen. Product Posting Group", "Starting Date");
                }
            }
        }
    }
}
