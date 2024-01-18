pageextension 50171 HISpageextension50171 extends "Reference Units"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     1015         new action: "Posting Setup"
    actions
    {
        addafter("Cost Rates Performance Source")
        {
            action("HIS&Posting Setup")
            {
                Caption = '&Posting Setup';
                Description = 'KVS NEw';
                Image = Setup;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Ref. Unit Posting Setup";
                RunPageLink = "Reference Unit Code" = FIELD (Code);
            }
        }
    }
}

