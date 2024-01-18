codeunit 50022 "HISGuarantee - Val. Guarantee"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-01  TEN   1622        Guarantee Statements: Object created

    TableNo = "CDC Document Value";

    trigger OnRun()
    var
        Document: Record "CDC Document";
        GuaranteeMgt: Codeunit "Guarantee Mgt.";
    begin
        Document.Get("Document No.");

        if "Updated By User" then begin
            // Need to get Document again to prevent 'Another user has modified this record' error as CaptureMgt.UpdateFieldValue
            // could have modified the Document
            Document.Get("Document No.");
            GuaranteeMgt.UpdateFieldsFromGuarantee(Document);
        end;
    end;
}

