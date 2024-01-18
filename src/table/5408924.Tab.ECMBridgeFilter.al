table 5408924 "HISECMBridge Filter"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Table for ECMBridge
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2014-05-20  HAG/kh              Create table ...

    Caption = 'ECMBridge Document filter';

    fields
    {
        field(10; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(30; Name; Code[20])
        {
            Caption = 'Name';
        }
        field(40; User; Text[50])
        {
            Caption = 'User';
        }
        field(50; ContextId; Text[100])
        {
            Caption = 'ContextId';
        }
        field(80; Description; Text[50])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        FilterLine.SetRange("Entry No.", "Entry No.");
        FilterLine.DeleteAll;
    end;

    trigger OnRename()
    begin
        FilterLine.SetRange("Entry No.", xRec."Entry No.");
        if FilterLine.FindSet then
            repeat
                FilterLine2 := FilterLine;
                FilterLine2.Rename("Entry No.");
            until FilterLine.Next = 0;
    end;

    var
        FilterLine: Record "ECMBridge Filter Line";
        FilterLine2: Record "ECMBridge Filter Line";
}

