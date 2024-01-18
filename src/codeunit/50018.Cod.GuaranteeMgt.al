codeunit 50018 "HISGuarantee Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-01  TEN   1622        Guarantee Statements: Object created


    trigger OnRun()
    begin
    end;

    var
        MoreGuarantessMsg: Label 'There are more than one matching Guarantees. Please select the right Guarantee or specify more details.';
        NoGuarantee: Label 'There is no matching Guarantee.';
        DeviationGuarantee: Label 'Imported Value "%1" for field "%2" differs from the value "%3" in the guarantee statement. The value from the guarantee statement is used.';

    [Scope('Internal')]
    procedure GetGuaranteeNo(var Document: Record "CDC Document"): Code[20]
    var
        CaptureMgt: Codeunit "CDC Capture Management";
        "Field": Record "CDC Template Field";
    begin
        exit(CopyStr(CaptureMgt.GetText(Document, Field.Type::Header, 'BÜRGSCHAFT', 0), 1, 20));
    end;

    [Scope('Internal')]
    procedure AutoMatch(var Document: Record "CDC Document")
    var
        Template: Record "CDC Template";
        "Field": Record "CDC Template Field";
        Comment: Record "CDC Document Comment";
        GuaranteeOrderNo: Code[20];
        SourceNo: Code[20];
        GuaranteeType: Code[20];
        IsVendor: Boolean;
        GuaranteeStatement: Record "Guarantee Statement";
        Field2: Record "CDC Template Field";
        CaptureMgt: Codeunit "CDC Capture Management";
        TemplateField: Record "CDC Template Field";
    begin
        Template.Get(Document."Template No.");

        IsVendor := Template."Source Record Table ID" = DATABASE::Vendor;
        if IsVendor then begin
            GuaranteeOrderNo := GetGuaranteeOrderNo(Document);
            GuaranteeStatement.SetRange(Type, GuaranteeStatement.Type::Vendor);
            if GuaranteeOrderNo <> '' then begin
                GuaranteeStatement.SetRange("Order No.", GuaranteeOrderNo);
            end;
        end else begin
            GuaranteeStatement.SetRange(Type, GuaranteeStatement.Type::Customer);
        end;
        SourceNo := Document.GetSourceID;
        GuaranteeStatement.SetRange("Cust. Vend. No.", SourceNo);
        GuaranteeType := GetGuaranteeType(Document);
        if GuaranteeType <> '' then begin
            GuaranteeStatement.SetRange("Guarantee Type", GuaranteeType);
        end;
        Document.DeleteComments(Comment.Area::Match);

        if GuaranteeStatement.Count > 1 then begin
            Comment.Add(Document, Field2, 0, Comment.Area::Match, Comment."Comment Type"::Warning, MoreGuarantessMsg);
            exit;
        end;

        if not GuaranteeStatement.FindFirst then begin
            Comment.Add(Document, Field2, 0, Comment.Area::Match, Comment."Comment Type"::Warning, NoGuarantee);
            exit;
        end;

        TemplateField.Reset;
        TemplateField.SetRange("Template No.", Document."Template No.");
        TemplateField.SetRange(Type, TemplateField.Type::Header);
        TemplateField.SetRange(Code, 'BÜRGSCHAFT');
        if TemplateField.FindFirst then begin
            CaptureMgt.UpdateFieldValue(Document."No.", 0, 0, TemplateField, GuaranteeStatement."No.", true, false);
        end;

        UpdateFieldsFromGuarantee(Document);
    end;

    [Scope('Internal')]
    procedure GetGuaranteeType(var Document: Record "CDC Document"): Code[20]
    var
        CaptureMgt: Codeunit "CDC Capture Management";
        "Field": Record "CDC Template Field";
    begin
        exit(CopyStr(CaptureMgt.GetText(Document, Field.Type::Header, 'AVALART', 0), 1, 20));
    end;

    [Scope('Internal')]
    procedure GetGuaranteeOrderNo(var Document: Record "CDC Document"): Code[20]
    var
        CaptureMgt: Codeunit "CDC Capture Management";
        "Field": Record "CDC Template Field";
    begin
        exit(CopyStr(CaptureMgt.GetText(Document, Field.Type::Header, 'BESTELLNUMMER', 0), 1, 20));
    end;

    [Scope('Internal')]
    procedure UpdateFieldsFromGuarantee(var Document: Record "CDC Document")
    var
        GuaranteeStatement: Record "Guarantee Statement";
        Comment: Record "CDC Document Comment";
        "Field": Record "CDC Template Field";
        CaptureMgt: Codeunit "CDC Capture Management";
        ImportedValue: Text;
    begin
        Document.DeleteComments(Comment.Area::Match);
        if not GuaranteeStatement.Get(GetGuaranteeNo(Document)) then begin
            Comment.Add(Document, Field, 0, Comment.Area::Match, Comment."Comment Type"::Warning, NoGuarantee);
            exit;
        end;

        Field.SetRange("Template No.", Document."Template No.");
        Field.SetRange(Type, Field.Type::Header);

        ImportedValue := GetGuaranteeType(Document);
        if (ImportedValue <> GuaranteeStatement."Guarantee Type") and (GuaranteeStatement."Guarantee Type" <> '') then begin
            Field.SetRange(Code, 'AVALART');
            if Field.FindFirst then begin
                CaptureMgt.UpdateFieldValue(Document."No.", 0, 0, Field, GuaranteeStatement."Guarantee Type", true, false);
            end;
            Comment.Add(Document, Field, 0, Comment.Area::Match, Comment."Comment Type"::Information, StrSubstNo(DeviationGuarantee, ImportedValue, Field.Code, GuaranteeStatement."Guarantee Type"));
        end;

        ImportedValue := GetGuaranteeJobNo(Document);
        if (ImportedValue <> GuaranteeStatement."Job No.") and (GuaranteeStatement."Job No." <> '') then begin
            Field.SetRange(Code, 'PROJEKTNUMMER');
            if Field.FindFirst then begin
                CaptureMgt.UpdateFieldValue(Document."No.", 0, 0, Field, GuaranteeStatement."Job No.", true, false);
            end;
            Comment.Add(Document, Field, 0, Comment.Area::Match, Comment."Comment Type"::Information, StrSubstNo(DeviationGuarantee, ImportedValue, Field.Code, GuaranteeStatement."Job No."));
        end;

        // Source ID fix
        // ImportedValue := Document.GetSourceID;
        // IF (ImportedValue <> GuaranteeStatement."Cust. Vend. No.") THEN BEGIN
        //  Document.SetSourceID(GuaranteeStatement."Cust. Vend. No.");
        //  Comment.Add(Document,Field,0,Comment.Area::Match,Comment."Comment Type"::Information,STRSUBSTNO(DeviationGuarantee,ImportedValue,GuaranteeStatement."Cust. Vend. No."));
        // END;

        if Document."Source Record Table ID" <> DATABASE::Vendor then
            exit;

        ImportedValue := GetGuaranteeOrderNo(Document);
        if (ImportedValue <> GuaranteeStatement."Order No.") and (GuaranteeStatement."Order No." <> '') then begin
            Field.SetRange(Code, 'BESTELLNUMMER');
            if Field.FindFirst then begin
                CaptureMgt.UpdateFieldValue(Document."No.", 0, 0, Field, GuaranteeStatement."Order No.", true, false);
            end;
            Comment.Add(Document, Field, 0, Comment.Area::Match, Comment."Comment Type"::Information, StrSubstNo(DeviationGuarantee, ImportedValue, Field.Code, GuaranteeStatement."Order No."));
        end;
    end;

    [Scope('Internal')]
    procedure GetGuaranteeJobNo(var Document: Record "CDC Document"): Code[20]
    var
        CaptureMgt: Codeunit "CDC Capture Management";
        "Field": Record "CDC Template Field";
    begin
        exit(CopyStr(CaptureMgt.GetText(Document, Field.Type::Header, 'PROJEKTNUMMER', 0), 1, 20));
    end;
}

