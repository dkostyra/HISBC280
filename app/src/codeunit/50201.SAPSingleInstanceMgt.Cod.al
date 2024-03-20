codeunit 50201 "HISSAP Single Instance Mgt"
{

    SingleInstance = true;

    var
        HideIBANCheckDialog: Boolean;

    internal procedure SetHideDialogForIBANCheck(HideDialogPar: Boolean)
    begin
        HideIBANCheckDialog := HideDialogPar;
    end;

    internal procedure GetHideDialogForIBANCheck(): Boolean
    begin
        exit(HideIBANCheckDialog);
    end;
}
