codeunit 50201 "HISSAP Single Instance Mgt"
{
    SingleInstance = true;

    var
        HideIBANCheckDialog: Boolean;

    internal procedure GetHideDialogForIBANCheck(): Boolean
    begin
        exit(HideIBANCheckDialog);
    end;

    internal procedure SetHideDialogForIBANCheck(HideDialogPar: Boolean)
    begin
        HideIBANCheckDialog := HideDialogPar;
    end;
}
