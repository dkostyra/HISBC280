codeunit 50201 "HISSAP Single Instance Mgt"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     131          Created

    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        HideIBANCheckDialog: Boolean;
        HideHRInsertConfirm: Boolean;

    internal procedure SetHideDialogForIBANCheck(HideDialogPar: Boolean)
    begin
        HideIBANCheckDialog := HideDialogPar;
    end;

    internal procedure GetHideDialogForIBANCheck(): Boolean
    begin
        exit(HideIBANCheckDialog);
    end;

    internal procedure SetHideHRCockpitInsertConfirm(HideConfirmDialogPar: Boolean)
    begin
        HideHRInsertConfirm := HideConfirmDialogPar;
    end;

    internal procedure GetHideHRCockpitInsertConfirm(): Boolean
    begin
        exit(HideHRInsertConfirm);
    end;
}

