pageextension 50320 HISSalesLinesWBSPrepare extends KVSPSASalesLinesWBSPrepare
{
    layout
    {

    }
    actions
    {

        addafter(KVSPSAShowWBS)
        {
            action(HISSelectAll)
            {
                Caption = 'Select all';
                ApplicationArea = All;
                Image = Apply;
                ToolTip = 'Selects all for Transfer to Job';
                trigger OnAction()
                var
                    SalesLineWBSPrepare: Record KVSPSASalesLineWBSPrepare;
                begin
                    SalesLineWBSPrepare.CopyFilters(Rec);
                    if SalesLineWBSPrepare.FindSet(true) then
                        repeat
                            SalesLineWBSPrepare.Validate("Transfer To Job", true);
                            SalesLineWBSPrepare.Modify;
                        until SalesLineWBSPrepare.Next = 0;


                end;
            }
            action(HISUnSelectAll)
            {
                Caption = 'Unselect all';
                ApplicationArea = All;
                Image = UnApply;
                ToolTip = 'Unselects all for Transfer to Job';
                trigger OnAction()
                var
                    SalesLineWBSPrepare: Record KVSPSASalesLineWBSPrepare;
                begin
                    SalesLineWBSPrepare.CopyFilters(Rec);
                    if not SalesLineWBSPrepare.IsEmpty then
                        SalesLineWBSPrepare.ModifyAll("Transfer To Job", false);

                end;
            }

        }
        addfirst(Category_Process)
        {
            actionref(HISSelectAll_Promoted; HISSelectAll) { }
        }
        addlast(Category_Process)
        {
            actionref(HISUSelectAll_Promoted; HISUnSelectAll) { }
        }
    }


}
