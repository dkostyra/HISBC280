codeunit 50128 "HISExt. Fixed Asset"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-02  stw     66           New Function added
    //                                      -  CalculateBookValue


    trigger OnRun()
    begin
    end;

    var
        FASetup: Record "FA Setup";
        HasGotFASetup: Boolean;

    [Scope('Internal')]
    procedure CalculateHGBBookValue(var FixedAssetVar: Record "Fixed Asset"): Decimal
    var
        FADepreciationBookLoc: Record "FA Depreciation Book";
    begin
        GetFASetup;
        FADepreciationBookLoc.SetAutoCalcFields("Book Value");
        if not FADepreciationBookLoc.Get(FixedAssetVar."No.", FASetup."Default Depr. Book") then begin
            exit(0);
        end;
        if FADepreciationBookLoc."Disposal Date" > 0D then begin
            exit(0);
        end;
        exit(FADepreciationBookLoc."Book Value");
    end;

    local procedure GetFASetup()
    begin
        if HasGotFASetup then begin
            exit;
        end;
        FASetup.Get;
        HasGotFASetup := true;
    end;
}

