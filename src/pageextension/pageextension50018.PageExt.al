#pragma implicitwith disable
pageextension 50018 HISpageextension50018 extends "Assembly BOM"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     1042         Insert field Item."Description 2"
    layout
    {
        addafter(Description)
        {
            field(HISItemDescription2; Item."Description 2")
            {
                Caption = 'Description 2';
                Editable = false;
                ApplicationArea = All;
            }
        }
    }

    var
        _KVSV_: Boolean;
        Item: Record Item;

    local procedure _KVSF_()
    begin
    end;

    local procedure GetItem()
    begin
        // START KVS001.stw
        if Rec.Type = Rec.Type::Item then begin
            if not Item.Get(Rec."No.") then begin
                Item.Init;
            end;
        end else begin
            Item.Init;
        end;
        // STOP KVS001.stw
    end;
}

#pragma implicitwith restore

