xmlport 50000 "HISImport TE Accounting"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     207          Created

    Caption = 'Import Travel Expense Accounting Data';
    Direction = Import;
    FieldSeparator = ';';
    Format = VariableText;
    RecordSeparator = '<CR><LF>';
    UseRequestPage = false;

    schema
    {
        textelement(Root)
        {
            MinOccurs = Zero;
            tableelement("Gen. Journal Line"; "Gen. Journal Line")
            {
                XmlName = 'GenJournalLine';
                fieldelement(PostingDate; "Gen. Journal Line"."Posting Date")
                {
                }
                textelement(doctypeinput)
                {
                    XmlName = 'DocType';

                    trigger OnAfterAssignVariable()
                    begin
                        case DocTypeInput of
                            'Rechnung':
                                begin
                                    "Gen. Journal Line"."Document Type" := "Gen. Journal Line"."Document Type"::Invoice;
                                end;
                        end;
                    end;
                }
                textelement(tympe)
                {
                    XmlName = 'empty';
                }
                fieldelement(DocDate; "Gen. Journal Line"."Document Date")
                {
                }
                fieldelement(DocNo; "Gen. Journal Line"."Document No.")
                {
                }
                textelement(accounttypeinput)
                {
                    XmlName = 'AccountType';

                    trigger OnAfterAssignVariable()
                    begin
                        case AccountTypeInput of
                            'Kreditor':
                                begin
                                    "Gen. Journal Line"."Account Type" := "Gen. Journal Line"."Account Type"::Vendor;
                                end;
                        end;
                    end;
                }
                fieldelement(AccountNo; "Gen. Journal Line"."Account No.")
                {
                }
                fieldelement(Description; "Gen. Journal Line".Description)
                {
                }
                fieldelement(CostCenter; "Gen. Journal Line"."Shortcut Dimension 1 Code")
                {
                }
                fieldelement(AmountLCY; "Gen. Journal Line"."Amount (LCY)")
                {
                }
                fieldelement(AmountLCY2; "Gen. Journal Line"."Amount (LCY)")
                {
                }
                textelement(emptyline2)
                {
                    XmlName = 'EmptyLine2';
                }
                textelement(emptyline3)
                {
                    XmlName = 'EmptyLine3';
                }
                fieldelement(GenProdPostGroup; "Gen. Journal Line"."Gen. Prod. Posting Group")
                {
                }
                fieldelement(CostObject; "Gen. Journal Line"."Shortcut Dimension 2 Code")
                {
                }
                textelement(emptyline4)
                {
                    MinOccurs = Zero;
                    XmlName = 'EmptyLine4';
                }
                textelement(emptyline5)
                {
                    MinOccurs = Zero;
                    XmlName = 'EmptyLine5';
                }
                textelement(emptyline6)
                {
                    MinOccurs = Zero;
                    XmlName = 'EmptyLine6';
                }
                textelement(emptyline7)
                {
                    MinOccurs = Zero;
                    XmlName = 'EmptyLine7';
                }
                textelement(emptyline8)
                {
                    MinOccurs = Zero;
                    XmlName = 'EmptyLine8';
                }
                textelement(correctioninput)
                {
                    XmlName = 'Correction';

                    trigger OnBeforePassVariable()
                    begin
                        "Gen. Journal Line".Correction := CorrectionInput = 'Ja';
                    end;
                }

                trigger OnBeforeInsertRecord()
                begin
                    "Gen. Journal Line"."Line No." := LineNo + 10000;
                    LineNo := "Gen. Journal Line"."Line No.";
                    "Gen. Journal Line"."Journal Template Name" := GenJnlTemplName;
                    "Gen. Journal Line"."Journal Batch Name" := GenJnlBatchName;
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

    trigger OnPreXmlPort()
    begin
        GenJournalLine2.SetRange("Journal Template Name", GenJnlTemplName);
        GenJournalLine2.SetRange("Journal Batch Name", GenJnlBatchName);
        if GenJournalLine2.FindLast then begin
            LineNo := GenJournalLine2."Line No.";
        end else begin
            LineNo := 0;
        end;
    end;

    var
        GenJournalLine2: Record "Gen. Journal Line";
        LineNo: Integer;
        GenJnlTemplName: Code[10];
        GenJnlBatchName: Code[10];

    [Scope('Internal')]
    procedure SetGenJnlLineInfo(GenJnlTemplNamePar: Code[10]; GenJnlBatchNamePar: Code[10])
    begin
        GenJnlTemplName := GenJnlTemplNamePar;
        GenJnlBatchName := GenJnlBatchNamePar;
    end;
}

