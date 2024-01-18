codeunit 50029 "HISPurchase Order SI"
{
    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        goDescrDecision: Option " ","Keep Description","Overwrite Description";

    [Scope('Internal')]
    procedure SetDecision(poDescrDecision: Option " ","Keep Description","Overwrite Description")
    begin
        goDescrDecision := poDescrDecision;
    end;

    [Scope('Internal')]
    procedure GetDecision() Descision: Integer
    begin
        exit(goDescrDecision);
    end;
}

