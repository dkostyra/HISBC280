codeunit 50204 "HISSAP Execute Import HR Data"
{
    var
        C_XMLError: Label 'The imported XML structure could not be transfered.';

    procedure RunImport(AccUnitPar: Code[10]; var ImportHRCockpitDataVar: XmlPort "HISImport HR Cockpit Data"): Boolean
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        HisMgt: Codeunit "HIS Management";
        IncomingRequestLabel: Label 'Web Service Connection established';
        CallingXMLPortLabel: Label 'Calling XMLPort HISImport HR Cockpit Data';
        XMLPortErrorLabel: Label 'XMLPort Error: %1';
        XMLPortSuccess: Label 'XMLPort Success';
    begin
        HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, Enum::HISSAPActionType::Transfer, IncomingRequestLabel, 0);
        Commit();
        SAPInterfaceSetupLoc.Get();
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            SAPInterfaceSetupLoc.TestField("SAP Interface active", true);
            exit(false);
        end else
            if SAPInterfaceSetupLoc."Accounting Unit" <> AccUnitPar then begin
                SAPInterfaceSetupLoc.TestField("Accounting Unit", AccUnitPar);
                exit(false);
            end;

        SAPInterfaceSetupLoc.CheckInterfaceAdmin();
        HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, Enum::HISSAPActionType::Transfer, CallingXMLPortLabel, 0);
        Commit();
        if not ImportHRCockpitDataVar.Import() then begin
            HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, Enum::HISSAPActionType::Transfer, StrSubstNo(XMLPortErrorLabel, C_XMLError), 0);
            Commit();
            Error(C_XMLError);
        end;
        HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, Enum::HISSAPActionType::Transfer, XMLPortSuccess, 0);
        Commit();
    end;
}
