page 50125 "HISExcel Buffer Preview"
{
    ApplicationArea = All;
    Caption = 'Excel Buffer Preview';
    PageType = List;
    SourceTable = "Excel Buffer";
    SourceTableTemporary = true;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Row No."; Rec."Row No.") { }
                field("Column No."; Rec."Column No.") { }
                field("Cell Value as Text"; Rec."Cell Value as Text") { }
                field(Formula; Rec.Formula) { }
                field("Cell Type"; Rec."Cell Type") { }
            }
        }
    }

    procedure SetExcelBuffer(var TempExcelBuffer: Record "Excel Buffer" temporary)
    begin
        Rec.Reset();
        Rec.DeleteAll();
        if TempExcelBuffer.FindSet() then
            repeat
                Rec.TransferFields(TempExcelBuffer);
                Rec.Insert();
            until TempExcelBuffer.Next() = 0;
    end;
}
