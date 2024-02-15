#pragma implicitwith disable
codeunit 50022 "HISGuarantee - Val. Guarantee"
{
    TableNo = "CDC Document Value";

    trigger OnRun()
    var
        Document: Record "CDC Document";
        GuaranteeMgt: Codeunit "HISGuarantee Mgt.";
    begin
        Document.Get(Rec."Document No.");

        if Rec."Updated By User" then begin
            // Need to get Document again to prevent 'Another user has modified this record' error as CaptureMgt.UpdateFieldValue
            // could have modified the Document
            Document.Get(Rec."Document No.");
            GuaranteeMgt.UpdateFieldsFromGuarantee(Document);
        end;
    end;
}

#pragma implicitwith restore

