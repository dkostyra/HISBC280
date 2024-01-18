xmlport 50026 "Export KWP Cust. Ledg. Entries"
{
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
    Permissions = TableData "Export KWP" = rm;
    TextEncoding = WINDOWS;
    UseRequestPage = false;

    schema
    {
        textelement(Root)
        {
            tableelement("Export KWP"; "Export KWP")
            {
                XmlName = 'ExportKWP';
                SourceTableView = SORTING ("Export No.", "Invoice No.") ORDER(Ascending) WHERE (Exported = CONST (false));
                fieldelement(Kontonummer; "Export KWP"."Account No.")
                {
                }
                textelement(invno)
                {
                    XmlName = 'Rechnungsnummer';

                    trigger OnBeforePassVariable()
                    begin
                        InvNo := TextFormat(Format("Export KWP"."Invoice No."));
                        if InvNo = '' then
                            InvNo := EmptyText;
                    end;
                }
                textelement(invdate)
                {
                    XmlName = 'Rechnungsdatum';

                    trigger OnBeforePassVariable()
                    begin
                        InvDate := DateFormat("Export KWP"."Invoice Date");
                    end;
                }
                textelement(duedate)
                {
                    XmlName = 'Faelligkeit';

                    trigger OnBeforePassVariable()
                    begin
                        DueDate := DateFormat("Export KWP"."Due Date");
                    end;
                }
                fieldelement(Gegenkonto; "Export KWP"."Bal. Account No.")
                {
                }
                fieldelement(BetragSoll; "Export KWP"."Debit Amount")
                {
                }
                fieldelement(BetragHaben; "Export KWP"."Credit Amount")
                {
                }
                fieldelement(Saldo; "Export KWP"."Remaining Amount")
                {
                }
                textelement(shsaldo)
                {
                    XmlName = 'SHSaldo';

                    trigger OnBeforePassVariable()
                    begin
                        SHSaldo := TextFormat(Format("Export KWP"."Deb./Kred. Rem. Amount"));
                        if SHSaldo = '' then
                            SHSaldo := EmptyText;
                    end;
                }
                textelement(txtdummy1)
                {
                    XmlName = 'WKZEingabebetrag';

                    trigger OnBeforePassVariable()
                    begin
                        txtDummy1 := TextFormat(txtDummy1);
                        if txtDummy1 = '' then
                            txtDummy1 := EmptyText;
                    end;
                }
                textelement(txtdummy2)
                {
                    XmlName = 'Eingabebetrag';

                    trigger OnBeforePassVariable()
                    begin
                        txtDummy2 := '0,00';
                    end;
                }
                textelement(txtdummy3)
                {
                    XmlName = 'SHEingabebetrag';

                    trigger OnBeforePassVariable()
                    begin
                        txtDummy3 := TextFormat(txtDummy3);
                        if txtDummy3 = '' then
                            txtDummy3 := EmptyText;
                    end;
                }
                textelement(txtdummy4)
                {
                    XmlName = 'Kurs';

                    trigger OnBeforePassVariable()
                    begin
                        txtDummy4 := '0,000000';
                    end;
                }
                textelement(txtdummy5)
                {
                    XmlName = 'Raffung';

                    trigger OnBeforePassVariable()
                    begin
                        txtDummy5 := ' ';
                        txtDummy5 := TextFormat(txtDummy5);
                    end;
                }
                fieldelement(Faellig; "Export KWP"."Days Overdue")
                {
                }
                textelement(docno)
                {
                    XmlName = 'Belegnummer';

                    trigger OnBeforePassVariable()
                    begin
                        DocNo := TextFormat("Export KWP"."Document No.");
                    end;
                }
                textelement(txtdummy6)
                {
                    XmlName = 'KZ';

                    trigger OnBeforePassVariable()
                    begin
                        txtDummy6 := TextFormat(txtDummy6);
                        if txtDummy6 = '' then
                            txtDummy6 := EmptyText;
                    end;
                }
                textelement(descr)
                {
                    XmlName = 'Buchungstext';

                    trigger OnBeforePassVariable()
                    begin
                        Descr := TextFormat("Export KWP".Description);
                        if Descr = '' then
                            Descr := EmptyText;
                    end;
                }
                fieldelement(UstSatz; "Export KWP"."VAT Percent")
                {
                }
                textelement(txtdummy7)
                {
                    XmlName = 'Vorlauf';

                    trigger OnBeforePassVariable()
                    begin
                        txtDummy7 := TextFormat(txtDummy7);
                        if txtDummy7 = '' then
                            txtDummy7 := EmptyText;
                    end;
                }
                textelement(txtdummy8)
                {
                    XmlName = 'BSNummer';
                }
                fieldelement(AusgleichsKZ; "Export KWP"."Balance Indicator")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    ClearDummies;
                    "Export KWP".Exported := true;
                    "Export KWP".Modify;
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    var
        EmptyText: Label '""';
        GlobalExportID: Integer;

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
        txtDummy1 := '';
        txtDummy2 := '';
        txtDummy3 := '';
        txtDummy4 := '';
        txtDummy5 := '';
        txtDummy6 := '';
        txtDummy7 := '';
        txtDummy8 := '';
    end;

    [Scope('Internal')]
    procedure SetExportID(ExportID: Integer)
    begin
        GlobalExportID := ExportID;
    end;
}

