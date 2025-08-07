report 50090 "HISItem Label"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Item Label';
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/ItemLabel.rdlc';

    dataset
    {
        dataitem(EmptyLabels; "Integer")
        {
            DataItemTableView = sorting(Number) where(Number = filter(1 ..));

            trigger OnAfterGetRecord()
            begin
                if (ColumnNo = StartColumn) and
                   (RowNo = StartRow)
                then
                    CurrReport.Break();

                TempItem."No." := SuffixTok + Format(Number);
                TempItem.Insert();

                if ColumnNo < MaxColumnPerPage then
                    ColumnNo := ColumnNo + 1
                else begin
                    ColumnNo := 1;
                    if RowNo < MaxRowPerPage then
                        RowNo := RowNo + 1
                    else
                        RowNo := 1;
                end;
            end;
        }
        dataitem(Item; Item)
        {
            DataItemTableView = sorting("No.");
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
            DataItemTableView = sorting(Number);
            dataitem(PrintLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(BinCode; BinContent."Bin Code") { }
                column(ColumnNo; ColumnNo) { }
                column(Description2_Item; TempItem."Description 2") { }
                column(Description_Item; TempItem.Description) { }
                column(GroupNo; GroupNo) { }
                column(No_Item; TempItem."No.") { }
                column(NoBarcode; TempItem."HIS Item Barcode") { }
                column(OutputNo; Number) { }
                column(RowNo; RowNo) { }

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfLabels);
                    SetRange(Number, 1, NoOfLoops);
                end;

                trigger OnAfterGetRecord()
                var
                    TempItemBlob: Record Item temporary;
                    BarcodeMgt: Codeunit "HISBar Code Mgt.";
                begin
                    if (CopyStr(TempItem."No.", 1, 6) = SuffixTok) and (Number > 1) then
                        CurrReport.Skip();

                    if ColumnNo < MaxColumnPerPage then
                        ColumnNo := ColumnNo + 1
                    else begin
                        ColumnNo := 1;
                        if RowNo < MaxRowPerPage then
                            RowNo := RowNo + 1
                        else
                            RowNo := 1;
                    end;
                    if (RowNo = 1) and (ColumnNo = 1) then
                        GroupNo := GroupNo + 1;

                    TempItem.CalcFields("Identifier Code");
                    NoBarcode := TempItem."Identifier Code";

                    //BarCodeAsText := CreateBarCodeAsText(NoBarcode);
                    IF NoBarcode = '' THEN BEGIN
                        CLEAR(BarcodeMgt);
                        Clear(TempItemBlob);
                        NoBarcode := '';
                    END ELSE
                        BarcodeMgt.EncodeCode128(NoBarcode, 2, false, TempItem);

                    BinContent.SetRange("Item No.", TempItem."No.");
                    BinContent.SetRange("Bin Code", TempItem."Shelf No.");
                    if not BinContent.FindFirst() then begin
                        BinContent.SetRange("Bin Code");
                        BinContent.SetRange(Default, true);
                        if not BinContent.FindFirst() then begin
                            BinContent.Reset();
                            BinContent.SetRange("Item No.", TempItem."No.");
                            if not BinContent.FindFirst() then begin
                                BinContent.Reset();
                                BinContent.Init();
                                BinContent."Bin Code" := TempItem."Shelf No.";
                            end;
                        end;
                    end;
                end;
            }

            trigger OnPreDataItem()
            begin
                SetRange(Number, 1, TempItem.Count);
                ColumnNo := 0;
                RowNo := 1;
            end;

            trigger OnAfterGetRecord()
            begin
                if Number = 1 then
                    TempItem.FindFirst()
                else
                    TempItem.Next();
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(NoOfLabelsCtrl; NoOfLabels)
                    {
                        ApplicationArea = All;
                        Caption = 'No of Labels per item';
                    }
                    field(StartColumnCtrl; StartColumn)
                    {
                        ApplicationArea = All;
                        Caption = 'Start in column';
                        MaxValue = 3;
                        MinValue = 1;
                    }
                    field(StartRowCtrl; StartRow)
                    {
                        ApplicationArea = All;
                        Caption = 'Start in row';
                        MaxValue = 8;
                        MinValue = 1;
                    }
                }
            }
        }
    }

    labels { }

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
        BinContent: Record "Bin Content";
        TempItem: Record Item temporary;
        ColumnNo, GroupNo, MaxColumnPerPage, MaxRowPerPage, NoOfLabels, NoOfLoops, RowNo, StartColumn, StartRow : Integer;
        SuffixTok: Label '___$EL', Locked = true;
        //BarCodeAsText: Text;
        NoBarcode: Text[30];
    /*
        local procedure CreateBarCodeAsText(BarCodeBase: Text) BarCodeText: Text
        var
            BarcodeSymbology: Enum "Barcode Symbology";
            BarcodeFontProvider: Interface "Barcode Font Provider";
            BarcodeString: Text;
        begin
            BarcodeFontProvider := Enum::"Barcode Font Provider"::IDAutomation1D; // TODO?
            BarcodeSymbology := Enum::"Barcode Symbology"::Code128;  // CODE39 mit *...* ohne Prüfzeichen kostenfreie Schriftarten
            BarcodeString := BarCodeBase;
            BarcodeFontProvider.ValidateInput(BarcodeString, BarcodeSymbology);
            BarCodeText := BarcodeFontProvider.EncodeFont(BarcodeString, BarcodeSymbology);
        end;
    */
}
