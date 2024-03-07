codeunit 50128 "HISExt. Fixed Asset"
{
    var
        FASetup: Record "FA Setup";
        HasGotFASetup: Boolean;

    internal procedure CalculateHGBBookValue(var FixedAssetVar: Record "Fixed Asset"): Decimal
    var
        FADepreciationBookLoc: Record "FA Depreciation Book";
    begin
        GetFASetup();
        FADepreciationBookLoc.SetAutoCalcFields("Book Value");
        if not FADepreciationBookLoc.Get(FixedAssetVar."No.", FASetup."Default Depr. Book") then
            exit(0);
        if FADepreciationBookLoc."Disposal Date" > 0D then
            exit(0);
        exit(FADepreciationBookLoc."Book Value");
    end;

    local procedure GetFASetup()
    begin
        if HasGotFASetup then
            exit;
        FASetup.Get();
        HasGotFASetup := true;
    end;
}
