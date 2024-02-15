#pragma implicitwith disable
codeunit 50013 "HISDC Find Work Package"
{
    // HIS Ticket#200046881

    TableNo = "CDC Document Value";

    trigger OnRun()
    var
        Document: Record "CDC Document";
        "Field": Record "CDC Template Field";
        CaptureMgt: Codeunit "CDC Capture Management";
        Comment: Record "CDC Document Comment";
        Text001: Label 'ToDo %1 identified.';
        Value: Record "CDC Document Value";
        Text002: Label 'ToDo for Vendor %1 could not be identified';
    begin
        if Rec."Value (Text)" = '' then
            exit;

        Document.Get(Rec."Document No.");
        if not Field.Get(Document."Template No.", Field.Type::Header, Rec.Code) then
            exit;

        if (not CaptureMgt.GetFieldValue(Document, Field, 0, Value)) then
            exit;

        if Rec."Value (Text)" <> '' then begin
            Rec."Value (Text)" := GetToDo(Rec."Value (Text)", Document."Source Record Name");
            Rec."Is Valid" := Rec."Value (Text)" <> '';
            Rec.Modify;
            if Rec."Is Valid" then
                Comment.Add(Document, Field, 0, Comment.Area::Capture, Comment."Comment Type"::Information, StrSubstNo(Text001, Rec."Value (Text)"))
            else
                Comment.Add(Document, Field, 0, Comment.Area::Capture, Comment."Comment Type"::Information, StrSubstNo(Text002, Document."Source Record Name"));
        end;
    end;

    local procedure GetToDo(pValue: Text[250]; pVendName: Text[250]) pToDO: Text[250]
    var
        BudgetLine: Record "KVSPSA Job Budget Line";
        Job: Record Job;
        Vendor: Record Vendor;
        lVendName: Text[250];
    begin
        if Job.Get(pValue) then begin
            pVendName := UpperCase(pVendName);
            pVendName := DelChr(pVendName, '=', ' ');
            BudgetLine.SetRange("Job No.", Job."No.");
            BudgetLine.SetFilter("Purchase By Vendor", '<>%1', '');
            if BudgetLine.FindSet then begin
                repeat
                    if Vendor.Get(BudgetLine."Purchase By Vendor") then begin
                        lVendName := UpperCase(Vendor.Name);
                        lVendName := DelChr(lVendName, '=', ' ');
                        if StrPos(pVendName, lVendName) <> 0 then
                            pToDO := BudgetLine."To-Do No.";
                    end;
                until BudgetLine.Next = 0;
            end;
        end;
    end;
}

#pragma implicitwith restore

