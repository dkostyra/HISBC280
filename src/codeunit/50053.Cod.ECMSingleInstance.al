codeunit 50053 "HISECM Single Instance"
{
    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        SuppressECM: Boolean;

    internal procedure SetSuppressECM(SuppressECMPar: Boolean)
    begin
        SuppressECM := SuppressECMPar;
    end;

    internal procedure GetSuppressECM(): Boolean
    begin
        exit(SuppressECM);
    end;
}

