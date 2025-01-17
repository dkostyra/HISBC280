pageextension 50173 HISItemAttributeValueList extends "Item Attribute Value List"
{
    layout
    {
        addbefore(Control1)
        {
            field(HISSelectedKey; SelectedKey)
            {
                ApplicationArea = All;
                Caption = 'Selected Key';
                Editable = false;
                trigger OnDrillDown()
                var
                    UserSetup: Record "User Setup";
                    SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
                    KeyBufferPage: Page "HIS Key Buffer";
                    RecRef: RecordRef;
                    Ascending: Boolean;
                begin
                    UserSetup.Get(UserId);
                    KeyBufferPage.LookupMode(true);
                    KeyBufferPage.InsertRecords(tempKeyBuffer);
                    if KeyBufferPage.RunModal() in [Action::LookupOK, Action::OK] then begin
                        RecRef.Open(Database::"Item Attribute Value Selection", true);
                        KeyBufferPage.GetRecord(tempKeyBuffer);
                        RecRef.CurrentKeyIndex(tempKeyBuffer."Field No.");
                        Ascending := SingleInstanceMgt.GetAscending();
                        ApplyKey(RecRef, Ascending);
                        UserSetup.HISItemAttributeKeyIndex := tempKeyBuffer."Field No.";
                        UserSetup.HISItemAttributeSorting := Ascending;
                        UserSetup.Modify();
                    end;
                    SingleInstanceMgt.SetAscending(false);
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        RecRef: RecordRef;
    begin
        UserSetup.Get(UserId);
        FillKeyBuffer(Database::"Item Attribute Value Selection", tempKeyBuffer);
        if not tempKeyBuffer.Get(Database::"Item Attribute Value Selection", UserSetup.HISItemAttributeKeyIndex) then
            exit;
        RecRef.Open(Database::"Item Attribute Value Selection", true);
        RecRef.CurrentKeyIndex(tempKeyBuffer."Field No.");
        ApplyKey(RecRef, UserSetup.HISItemAttributeSorting);
    end;

    local procedure FillKeyBuffer(TableNo: Integer; var KeyBuffer: Record "Key Buffer")
    var
        Keys: Record "Key";
    begin
        KeyBuffer.DeleteAll();
        Keys.Reset();
        Keys.SetRange(TableNo, TableNo);
        if Keys.FindSet() then
            repeat
                KeyBuffer.Init();
                KeyBuffer."Table No" := Keys.TableNo;
                KeyBuffer."Field No." := Keys."No.";
                KeyBuffer."Key" := CopyStr(Keys."Key", 1, 250);
                KeyBuffer.Insert();
            until Keys.Next() = 0;
    end;

    local procedure ApplyKey(RecRef: RecordRef; Ascending: Boolean)
    var
        TableView: Text;
    begin
        TableView := RecRef.GetView();
        if Ascending then
            TableView += ' ORDER(Ascending)'
        else
            TableView += ' ORDER(Descending)';
        Rec.SetView(TableView);
        SelectedKey := tempKeyBuffer."Key";
        CurrPage.Update();
    end;

    var
        tempKeyBuffer: Record "Key Buffer" temporary;
        SelectedKey: Text;
}