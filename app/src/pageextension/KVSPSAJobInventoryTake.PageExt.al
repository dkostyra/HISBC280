pageextension 50260 "HISKVSPSAJob Inventory Take" extends "KVSPSAJob Inventory Take"
{
    layout
    {
        addafter(CurrentlyAssignedQty)
        {
            field(LoationFilter; LocationFilter)
            {
                ApplicationArea = Basic, Suite;
                TableRelation = Location.Code;
                Caption = 'Location Filter';
                ToolTip = 'Specifies the location that will be used to filter the entries in the window.';

                trigger OnValidate()
                var
                    FilterTokens: Codeunit "Filter Tokens";
                begin
                    FilterTokens.MakeDateFilter(LocationFilter);
                    Rec.SetFilter("Location Code", LocationFilter);
                    CurrPage.Update();
                end;
            }
        }
    }
    var
        LocationFilter: Text;
}