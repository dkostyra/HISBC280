#pragma implicitwith disable
codeunit 50019 "HISGuarantee - Reopen"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-01  TEN   1622        Guarantee Statements: Object created

    Permissions = TableData "CDC Purch. Doc. Match" = rimd;
    TableNo = "CDC Document";

    trigger OnRun()
    var
        PurchHeader: Record "Purchase Header";
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PostedWhseRcptHeaderLoc: Record "Posted Whse. Receipt Header";
        WhseRcptHeaderLoc: Record "Warehouse Receipt Header";
        PurchDocMatch: Record "CDC Purch. Doc. Match";
        PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
    begin
        case Rec.Status of
            Rec.Status::Open:
                Error(Text004, Rec.TableCaption);

            Rec.Status::Rejected:
                if not Confirm(StrSubstNo(Text003), true) then
                    Error('');
        end;

        Rec.DeleteComments(-1);

        Rec."Match Status" := Rec."Match Status"::Unmatched;
        Rec.Validate(Status, Rec.Status::Open);
        Rec.Validate(OK, false);
        Rec.Modify(true);
    end;

    var
        Text001: Label 'This document is already linked to %1 %2.\\Do you want to delete %1 %2 so this document can be reopened?';
        Text002: Label 'This document has already been posted and cannot be reopened.';
        Text003: Label 'Do you want to reopen the document?';
        Text004: Label '%1 is already open.';
        Text005: Label 'This document is already linked to %1 %2.\\Do you want to reopen the document anyway?';
}

#pragma implicitwith restore

