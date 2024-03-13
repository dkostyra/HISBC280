pageextension 50264 "HISKVSPSAZDE-Cards List" extends "KVSPSAZDE-Cards List"
{
    // #1..23
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     79           New Report-Printing Action
    actions
    {
        addfirst(Reporting)
        {
            action("HISTime Card")
            {
                ApplicationArea = All;
                Caption = 'Time Card';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ExtZDEHeaderLoc: Codeunit "HISExt. ZDE-Header";
                begin
                    // START KVS001.stw
                    ExtZDEHeaderLoc.PrintTVCard(Rec);
                    // STOP KVS001.stw
                end;
            }
            // ToDo : Print JobEntryPerEmployee
            // action("HISJob Time Entries")
            // {
            //     Caption = 'Job Time Entries';
            //     Image = "Report";
            //     Promoted = true;
            //     PromotedCategory = "Report";
            //     PromotedIsBig = true;

            //     trigger OnAction()
            //     var
            //         ExtZDEHeaderLoc: Codeunit "HISExt. ZDE-Header";
            //     begin
            //         // START KVS001.stw
            //         ExtZDEHeaderLoc.PrintJobEntryPerEmployee(Rec);
            //         // STOP KVS001.stw
            //     end;
            // }
            // action(HISAction50000)
            // {
            //     Caption = 'Job Time Entries';
            //     Image = "Report";
            //     Promoted = true;
            //     PromotedCategory = "Report";
            //     PromotedIsBig = true;

            //     trigger OnAction()
            //     var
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
