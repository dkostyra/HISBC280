pageextension 50155 "HISPurchase Agent Activities" extends "Purchase Agent Activities"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     92           Insert "Purchase Quotes" - New Group, Copied New Quote Action
    layout
    {
        addfirst(content)
        {
            cuegroup("HISPurchase Quotes")
            {
                Caption = 'Purchase Quotes';
                Description = 'KVS New';
                field(HISControl50000; Rec."HISPurchase Quotes")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                    DrillDownPageId = "Purchase Quotes";
                }

                // action("HISNew Purchase Quote")
                // {
                //     Caption = 'New Purchase Quote';
                //     RunObject = Page "Purchase Quote";
                //                     RunPageMode = Create;
                //                     ToolTip = 'Prepare a request for quote';
                // }

                actions
                {
                    action("HISNew Purchase Quote")
                    {
                        ApplicationArea = All;
                        Caption = 'New Purchase Quote';
                        RunObject = page "Purchase Quote";
                        RunPageMode = Create;
                        ToolTip = 'Prepare a request for quote';
                    }
                }
            }
        }
    }
    actions
    {
        // modify("""Pre-arrival Follow-up on Purchase Orders""(Control 9).""New Purchase Quote""")
        // {
        //     //Unsupported feature: Property Modification (Name) on ""Pre-arrival Follow-up on Purchase Orders"(Control 9)."New Purchase Quote"(Action 3)".

        //     Description = 'KVS: Moved Action';
        //     Visible = false;
        //     Enabled = false;
        // }
    }
}
