report 50090 "HISItem Label"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-18  stw     1020         Created
    //                         HIS162       New Logic to find Bin Code
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/ItemLabel.rdlc';

    Caption = 'Item Label';

    dataset
    {
        dataitem(EmptyLabels; "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));

            trigger OnAfterGetRecord()
            begin
                if (ColumnNo = StartColumn) and
                   (RowNo = StartRow)
                then begin
                    CurrReport.Break;
                end;

                TempItem."No." := '___$EL' + Format(Number);
                TempItem.Insert;

                if ColumnNo < MaxColumnPerPage then begin
                    ColumnNo := ColumnNo + 1;
                end else begin
                    ColumnNo := 1;
                    if RowNo < MaxRowPerPage then begin
                        RowNo := RowNo + 1;
                    end else begin
                        RowNo := 1;
                    end;
                end;
            end;
        }
        dataitem(Item; Item)
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            begin
                TempItem."No." := "No.";
                TempItem.Description := Description;
                TempItem."Description 2" := "Description 2";

                TempItem.Insert(false);
            end;
        }
        dataitem(OutputLoop; "Integer")
        {
            DataItemTableView = SORTING(Number);
            dataitem(PrintLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(OutputNo; Number)
                {
                }
                column(No_Item; TempItem."No.")
                {
                }
                column(Description_Item; TempItem.Description)
                {
                }
                column(Description2_Item; TempItem."Description 2")
                {
                }
                column(BinCode; BinContent."Bin Code")
                {
                }
                column(NoBarcode; recTmpBlob.Blob)
                {
                }
                column(ColumnNo; ColumnNo)
                {
                }
                column(RowNo; RowNo)
                {
                }
                column(GroupNo; GroupNo)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if (CopyStr(TempItem."No.", 1, 6) = '___$EL') and (Number > 1) then begin
                        CurrReport.Skip;
                    end;

                    if ColumnNo < MaxColumnPerPage then begin
                        ColumnNo := ColumnNo + 1;
                    end else begin
                        ColumnNo := 1;
                        if RowNo < MaxRowPerPage then begin
                            RowNo := RowNo + 1;
                        end else begin
                            RowNo := 1;
                        end;
                    end;
                    if (RowNo = 1) and (ColumnNo = 1) then begin
                        GroupNo := GroupNo + 1;
                    end;

                    TempItem.CalcFields("Identifier Code");
                    NoBarcode := TempItem."Identifier Code";

                    Clear(BarcodeMgt);
                    Clear(recTmpBlob);
                    if NoBarcode = '' then begin
                        NoBarcode := '';
                    end else begin
                        BarcodeMgt.EncodeCode128(NoBarcode, 2, false, recTmpBlob);
                    end;

                    BinContent.SetRange("Item No.", TempItem."No.");
                    BinContent.SetRange("Bin Code", TempItem."Shelf No.");
                    if not BinContent.FindFirst then begin
                        BinContent.SetRange("Bin Code");
                        BinContent.SetRange(Default, true);
                        if not BinContent.FindFirst then begin
                            BinContent.Reset;
                            BinContent.SetRange("Item No.", TempItem."No.");
                            if not BinContent.FindFirst then begin
                                BinContent.Reset;
                                BinContent.Init;
                                BinContent."Bin Code" := TempItem."Shelf No.";
                            end;
                        end;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfLabels);
                    SetRange(Number, 1, NoOfLoops);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if Number = 1 then begin
                    TempItem.FindFirst;
                end else begin
                    TempItem.Next;
                end;
            end;

            trigger OnPreDataItem()
            begin
                SetRange(Number, 1, TempItem.Count);
                ColumnNo := 0;
                RowNo := 1;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(NoOfLabels; NoOfLabels)
                    {
                        Caption = 'No of Labels per item';
                    }
                    field(StartColumn; StartColumn)
                    {
                        Caption = 'Start in column';
                        MaxValue = 3;
                        MinValue = 1;
                    }
                    field(StartRow; StartRow)
                    {
                        Caption = 'Start in row';
                        MaxValue = 8;
                        MinValue = 1;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        MaxColumnPerPage := 3;
        MaxRowPerPage := 8;
        NoOfLabels := 1;
        StartColumn := 1;
        StartRow := 1;
        GroupNo := 0;
    end;

    trigger OnPreReport()
    begin
        ColumnNo := 1;
        RowNo := 1;
    end;

    var
        recTmpBlob: Record TempBlob temporary;
        BinContent: Record "Bin Content";
        TempItem: Record Item temporary;
        BarcodeMgt: Codeunit "Bar Code Mgt.";
        NoBarcode: Text[30];
        NoOfLabels: Integer;
        NoOfLoops: Integer;
        StartColumn: Integer;
        StartRow: Integer;
        ColumnNo: Integer;
        RowNo: Integer;
        MaxRowPerPage: Integer;
        MaxColumnPerPage: Integer;
        GroupNo: Integer;
}

