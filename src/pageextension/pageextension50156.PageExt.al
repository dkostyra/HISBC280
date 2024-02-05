pageextension 50156 HISpageextension50156 extends "Item Planning FactBox"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     1019         Insert new field "BinInventory"
    //                         1058         Insert filter '<>*WAGEN'
    layout
    {
        addafter("Dampener Quantity")
        {
            field(HISBinContent; BinContentTxt)
            {
                Caption = 'Bin Content';
                Description = 'KVS New';
                ApplicationArea = All;
            }
        }
    }

    var
        _KVS_: Boolean;
        BinContentTxt: Text;


    //Unsupported feature: Code Insertion on "OnAfterGetRecord".

    trigger OnAfterGetRecord()
    begin

        // START KVS001.stw
        BinContentTxt := GetBinContent;
        // STOP KVS00.stw

    end;

    local procedure _KVSF_()
    begin
    end;

    local procedure GetBinContent(): Text
    var
        _KVS_: Boolean;
        BinContentLoc: Record "Bin Content";
    begin
        // START KVS001.stw
        BinContentLoc.Reset;
        BinContentLoc.SetRange("Item No.", Rec."No.");
        BinContentLoc.SetFilter("Bin Code", '<>%1', '*WAGEN');
        BinContentLoc.SetAutoCalcFields(Quantity);
        if not BinContentLoc.FindFirst then begin
            exit('');
        end;
        exit(StrSubstNo('%1 : %2', BinContentLoc."Bin Code", BinContentLoc.Quantity));
        // STOP KVS001.stw
    end;
}

