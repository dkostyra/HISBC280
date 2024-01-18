codeunit 50125 "HISExt. CRK Part Account"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     (LUDU)       Bugfixing


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5050255, 'OnAfterValidateEvent', 'Job No./Customer', false, false)]
    local procedure ValidateShortcutDimensionsAfterValidate(var Rec: Record "CRK Part Account"; var xRec: Record "CRK Part Account"; CurrFieldNo: Integer)
    begin
        Rec.Validate("Shortcut Dimension 1 Code");
        Rec.Validate("Shortcut Dimension 2 Code");
    end;

    [EventSubscriber(ObjectType::Table, 5050255, 'OnBeforeGetHeaderData', '', false, false)]
    local procedure FilLEmployeeNoOnBeforeGetHeaderData(var pPartAcc: Record "CRK Part Account"; pAcc: Record "CRK Account")
    begin
        if pPartAcc."Employee No." = '' then begin
            pPartAcc."Employee No." := pAcc."Employee-No.";
        end;
    end;
}

