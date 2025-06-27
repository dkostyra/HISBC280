codeunit 50117 HISHandymanSingleInstanceMgt
{
    SingleInstance = true;

    var
        GlobalHSID: Integer;
        GlobalHandymanLocation: Code[20];

    internal procedure SetHSID(HSID: Integer)
    begin
        GlobalHSID := HSID;
    end;

    internal procedure GetHSID(): Integer
    begin
        exit(GlobalHSID);
    end;

    internal procedure SetHandymanLocation(HandymanLocation: Code[20])
    begin
        GlobalHandymanLocation := HandymanLocation;
    end;

    internal procedure GetHandymanLocation(): Code[20]
    begin
        exit(GlobalHandymanLocation);
    end;
}