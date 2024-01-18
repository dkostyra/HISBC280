codeunit 50204 "HISSAP Execute Import HR Data"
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

    procedure RunImport(var AccUnitPar: Code[10]; var ImportHRCockpitDataVar: XMLport "Import HR Cockpit Data"): Boolean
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
        if not UserSetupLoc."SAP Interface Administrator" then begin
            UserSetupLoc.TestField("SAP Interface Administrator", true);
            exit(false);
        end;

        if not ImportHRCockpitDataVar.Import then begin
            Error(C_XMLError);
            exit(false);
        end;
        exit(true);
    end;
}

