#pragma implicitwith disable
pageextension 50130 HISpageextension50130 extends "Responsibility Center List"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-02  stw     156          Add Action for Addition Rates
    // 
    // HIS
    // ---
    // 001 2022-05-17  DAKO    Merge        New Fields "Name 2", "Name 3", Global Dim's

    //Unsupported feature: Property Insertion (Permissions) on ""Responsibility Center List"(Page 5715)".

    layout
    {
        addafter("Location Code")
        {
            field("HISName 2"; Rec."Name 2")
            {
                Description = 'HIS';
                Visible = false;
                ApplicationArea = All;
            }
            // field("HISName 3"; "Name 3")
            // {
            //     Description = 'HIS';
            //     Visible = false;
            // }
            field("HISGlobal Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                Description = 'HIS';
                Visible = false;
                ApplicationArea = All;
            }
            field("HISGlobal Dimension 2 Code"; Rec."Global Dimension 2 Code")
            {
                Description = 'HIS';
                Visible = false;
                ApplicationArea = All;
            }
        }
    }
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
                    Caption = 'Job Addition Rates';
                    Description = 'KVS New';
                    Image = LineDiscount;
                    ApplicationArea = All;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    RunObject = Page "HISAddition Rates";
                    RunPageLink = "Responsibility Center" = FIELD(Code);
                    RunPageView = SORTING("Responsibility Center", "Job No.", "Addition Code", "Gen. Product Posting Group", "Starting Date");
                }
            }
        }
    }
}

#pragma implicitwith restore

