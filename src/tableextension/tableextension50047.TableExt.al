tableextension 50047 HIStableextension50047 extends "Gen. Product Posting Group"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     957          New Field "Use Indirect Cost %"
    fields
    {
        field(50500; "HISUse Indirect Cost %"; Boolean)
        {
            Caption = 'Use Indirect Cost %';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';

            trigger OnValidate()
            var
                AdditionRateLoc: Record "Addition Rate";
                ItemLoc: Record Item;
                Item2Loc: Record Item;
            begin
                // START KVS001.stw
                if "Use Indirect Cost %" then begin
                    AdditionRateLoc.SetRange("Gen. Product Posting Group", Code);
                    if not AdditionRateLoc.IsEmpty then begin
                        if not Confirm(KVS_RatesExistQst, false, TableCaption, Code) then begin
                            Error('');
                        end;
                    end;
                end else begin
                    ItemLoc.Reset;
                    ItemLoc.SetRange("Gen. Prod. Posting Group", Code);
                    ItemLoc.SetFilter("Indirect Cost %", '<>0');
                    if ItemLoc.FindSet(false, false) then begin
                        if not Confirm(KVS_UpdateItemsQst, false, TableCaption, Code) then begin
                            Error('');
                        end;
                        ItemLoc.LockTable;
                        repeat
                            Item2Loc := ItemLoc;
                            Item2Loc.Validate("Indirect Cost %", 0);
                            Item2Loc.Modify(true);
                        until ItemLoc.Next = 0;
                    end;
                end;
                // STOP KVS001.stw
            end;
        }
    }

    var
        KVS_RatesExistQst: Label 'Addition Rates for %1 %2 exists. If you continue, an addition might be calculated twice. Do you want to continue?';
        KVS_UpdateItemsQst: Label 'There exists items with Indirect Cost %. If you continue, this value will be reset to zero in all items with %1 %2. Do you want to continue?';
}

