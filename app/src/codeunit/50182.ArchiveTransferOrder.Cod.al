// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-08-16  DK      200188890   Umlagerungsauftragsarchiv
codeunit 50182 HISArchiveTransferOrder
{
    // ---------------------------------------------------------------
    // Public API
    // ---------------------------------------------------------------

    procedure ArchiveTransferOrder(TransferHeader: Record "Transfer Header")
    var
        ArchiveHeader: Record HISTransferOrderArchiveHeader;
        ArchiveLine: Record HISTransferOrderArchiveLine;
        TransferLine: Record "Transfer Line";
        NextVersionNo: Integer;
    begin
        NextVersionNo := GetNextVersionNo(TransferHeader."No.");

        ArchiveHeader.Init();
        ArchiveHeader."No." := TransferHeader."No.";
        ArchiveHeader."Version No." := NextVersionNo;
        ArchiveHeader."Archived Date" := CurrentDateTime();
        ArchiveHeader."Archived By" := CopyStr(UserId(), 1, MaxStrLen(ArchiveHeader."Archived By"));
        CopyHeaderFields(TransferHeader, ArchiveHeader);
        ArchiveHeader.Insert();

        CopyRecordLinks(TransferHeader.RecordId(), ArchiveHeader.RecordId());

        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        if TransferLine.FindSet() then
            repeat
                ArchiveLine.Init();
                ArchiveLine."Document No." := TransferLine."Document No.";
                ArchiveLine."Version No." := NextVersionNo;
                ArchiveLine."Line No." := TransferLine."Line No.";
                CopyLineFields(TransferLine, ArchiveLine);
                ArchiveLine.Insert();
            until TransferLine.Next() = 0;
    end;

    // ---------------------------------------------------------------
    // Event Subscriber — automatisch beim Buchen des Umlagerungseingangs
    // ---------------------------------------------------------------
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforeInsertTransRcptHeader, '', false, false)]
    local procedure OnBeforeInsertTransRcptHeader(var TransRcptHeader: Record "Transfer Receipt Header"; TransHeader: Record "Transfer Header"; CommitIsSuppressed: Boolean; var Handled: Boolean)
    begin
        ArchiveTransferOrder(TransHeader);
    end;

    /*
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforeDeleteOneTransferHeader, '', false, false)]
        local procedure OnBeforeDeleteOneTransferHeader(TransferHeader: Record "Transfer Header"; var DeleteOne: Boolean; TransferReceiptHeader: Record "Transfer Receipt Header")
        begin
            ArchiveTransferOrder(TransferHeader);
        end;
    */
    /*    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforeTransferOrderPostReceipt, '', false, false)]
        local procedure OnBeforeTransferOrderPostReceipt(var TransferHeader: Record "Transfer Header")
        begin
            ArchiveTransferOrder(TransferHeader);
        end;
    */
    // ---------------------------------------------------------------
    // Private helpers
    // ---------------------------------------------------------------

    local procedure GetNextVersionNo(TransferOrderNo: Code[20]): Integer
    var
        ArchiveHeader: Record HISTransferOrderArchiveHeader;
    begin
        ArchiveHeader.SetRange("No.", TransferOrderNo);
        if ArchiveHeader.FindLast() then
            exit(ArchiveHeader."Version No." + 1);
        exit(1);
    end;

    local procedure CopyRecordLinks(FromRecordId: RecordId; ToRecordId: RecordId)
    var
        FromRecordLink: Record "Record Link";
        ToRecordLink: Record "Record Link";
        NextLinkId: Integer;
    begin
        FromRecordLink.SetRange("Record ID", FromRecordId);
        if not FromRecordLink.FindSet() then
            exit;

        repeat
            ToRecordLink.Init();
            ToRecordLink.TransferFields(FromRecordLink);
            ToRecordLink."Record ID" := ToRecordId;
            NextLinkId := GetNextRecordLinkId();
            ToRecordLink."Link ID" := NextLinkId;
            ToRecordLink.Insert();
        until FromRecordLink.Next() = 0;
    end;

    local procedure GetNextRecordLinkId(): Integer
    var
        RecordLink: Record "Record Link";
    begin
        if RecordLink.FindLast() then
            exit(RecordLink."Link ID" + 1);
        exit(1);
    end;

    local procedure CopyHeaderFields(TransferHeader: Record "Transfer Header"; var ArchiveHeader: Record HISTransferOrderArchiveHeader)
    begin
        ArchiveHeader."Transfer-from Code" := TransferHeader."Transfer-from Code";
        ArchiveHeader."Transfer-from Name" := TransferHeader."Transfer-from Name";
        ArchiveHeader."Transfer-from Name 2" := TransferHeader."Transfer-from Name 2";
        ArchiveHeader."Transfer-from Address" := TransferHeader."Transfer-from Address";
        ArchiveHeader."Transfer-from Address 2" := TransferHeader."Transfer-from Address 2";
        ArchiveHeader."Transfer-from City" := TransferHeader."Transfer-from City";
        ArchiveHeader."Transfer-from County" := TransferHeader."Transfer-from County";
        ArchiveHeader."Trsf.-from Country/Region Code" := TransferHeader."Trsf.-from Country/Region Code";
        ArchiveHeader."Transfer-from Post Code" := TransferHeader."Transfer-from Post Code";
        ArchiveHeader."Transfer-from Contact" := TransferHeader."Transfer-from Contact";
        ArchiveHeader."Transfer-to Code" := TransferHeader."Transfer-to Code";
        ArchiveHeader."Transfer-to Name" := TransferHeader."Transfer-to Name";
        ArchiveHeader."Transfer-to Name 2" := TransferHeader."Transfer-to Name 2";
        ArchiveHeader."Transfer-to Address" := TransferHeader."Transfer-to Address";
        ArchiveHeader."Transfer-to Address 2" := TransferHeader."Transfer-to Address 2";
        ArchiveHeader."Transfer-to City" := TransferHeader."Transfer-to City";
        ArchiveHeader."Transfer-to County" := TransferHeader."Transfer-to County";
        ArchiveHeader."Trsf.-to Country/Region Code" := TransferHeader."Trsf.-to Country/Region Code";
        ArchiveHeader."Transfer-to Post Code" := TransferHeader."Transfer-to Post Code";
        ArchiveHeader."Transfer-to Contact" := TransferHeader."Transfer-to Contact";
        ArchiveHeader."In-Transit Code" := TransferHeader."In-Transit Code";
        ArchiveHeader."Posting Date" := TransferHeader."Posting Date";
        ArchiveHeader."Shipment Date" := TransferHeader."Shipment Date";
        ArchiveHeader."Receipt Date" := TransferHeader."Receipt Date";
        ArchiveHeader.Status := TransferHeader.Status;
        ArchiveHeader."Shortcut Dimension 1 Code" := TransferHeader."Shortcut Dimension 1 Code";
        ArchiveHeader."Shortcut Dimension 2 Code" := TransferHeader."Shortcut Dimension 2 Code";
        ArchiveHeader."Shipping Agent Code" := TransferHeader."Shipping Agent Code";
        ArchiveHeader."Shipping Agent Service Code" := TransferHeader."Shipping Agent Service Code";
        ArchiveHeader."Shipping Time" := TransferHeader."Shipping Time";
        ArchiveHeader."No. Series" := TransferHeader."No. Series";
        ArchiveHeader."Last Shipment No." := TransferHeader."Last Shipment No.";
        ArchiveHeader."Last Receipt No." := TransferHeader."Last Receipt No.";
        ArchiveHeader."Assigned User ID" := TransferHeader."Assigned User ID";
        // HIS-Felder
        ArchiveHeader."HISShip-to Customer No." := TransferHeader."HISShip-to Customer No.";
        ArchiveHeader."HISShip-to Customer Address" := TransferHeader."HISShip-to Customer Address";
        ArchiveHeader.HISWorkStatus := TransferHeader.HISWorkStatus;
        ArchiveHeader."HISShipping Contact" := TransferHeader."HISShipping Contact";
    end;

    local procedure CopyLineFields(TransferLine: Record "Transfer Line"; var ArchiveLine: Record HISTransferOrderArchiveLine)
    begin
        ArchiveLine."Item No." := TransferLine."Item No.";
        ArchiveLine.Quantity := TransferLine.Quantity;
        ArchiveLine."Unit of Measure" := TransferLine."Unit of Measure";
        ArchiveLine."Unit of Measure Code" := TransferLine."Unit of Measure Code";
        ArchiveLine."Qty. to Ship" := TransferLine."Qty. to Ship";
        ArchiveLine."Qty. Shipped" := TransferLine."Quantity Shipped";
        ArchiveLine."Qty. to Receive" := TransferLine."Qty. to Receive";
        ArchiveLine."Qty. Received" := TransferLine."Quantity Received";
        ArchiveLine."Transfer-from Code" := TransferLine."Transfer-from Code";
        ArchiveLine."Transfer-to Code" := TransferLine."Transfer-to Code";
        ArchiveLine."In-Transit Code" := TransferLine."In-Transit Code";
        ArchiveLine."Shipment Date" := TransferLine."Shipment Date";
        ArchiveLine."Receipt Date" := TransferLine."Receipt Date";
        ArchiveLine.Description := TransferLine.Description;
        ArchiveLine."Description 2" := TransferLine."Description 2";
        ArchiveLine."Shortcut Dimension 1 Code" := TransferLine."Shortcut Dimension 1 Code";
        ArchiveLine."Shortcut Dimension 2 Code" := TransferLine."Shortcut Dimension 2 Code";
        ArchiveLine."Variant Code" := TransferLine."Variant Code";
        ArchiveLine."Qty. per Unit of Measure" := TransferLine."Qty. per Unit of Measure";
        ArchiveLine."Quantity (Base)" := TransferLine."Quantity (Base)";
        ArchiveLine."Qty. to Ship (Base)" := TransferLine."Qty. to Ship (Base)";
        ArchiveLine."Qty. Shipped (Base)" := TransferLine."Qty. Shipped (Base)";
        ArchiveLine."Qty. to Receive (Base)" := TransferLine."Qty. to Receive (Base)";
        ArchiveLine."Qty. Received (Base)" := TransferLine."Qty. Received (Base)";
        ArchiveLine."Shipping Agent Code" := TransferLine."Shipping Agent Code";
        ArchiveLine."Shipping Agent Service Code" := TransferLine."Shipping Agent Service Code";
        ArchiveLine."Shipping Time" := TransferLine."Shipping Time";
        // KVSPSA-Felder
        ArchiveLine.KVSPSAJobNo := TransferLine."KVSPSAJob No.";
        ArchiveLine.KVSPSAWorkPackageCode := TransferLine."KVSPSAWork Package Code";
        ArchiveLine.KVSPSAPhaseCode := TransferLine."KVSPSAPhase Code";
        ArchiveLine.KVSPSATaskCode := TransferLine."KVSPSATask Code";
        ArchiveLine.KVSPSAStepCode := TransferLine."KVSPSAStep Code";
        ArchiveLine.KVSPSABudgetLineNo := TransferLine."KVSPSABudget Line No.";
        // HIS-Felder
        ArchiveLine."HISShip-to Customer No." := TransferLine."HISShip-to Customer No.";
        ArchiveLine."HISShip-to Address Code" := TransferLine."HISShip-to Address Code";
        ArchiveLine."HISKVSPSATo-Do No." := TransferLine."HISKVSPSATo-Do No.";
        ArchiveLine."HISPosition No." := TransferLine."HISPosition No.";
        ArchiveLine."HISError/Notice" := TransferLine."HISError/Notice";
    end;
}
