pageextension 50260 HISKVSPSAJobInventoryTake extends "KVSPSAJob Inventory Take"
{
    layout
    {
        addafter(CurrentlyAssignedQty)
        {
            field(LoationFilter; LocationFilter)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Location Filter';
                TableRelation = Location.Code;
                ToolTip = 'Specifies the location that will be used to filter the entries in the window.';

                trigger OnValidate()
                begin
                    Rec.SetFilter("Location Code", LocationFilter);
                    CurrPage.Update();
                end;
            }
        }
    }
    var
        LocationFilter: Text;
}