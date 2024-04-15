tableextension 50074 HISResponsibilityCenter extends "Responsibility Center"
{
    trigger OnBeforeRename()
    var
        NewAdditionRate, ExistingAdditionRate : Record HISAdditionRate;
    begin
        ExistingAdditionRate.SetRange(ResponsibilityCenter, xRec.Code);
        if not ExistingAdditionRate.FindSet(true) then
            exit;

        repeat
            NewAdditionRate := ExistingAdditionRate;
            NewAdditionRate.ResponsibilityCenter := Rec.Code;
            NewAdditionRate.Insert(false);
        until ExistingAdditionRate.Next() = 0;
        ExistingAdditionRate.DeleteAll(false);
    end;
}