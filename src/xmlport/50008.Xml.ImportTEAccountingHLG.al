xmlport 50008 "HISImport TE Accounting HLG"
{
    // Copy of XMLPort 50000
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS137  2020-10-14  DAKO    100061111    Transfer Job No.
    // 002 HIS164  2020-12-15  DAKO    HIS164       KFZ Dimension

    Caption = 'Import Travel Expense Accounting Data';
    Direction = Import;
    FieldSeparator = ';';
    Format = VariableText;
    RecordSeparator = '<CR><LF>';
    TextEncoding = WINDOWS;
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

                    trigger OnAfterAssignField()
                    begin
                        "Gen. Journal Line"."External Document No." := 'HRWORKS-' + "Gen. Journal Line"."Document No.";
                    end;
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
                textelement(costcentercode)
                {
                    XmlName = 'CostCenter';

                    trigger OnAfterAssignVariable()
                    begin
                        CheckCostCenter(CostCenterCode);
                    end;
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
                fieldelement(EmptyLine3; "Gen. Journal Line"."VAT Bus. Posting Group")
                {
                }
                fieldelement(GenProdPostGroup; "Gen. Journal Line"."VAT Prod. Posting Group")
                {
                }
                fieldelement(CostObject; "Gen. Journal Line"."Shortcut Dimension 2 Code")
                {
                    FieldValidate = yes;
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

                trigger OnAfterInitRecord()
                begin
                    KFZCode := '';
                end;

                trigger OnAfterInsertRecord()
                var
                    GetActivityLoc: Codeunit "KVSPSAGet Activity Management";
                    rWorkPackage: Record "KVSPSAWork Package";
                    rPSPLine: Record "KVSPSAJobPSPLine";
                    rBudgetLine: Record "KVSPSA Job Budget Line";
                begin
                    // HIS137.DAKO++
                    if "Gen. Journal Line"."Account Type" = "Gen. Journal Line"."Account Type"::"G/L Account" then begin
                        if "Gen. Journal Line"."Shortcut Dimension 2 Code" <> '' then begin
                            "Gen. Journal Line".Validate("Job No.", "Gen. Journal Line"."Shortcut Dimension 2 Code");
                            "Gen. Journal Line".Validate("Job Quantity", 1);
                            "Gen. Journal Line"."KVSPSAWork Package Code" := 'S RK SONSTIGE EK';
                            rWorkPackage.Get("Gen. Journal Line"."KVSPSAWork Package Code");
                            rPSPLine.SetRange("Job No.", "Gen. Journal Line"."Job No.");
                            rPSPLine.SetRange(Type, rPSPLine.Type::"Work Package");
                            rPSPLine.SetRange("No.", "Gen. Journal Line"."KVSPSAWork Package Code");
                            rPSPLine.SetRange(Active, true);
                            if rPSPLine.FindLast then;
                            rBudgetLine.SetRange("Job No.", "Gen. Journal Line"."Job No.");
                            rBudgetLine.SetRange("PSP Line No.", rPSPLine."Line No.");
                            rBudgetLine.SetRange(Type, rBudgetLine.Type::"G/L Account");
                            rBudgetLine.SetRange(Active, true);
                            if rBudgetLine.FindFirst then;
                            GetActivityLoc.SetHideDialogForms(true);
                            GetActivityLoc.SetChosenRecords(rWorkPackage, rPSPLine, rBudgetLine);
                            GetActivityLoc.GetActForGenJnlLine("Gen. Journal Line");
                            //"Gen. Journal Line".VALIDATE("Work Package Code",'S RK SONSTIGE EK');
                            "Gen. Journal Line".Validate("KVSPSAWork Package Code");
                            "Gen. Journal Line".Modify;
                        end;
                    end;
                    if KFZCode <> '' then begin
                        CheckCostCenter(KFZCode);
                        "Gen. Journal Line".Modify;
                    end;
                    // HIS137.DAKO--
                end;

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
        KFZCode: Text[20];

    [Scope('Internal')]
    procedure SetGenJnlLineInfo(GenJnlTemplNamePar: Code[10]; GenJnlBatchNamePar: Code[10])
    begin
        GenJnlTemplName := GenJnlTemplNamePar;
        GenJnlBatchName := GenJnlBatchNamePar;
    end;

    local procedure CheckCostCenter(var pCostCenterCode: Text[20])
    var
        DimVal: Record "Dimension Value";
    begin
        if DimVal.Get('KFZ', pCostCenterCode) then begin
            KFZCode := pCostCenterCode;
            DimVal.CalcFields("Job No.", "Job Cost center");
            pCostCenterCode := '';
            "Gen. Journal Line".Validate("Job No.", DimVal."Job No.");
            "Gen. Journal Line".Validate("Shortcut Dimension 1 Code", DimVal."Job Cost center");
            "Gen. Journal Line".Validate("KVSPSAWork Package Code", 'X-KOSTEN');
            "Gen. Journal Line".Validate("Job Quantity", 1);
            "Gen. Journal Line".Validate("Shortcut Dimension 3 Code", DimVal.Code);
        end else begin
            "Gen. Journal Line".Validate("Shortcut Dimension 1 Code", pCostCenterCode);
            KFZCode := '';
        end;
    end;
}

