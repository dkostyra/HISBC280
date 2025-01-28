page 50071 "HIS Key Buffer"
{
    Caption = 'Key Buffer';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Key Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            field(Ascending; Ascending)
            {
                Caption = 'Ascending';
            }
            repeater(General)
            {
                Editable = false;
                field("Table No"; Rec."Table No")
                {
                }
                field("Field No."; Rec."Field No.")
                {
                }
                field("Key"; Rec."Key")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        Ascending := UserSetup.HISItemAttributeSorting;
    end;

    internal procedure InsertRecords(var KeyBuffer: Record "Key Buffer" temporary)
    begin
        Rec.Copy(KeyBuffer, true);
    end;

    trigger OnClosePage()
    var
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
    begin
        SingleInstanceMgt.SetAscending(Ascending);
    end;

    var
        Ascending: Boolean;
}