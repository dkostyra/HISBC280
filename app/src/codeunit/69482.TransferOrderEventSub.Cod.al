// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-05-07  AnMa    200182120   Objekt neu erstellt, Druck KTR und Teil-Akt. der Umlagerungszeile

codeunit 69482 HISTransferOrderEventSub
{
    // MasterDoc Transfer Order Event Subscriber
    var
        CompanyInformation: Record "Company Information";
        HISMasterDocReportMgt: Codeunit HISMasterDocReportMgt;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;
        AddInfoTeilAkt: label 'Sub-activity: ', comment = 'Teil.-Akt.: ';

    [EventSubscriber(ObjectType::Report, Report::KVSKBATransferOrder, OnAfterAddDocumentLine, '', false, false)]
    local procedure OnAfterAddDocumentLine(var DocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary; var DocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary; var DocumentHeader: Record "Transfer Header"; var DocumentLine: Record "Transfer Line"; var MasterDoc: Codeunit KVSKBAMasterDoc)
    var
        KVSPSAStep: Record KVSPSAStep;
        Dimension: Record Dimension;
        GLSetup: Record "General Ledger Setup";
    begin
        if HISMasterDocSingleInstMgt.GetTransferOrderPrintAddInfoDocLine() then begin
            HISMasterDocSingleInstMgt.InitDocumentInfo();

            HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInformation);
            case CompanyInformation.HISMasterDocLayoutVariant of
                CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme:
                    begin
                        GLSetup.Get();
                        if Dimension.Get(GLSetup."Global Dimension 2 Code") then
                            HISMasterDocReportMgt.AddAddInfoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, Dimension.Name + ': ', DocumentLine."Shortcut Dimension 2 Code");
                        if KVSPSAStep.get(DocumentLine."KVSPSAJob No.", DocumentLine."KVSPSAStep Code") then
                            HISMasterDocReportMgt.AddAddInfoLine(MasterDoc, DocumentHeaderBuffer, DocumentLineBuffer, AddInfoTeilAkt, KVSPSAStep.Description);
                    end;
            end;
        end;
    end;
}
