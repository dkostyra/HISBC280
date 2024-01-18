codeunit 50053 "HISECM Single Instance"
{
    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        SuppressECM: Boolean;

    [Scope('Internal')]
    procedure SetSuppressECM(SuppressECMPar: Boolean)
    begin
        SuppressECM := SuppressECMPar;
    end;

    [Scope('Internal')]
    procedure GetSuppressECM(): Boolean
    begin
        exit(SuppressECM);
    end;
}

