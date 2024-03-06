codeunit 50205 "HISSAP Execute Import G/L Data"
{
    var
        C_XMLError: Label 'The imported XML structure could not be transfered.';

    procedure ImportData(var AccUnitPar: Code[10]; var ImportGeneralLedgerDataVar: XmlPort "HISImport General Ledger Data"): Boolean
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        UserSetupLoc: Record "User Setup";
    begin
        SAPInterfaceSetupLoc.Get();
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            SAPInterfaceSetupLoc.TestField("SAP Interface active", true);
            exit(false);
        end else
            if SAPInterfaceSetupLoc."Accounting Unit" <> AccUnitPar then begin
                SAPInterfaceSetupLoc.TestField("Accounting Unit", AccUnitPar);
                exit(false);
            end;

        UserSetupLoc.Get(UserId);
        if not UserSetupLoc."HISSAP Interface Administrator" then begin
            UserSetupLoc.TestField("HISSAP Interface Administrator", true);
            exit(false);
        end;

        if not ImportGeneralLedgerDataVar.Import() then begin
            Error(C_XMLError);
            exit(false);
        end;
        exit(true);
    end;
}
