pageextension 50246 HISpageextension50246 extends "KVSPSAZDE-Card"
{
    // #1..49
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     79           New Report-Printing Action
    //                         85           Hide Reason Absence
    layout
    {
        modify(ReasonAbsenceCode)
        {
            Description = 'KVS Visibilty FALSE';
            Visible = false;
        }
    }
    actions
    {
        addfirst(reporting)
        {
            action("HISTime Card")
            {
                Caption = 'Time Card';
                Description = 'KVS New';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                var
                    _KVSLoc_: Boolean;
                    ExtZDEHeaderLoc: Codeunit "HISExt. ZDE-Header";
                begin
                    // START KVS001.stw
                    ExtZDEHeaderLoc.PrintTVCard(Rec);
                    // STOP KVS001.stw
                end;
            }
            // ToDo : PrintJobEntryPerEmployee
            // action("HISJob Ledger Entries")
            // {
            //     Caption = 'Job Ledger Entries';
            //     Description = 'KVS New';
            //     Image = "Report";
            //     Promoted = true;
            //     PromotedCategory = "Report";
            //     PromotedIsBig = true;

            //     trigger OnAction()
            //     var
            //         _KVSLoc_: Boolean;
            //         ExtZDEHeaderLoc: Codeunit "HISExt. ZDE-Header";
            //     begin
            //         // START KVS001.stw
            //         ExtZDEHeaderLoc.PrintJobEntryPerEmployee(Rec);
            //         // STOP KVS001.stw
            //     end;
            // }
            // action("HISJob Time Entries")
            // {
            //     Caption = 'Job Time Entries';
            //     Description = 'KVS New';
            //     Image = "Report";
            //     Promoted = true;
            //     PromotedCategory = "Report";
            //     PromotedIsBig = true;

            //     trigger OnAction()
            //     var
            //         _KVSLoc_: Boolean;
            //         ExtZDEHeaderLoc: Codeunit "HISExt. ZDE-Header";
            //     begin
            //         // START KVS001.stw
            //         ExtZDEHeaderLoc.PrintJobTimeEntryPerEmployee(Rec);
            //         // STOP KVS001.stw
            //     end;
            // }
        }
    }
}

