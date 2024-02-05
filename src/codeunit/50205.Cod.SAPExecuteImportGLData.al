codeunit 50205 "HISSAP Execute Import G/L Data"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     134          Created


    trigger OnRun()
    begin
    end;

    var
        C_XMLError: Label 'The imported XML structure could not be transfered.';

    procedure ImportData(var AccUnitPar: Code[10]; var ImportGeneralLedgerDataVar: XMLport "HISImport General Ledger Data"): Boolean
    var
        SAPIncomingHRCockpitDataLoc: Codeunit "SAP Incoming HR Cockpit Data";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        UserSetupLoc: Record "User Setup";
    begin
        SAPInterfaceSetupLoc.Get;
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            SAPInterfaceSetupLoc.TestField("SAP Interface active", true);
            exit(false);
        end else begin
            if SAPInterfaceSetupLoc."Accounting Unit" <> AccUnitPar then begin
                SAPInterfaceSetupLoc.TestField("Accounting Unit", AccUnitPar);
                exit(false);
            end;
        end;

        UserSetupLoc.Get(UserId);
        if not UserSetupLoc."HISSAP Interface Administrator" then begin
            UserSetupLoc.TestField("HISSAP Interface Administrator", true);
            exit(false);
        end;

        if not ImportGeneralLedgerDataVar.Import then begin
            Error(C_XMLError);
            exit(false);
        end;
        exit(true);
    end;
}

