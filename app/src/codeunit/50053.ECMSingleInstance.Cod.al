codeunit 50053 "HISECM Single Instance"
{
    SingleInstance = true;

    var
        SuppressECM: Boolean;

    internal procedure GetSuppressECM(): Boolean
    begin
        exit(SuppressECM);
    end;

    internal procedure SetSuppressECM(SuppressECMPar: Boolean)
    begin
        SuppressECM := SuppressECMPar;
    end;
}
