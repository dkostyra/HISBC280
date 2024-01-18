page 5408956 "HISECMBridge FieldList"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBridge
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2019-02-18  kha               created

    Caption = 'Index fields';
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "ECMBridge Document";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Name; Name)
                {
                    Caption = 'Name';
                }
                field(Value; Value)
                {
                    Caption = 'Value';
                }
            }
        }
    }

    actions
    {
    }

    internal procedure AddField(FieldnamePar: Text[50]; FieldvaluePar: Text[1024])
    begin
        Init;
        SetRange(Name, FieldnamePar);
        if FindFirst then begin
            Value := Value + ';' + FieldvaluePar;
            Modify;
        end else begin
            Init;
            Reset;
            UID := CreateGuid;
            Name := FieldnamePar;
            Value := FieldvaluePar;
            Insert;
        end;
    end;

    internal procedure Reset()
    begin
        DeleteAll;
    end;

    internal procedure Refresh()
    begin
        CurrPage.Update;
    end;
}

