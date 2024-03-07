xmlport 50026 "Export KWP Cust. Ledg. Entries"
{
    Caption = 'Export KWP Cust. Ledg. Entries';
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?
    //
    // DAKO: Lenght of "" considered

    Direction = Export;
    FieldDelimiter = '<None>';
    FieldSeparator = ';';
    Format = VariableText;
    Permissions = tabledata "HISExport KWP" = rm;
    TextEncoding = WINDOWS;
    UseRequestPage = false;
    schema
    {
        textelement(Root)
        {
            tableelement("Export KWP"; "HISExport KWP")
            {
                SourceTableView = sorting("Export No.", "Invoice No.") order(ascending) where(Exported = const(false));
                XmlName = 'ExportKWP';
                fieldelement(Kontonummer; "Export KWP"."Account No.") { }
                textelement(invno)
                {
                    XmlName = 'Rechnungsnummer';

                    trigger OnBeforePassVariable()
                    begin
                        invno := TextFormat(Format("Export KWP"."Invoice No."));
                        if invno = '' then
                            invno := EmptyText;
                    end;
                }
                textelement(invdate)
                {
                    XmlName = 'Rechnungsdatum';

                    trigger OnBeforePassVariable()
                    begin
                        invdate := DateFormat("Export KWP"."Invoice Date");
                    end;
                }
                textelement(duedate)
                {
                    XmlName = 'Faelligkeit';

                    trigger OnBeforePassVariable()
                    begin
                        duedate := DateFormat("Export KWP"."Due Date");
                    end;
                }
                fieldelement(Gegenkonto; "Export KWP"."Bal. Account No.") { }
                fieldelement(BetragSoll; "Export KWP"."Debit Amount") { }
                fieldelement(BetragHaben; "Export KWP"."Credit Amount") { }
                fieldelement(Saldo; "Export KWP"."Remaining Amount") { }
                textelement(shsaldo)
                {
                    XmlName = 'SHSaldo';

                    trigger OnBeforePassVariable()
                    begin
                        shsaldo := TextFormat(Format("Export KWP"."Deb./Kred. Rem. Amount"));
                        if shsaldo = '' then
                            shsaldo := EmptyText;
                    end;
                }
                textelement(txtdummy1)
                {
                    XmlName = 'WKZEingabebetrag';

                    trigger OnBeforePassVariable()
                    begin
                        txtdummy1 := TextFormat(txtdummy1);
                        if txtdummy1 = '' then
                            txtdummy1 := EmptyText;
                    end;
                }
                textelement(txtdummy2)
                {
                    XmlName = 'Eingabebetrag';

                    trigger OnBeforePassVariable()
                    begin
                        txtdummy2 := '0,00';
                    end;
                }
                textelement(txtdummy3)
                {
                    XmlName = 'SHEingabebetrag';

                    trigger OnBeforePassVariable()
                    begin
                        txtdummy3 := TextFormat(txtdummy3);
                        if txtdummy3 = '' then
                            txtdummy3 := EmptyText;
                    end;
                }
                textelement(txtdummy4)
                {
                    XmlName = 'Kurs';

                    trigger OnBeforePassVariable()
                    begin
                        txtdummy4 := '0,000000';
                    end;
                }
                textelement(txtdummy5)
                {
                    XmlName = 'Raffung';

                    trigger OnBeforePassVariable()
                    begin
                        txtdummy5 := ' ';
                        txtdummy5 := TextFormat(txtdummy5);
                    end;
                }
                fieldelement(Faellig; "Export KWP"."Days Overdue") { }
                textelement(docno)
                {
                    XmlName = 'Belegnummer';

                    trigger OnBeforePassVariable()
                    begin
                        docno := TextFormat("Export KWP"."Document No.");
                    end;
                }
                textelement(txtdummy6)
                {
                    XmlName = 'KZ';

                    trigger OnBeforePassVariable()
                    begin
                        txtdummy6 := TextFormat(txtdummy6);
                        if txtdummy6 = '' then
                            txtdummy6 := EmptyText;
                    end;
                }
                textelement(descr)
                {
                    XmlName = 'Buchungstext';

                    trigger OnBeforePassVariable()
                    begin
                        descr := TextFormat("Export KWP".Description);
                        if descr = '' then
                            descr := EmptyText;
                    end;
                }
                fieldelement(UstSatz; "Export KWP"."VAT Percent") { }
                textelement(txtdummy7)
                {
                    XmlName = 'Vorlauf';

                    trigger OnBeforePassVariable()
                    begin
                        txtdummy7 := TextFormat(txtdummy7);
                        if txtdummy7 = '' then
                            txtdummy7 := EmptyText;
                    end;
                }
                textelement(txtdummy8)
                {
                    XmlName = 'BSNummer';
                }
                fieldelement(AusgleichsKZ; "Export KWP"."Balance Indicator") { }

                trigger OnAfterGetRecord()
                begin
                    ClearDummies();
                    "Export KWP".Exported := true;
                    "Export KWP".Modify();
                end;
            }
        }
    }

    requestpage
    {
        actions
        {
        }
    }

    var
        GlobalExportID: Integer;
        EmptyText: Label '""';

    local procedure DateFormat(pDate: Date): Text[10]
    begin
        exit(Format(pDate, 0, '<Closing><Day,2><Month,2><Year4>'));
    end;

    local procedure TextFormat(pInput: Text[50]): Text[50]
    var
        GF: Label '"';
    begin
        if pInput = '' then
            exit('')
        else begin
            if StrLen(pInput) > 48 then
                pInput := CopyStr(pInput, 1, 48);
            exit(GF + pInput + GF);
        end;
    end;

    local procedure ClearDummies()
    begin
        txtdummy1 := '';
        txtdummy2 := '';
        txtdummy3 := '';
        txtdummy4 := '';
        txtdummy5 := '';
        txtdummy6 := '';
        txtdummy7 := '';
        txtdummy8 := '';
    end;

    internal procedure SetExportID(ExportID: Integer)
    begin
        GlobalExportID := ExportID;
    end;
}
