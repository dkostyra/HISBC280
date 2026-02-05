// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-05  AnMa    200169576   Correction ReportUsage

pageextension 50001 HISCompanyInformation extends "Company Information"
{
    layout
    {
        addafter("Home Page")
        {
#pragma warning disable AW0009
            field("HISCertificate Picture"; Rec."HISCertificate Picture")
#pragma warning restore AW0009
            {
                ApplicationArea = All;
            }
            field("HISIC-Partnercode"; Rec."HISIC-Partnercode") { ApplicationArea = All; }
            field("HISHouse Number"; Rec."HISHouse Number") { ApplicationArea = All; }
            field("HISFloor Number"; Rec."HISFloor Number") { ApplicationArea = All; }
            field("HISRoom Number"; Rec."HISRoom Number") { ApplicationArea = All; }
        }
        addlast(KVSKBADocumentsGroup)
        {
            group(HISDocumentSettings)
            {
                Caption = 'HIS Document Settings', Comment = 'HIS Belegeinstellungen';

                field(HISMasterDocLayoutVariant; Rec.HISMasterDocLayoutVariant) { ApplicationArea = All; }
                field(HISMasterDocFooterVariant; Rec.HISMasterDocFooterVariant) { ApplicationArea = All; }
                field(HISMasterDocLogoPaddingLeft; Rec.HISMasterDocLogoPaddingLeft) { ApplicationArea = All; }
                field(HISPurchOrderHeaderExtTextCode; Rec.HISPurchOrderHeaderExtTextCode) { ApplicationArea = All; }
                field(HISPurchOrderFooterExtTextCode; Rec.HISPurchOrderFooterExtTextCode) { ApplicationArea = All; }
                field(HISHideCompanyAddress; Rec.HISHideCompanyAddress) { ApplicationArea = All; }
                field(HISHideVATInfoInDocLines; Rec.HISHideVATInfoInDocLines) { ApplicationArea = All; }
                field(HISEnableAdvEntriesOnInv; Rec.HISEnableAdvEntriesOnInv) { ApplicationArea = All; }
                field(HISPrintAddAddrBeforeDocLine; Rec.HISPrintAddAddrBeforeDocLine) { ApplicationArea = All; }
            }
        }
        addlast("User Experience")
        {
            field("HISWarning Message Text"; Rec."HISWarning Message Text") { ApplicationArea = all; }
            field(HISWarningMessageActive; Rec.HISWarningMessageActive) { ApplicationArea = all; }
        }
    }
    actions
    {
        addafter("Report Layouts")
        {
            action(HISCompanyLocations)
            {
                ApplicationArea = All;
                Caption = 'Company Locations';
                Image = Home;
                RunObject = page "HISCompany Location List";
            }
            action(HISSetMasterReportSelections)
            {
                ApplicationArea = All;
                Caption = 'Set Master Layout Report Selection';
                Image = SelectReport;
                trigger OnAction()
                begin
                    UpdateReportSelections();
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref(HISCompanyLocations_Promoted; HISCompanyLocations) { }
        }
    }

    local procedure UpdateReportSelection(ReportUsage: Enum Microsoft.Foundation.Reporting."Report Selection Usage"; ReportID: Integer)
    var
        ReportSelection: Record "Report Selections";
    begin
        ReportSelection.SetRange(Usage, ReportUsage);
        if ReportSelection.FindFirst() then begin
            ReportSelection.Validate("Report ID", ReportID);
            ReportSelection.Modify();
        end;
    end;

    local procedure UpdateReportSelections(): Code[250]
    var
        ReportUsage: Enum Microsoft.Foundation.Reporting."Report Selection Usage";
    begin
        if not Confirm('Do you really want to set Master Layouts to all Report Usages?') then
            exit;
        UpdateReportSelection(ReportUsage::KVSPSAPostedJobShipment, 5026248);
        UpdateReportSelection(ReportUsage::KVSPSAJobShipment, 5026249);
        UpdateReportSelection(ReportUsage::"S.Quote", 5048921);
        UpdateReportSelection(ReportUsage::"S.Order", 5048922);
        UpdateReportSelection(ReportUsage::"S.Invoice", 5048924);
        UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Invoice", 5048924);
        UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Cl.Cr.Memo", 5048924);
        UpdateReportSelection(ReportUsage::"S.Shipment", 5048926);
        UpdateReportSelection(ReportUsage::"S.Blanket", 5048927);
        UpdateReportSelection(ReportUsage::"S.Arch.Quote", 5048928);
        UpdateReportSelection(ReportUsage::"S.Arch.Order", 5048929);
        UpdateReportSelection(ReportUsage::"S.Return", 5048931);
        UpdateReportSelection(ReportUsage::"P.Quote", 5048932);
        UpdateReportSelection(ReportUsage::"P.Order", 5048933);
        UpdateReportSelection(ReportUsage::"P.Invoice", 5048935);
        UpdateReportSelection(ReportUsage::"P.Cr.Memo", 5048936);
        UpdateReportSelection(ReportUsage::"P.Receipt", 5048937);
        UpdateReportSelection(ReportUsage::"P.Blanket", 5048938);
        UpdateReportSelection(ReportUsage::"P.Arch.Quote", 5048939);
        UpdateReportSelection(ReportUsage::"P.Arch.Order", 5048940);
        UpdateReportSelection(ReportUsage::"P.Ret.Shpt.", 5048941);
        UpdateReportSelection(ReportUsage::"P.Return", 5048942);
        UpdateReportSelection(ReportUsage::"SM.Quote", 5048945);
        UpdateReportSelection(ReportUsage::"SM.Order", 5048946);
        UpdateReportSelection(ReportUsage::"SM.Invoice", 5048947);
        UpdateReportSelection(ReportUsage::"SM.Credit Memo", 5048948);
        UpdateReportSelection(ReportUsage::"SM.Shipment", 5048949);
        UpdateReportSelection(ReportUsage::"SM.Contract Quote", 5048951);
        UpdateReportSelection(ReportUsage::"SM.Contract", 5048952);
        UpdateReportSelection(ReportUsage::"Phys.Invt.Order", 5048954);

        UpdateReportSelection(ReportUsage::"S.Cr.Memo", 5048925);
        UpdateReportSelection(ReportUsage::"Pro Forma S. Invoice", 5048923);
        UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Cr.Memo", 5048925);
        // Start HIS Ticket#200169576
        //UpdateReportSelection(ReportUsage::HISSalesProFormaCreditMemo, 5048925);
        UpdateReportSelection(ReportUsage::KVSKBASalesProFormaCrMemo, 5048925);
        // Start HIS Ticket#200169576
    end;
}
