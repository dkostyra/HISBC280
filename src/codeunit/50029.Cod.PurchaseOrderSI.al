codeunit 50029 "HISPurchase Order SI"
{
    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        goDescrDecision: Option " ","Keep Description","Overwrite Description";

    internal procedure SetDecision(poDescrDecision: Option " ","Keep Description","Overwrite Description")
    begin
        goDescrDecision := poDescrDecision;
    end;

    internal procedure GetDecision() Descision: Integer
    begin
        exit(goDescrDecision);
    end;
}

