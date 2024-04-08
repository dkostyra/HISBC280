tableextension 50047 "HISGen.Product Posting Group" extends "Gen. Product Posting Group"
{
    fields
    {
        field(50500; "HISUseIndirectCost%"; Boolean)
        {
            Caption = 'Use Indirect Cost %';
            DataClassification = CustomerContent;


            trigger OnValidate()
            var
                AdditionRateLoc: Record HISAdditionRate;
                Item, WorkingItem : Record Item;
            begin
                if "HISUseIndirectCost%" then begin
                    AdditionRateLoc.SetRange(GeneralProductPostingGroup, Code);
                    if not AdditionRateLoc.IsEmpty then
                        if not Confirm(RatesExistQst, false, TableCaption, Code) then
                            Error('');
                end else begin
                    Item.Reset();
                    Item.SetRange("Gen. Prod. Posting Group", Code);
                    Item.SetFilter("Indirect Cost %", '<>0');
                    if Item.FindSet(false) then begin
                        if not Confirm(UpdateItemsQst, false, TableCaption, Code) then
                            Error('');
                        Item.LockTable();
                        repeat
                            WorkingItem := Item;
                            WorkingItem.Validate("Indirect Cost %", 0);
                            WorkingItem.Modify(true);
                        until Item.Next() = 0;
                    end;
                end;
            end;
        }
    }

    trigger OnBeforeRename()
    var
        NewAdditionRate, ExistingAdditionRate : Record HISAdditionRate;
    begin
        ExistingAdditionRate.SetRange(GeneralProductPostingGroup, xRec.Code);
        if ExistingAdditionRate.FindSet(true) then
            repeat
                NewAdditionRate := ExistingAdditionRate;
                NewAdditionRate.GeneralProductPostingGroup := Rec.Code;
                NewAdditionRate.Insert(false);
                ExistingAdditionRate.Delete(false);
            until ExistingAdditionRate.Next() = 0;
    end;

    trigger OnAfterDelete()
    var
        AdditionRate: Record HISAdditionRate;
        CompanyNotHandledErr: Label 'Company wide Writing is not implemented. Please check, if necessary.';
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName() then
            Error(CompanyNotHandledErr);

        AdditionRate.Reset();
        AdditionRate.SetRange(GeneralProductPostingGroup, Rec.Code);
        AdditionRate.DeleteAll(true);
    end;

    var
        RatesExistQst: Label 'Addition Rates for %1 %2 exists. If you continue, an addition might be calculated twice. Do you want to continue?';
        UpdateItemsQst: Label 'There exists items with Indirect Cost %. If you continue, this value will be reset to zero in all items with %1 %2. Do you want to continue?';
}
