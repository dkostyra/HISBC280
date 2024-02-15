#pragma implicitwith disable
page 71167 "HISGeneral Allowance Matrix"
{
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         14.02.12 sk     created
    // 01         12.06.12 JHO    Name of Text Constant changed in accordance with coding guide

    Caption = 'General Allowance Matrix';
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "Customer Posting Group";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    Editable = false;
                }
                field(Field1; MATRIX_CellData[1])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[1];
                    Visible = Field1Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(1);
                    end;
                }
                field(Field2; MATRIX_CellData[2])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[2];
                    Visible = Field2Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(2);
                    end;
                }
                field(Field3; MATRIX_CellData[3])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[3];
                    Visible = Field3Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(3);
                    end;
                }
                field(Field4; MATRIX_CellData[4])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[4];
                    Visible = Field4Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(4);
                    end;
                }
                field(Field5; MATRIX_CellData[5])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[5];
                    Visible = Field5Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(5);
                    end;
                }
                field(Field6; MATRIX_CellData[6])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[6];
                    Visible = Field6Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(6);
                    end;
                }
                field(Field7; MATRIX_CellData[7])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[7];
                    Visible = Field7Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(7);
                    end;
                }
                field(Field8; MATRIX_CellData[8])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[8];
                    Visible = Field8Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(8);
                    end;
                }
                field(Field9; MATRIX_CellData[9])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[9];
                    Visible = Field9Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(9);
                    end;
                }
                field(Field10; MATRIX_CellData[10])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[10];
                    Visible = Field10Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(10);
                    end;
                }
                field(Field11; MATRIX_CellData[11])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[11];
                    Visible = Field11Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(11);
                    end;
                }
                field(Field12; MATRIX_CellData[12])
                {
                    CaptionClass = '3,' + MATRIX_ColumnCaption[12];
                    Visible = Field12Visible;

                    trigger OnValidate()
                    begin
                        UpdateGenAllow(12);
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        MATRIX_CurrentColumnOrdinal: Integer;
        MATRIX_Steps: Integer;
    begin
        MATRIX_CurrentColumnOrdinal := 0;
        if MATRIX_OnFindRecord('=><') then begin
            MATRIX_CurrentColumnOrdinal := 1;
            repeat
                MATRIX_ColumnOrdinal := MATRIX_CurrentColumnOrdinal;
                MATRIX_OnAfterGetRecord;
                MATRIX_Steps := MATRIX_OnNextRecord(1);
                MATRIX_CurrentColumnOrdinal := MATRIX_CurrentColumnOrdinal + MATRIX_Steps;
            until (MATRIX_CurrentColumnOrdinal - MATRIX_Steps = MATRIX_NoOfMatrixColumns) or (MATRIX_Steps = 0);
            if MATRIX_CurrentColumnOrdinal <> 1 then
                MATRIX_OnNextRecord(1 - MATRIX_CurrentColumnOrdinal);
        end
    end;

    trigger OnInit()
    begin
        Field12Visible := true;
        Field11Visible := true;
        Field10Visible := true;
        Field9Visible := true;
        Field8Visible := true;
        Field7Visible := true;
        Field6Visible := true;
        Field5Visible := true;
        Field4Visible := true;
        Field3Visible := true;
        Field2Visible := true;
        Field1Visible := true;
    end;

    trigger OnOpenPage()
    var
        i: Integer;
    begin
        MATRIX_NoOfMatrixColumns := ArrayLen(MATRIX_CellData);
        SetVisible;
    end;

    var
        // ObjectTab: Record "Object";
        GenAllowReceiv: Record "HISGeneral Allowance Receiv.";
        C_GL001: Label '%1 must be Limited.';
        MatrixRecord: Record "HISReport Period";
        MatrixRecords: array[12] of Record "HISReport Period";
        MATRIX_ColumnOrdinal: Integer;
        MATRIX_NoOfMatrixColumns: Integer;
        MATRIX_CellData: array[12] of Decimal;
        MATRIX_ColumnCaption: array[12] of Text[1024];
        C_GL002: Label 'No limitations,Limited,Blocked';
        MATRIX_CurrSetLength: Integer;
        [InDataSet]
        Field1Visible: Boolean;
        [InDataSet]
        Field2Visible: Boolean;
        [InDataSet]
        Field3Visible: Boolean;
        [InDataSet]
        Field4Visible: Boolean;
        [InDataSet]
        Field5Visible: Boolean;
        [InDataSet]
        Field6Visible: Boolean;
        [InDataSet]
        Field7Visible: Boolean;
        [InDataSet]
        Field8Visible: Boolean;
        [InDataSet]
        Field9Visible: Boolean;
        [InDataSet]
        Field10Visible: Boolean;
        [InDataSet]
        Field11Visible: Boolean;
        [InDataSet]
        Field12Visible: Boolean;

    internal procedure Load(var MatrixColumns1: array[32] of Text[1024]; var MatrixRecords1: array[12] of Record "HISReport Period"; ReportID: Integer; LengthOfCurrSet: Integer)
    begin
        CopyArray(MATRIX_ColumnCaption, MatrixColumns1, 1);
        CopyArray(MatrixRecords, MatrixRecords1, 1);
        MatrixRecord.SetRange("Use for report", ReportID);
        Clear(MATRIX_CellData);
        Clear(MATRIX_ColumnCaption);
        MATRIX_ColumnOrdinal := 0;
        MATRIX_CurrSetLength := LengthOfCurrSet;
    end;

    local procedure MATRIX_OnAfterGetRecord()
    begin
        if GenAllowReceiv.Get(Rec.Code, MatrixRecord."Report Period", MatrixRecord."Use for report") then begin
            MATRIX_CellData[MATRIX_ColumnOrdinal] := (GenAllowReceiv."Allowance %");
            SetVisible;
        end else begin
            MATRIX_CellData[MATRIX_ColumnOrdinal] := 0;
        end;
        MATRIX_ColumnCaption[MATRIX_ColumnOrdinal] := MatrixRecord.Description;
        SetVisible;
    end;

    local procedure MATRIX_OnFindRecord(Which: Text[1024]): Boolean
    begin
        exit(MatrixRecord.Find(Which));
    end;

    local procedure MATRIX_OnNextRecord(Steps: Integer): Integer
    begin
        exit(MatrixRecord.Next(Steps));
    end;

    internal procedure SetVisible()
    begin
        Field1Visible := MATRIX_CurrSetLength >= 1;
        Field2Visible := MATRIX_CurrSetLength >= 2;
        Field3Visible := MATRIX_CurrSetLength >= 3;
        Field4Visible := MATRIX_CurrSetLength >= 4;
        Field5Visible := MATRIX_CurrSetLength >= 5;
        Field6Visible := MATRIX_CurrSetLength >= 6;
        Field7Visible := MATRIX_CurrSetLength >= 7;
        Field8Visible := MATRIX_CurrSetLength >= 8;
        Field9Visible := MATRIX_CurrSetLength >= 9;
        Field10Visible := MATRIX_CurrSetLength >= 10;
        Field11Visible := MATRIX_CurrSetLength >= 11;
        Field12Visible := MATRIX_CurrSetLength >= 12;
    end;

    internal procedure UpdateGenAllow(MATRIX_ColumnOrdinal: Integer)
    var
        GLBudgEntry2: Record "G/L Budget Entry";
        ChangeLogMgt: Codeunit "Change Log Management";
        RecRef: RecordRef;
        LastEntryNo2: Integer;
        LogInsertion: Boolean;
        NewAmount: Decimal;
    begin
        GenAllowReceiv."Customer Posting Group" := Rec.Code;
        GenAllowReceiv."Report Period" := Format(MATRIX_ColumnOrdinal);
        GenAllowReceiv."Use for report" := MatrixRecord."Use for report";
        GenAllowReceiv."Allowance %" := (MATRIX_CellData[MATRIX_ColumnOrdinal]);
        if not GenAllowReceiv.Insert then
            GenAllowReceiv.Modify;
    end;
}

#pragma implicitwith restore

