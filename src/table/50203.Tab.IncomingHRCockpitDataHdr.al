table 50203 "Incoming HR Cockpit Data Hdr."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     0131         Created
    //                         0256         New Status option "Ignored"
    //                                      Check user setup on modify

    Caption = 'Incoming HR Cockpit Data Header';
    LookupPageID = "Incoming HR Cockpit Data Card";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            Editable = false;
        }
        field(10; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(11; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Imported,Error,Transferred,Ignored';
            OptionMembers = Imported,Error,Transferred,Ignored;
        }
        field(12; "Qty. Errors"; Integer)
        {
            CalcFormula = Count("HISIncoming HR Data Error Log" WHERE("Inc. HR Data Header Entry No." = FIELD("Entry No.")));
            Caption = 'Qty. Errors';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Created on/at"; DateTime)
        {
            Caption = 'Created on/at';
            Editable = false;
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
    var
        IncomingHRDataLineLoc: Record "Incoming HR Cockpit Data Line";
    begin
        IncomingHRDataLineLoc.Reset;
        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", "Entry No.");
        if not IncomingHRDataLineLoc.IsEmpty then begin
            IncomingHRDataLineLoc.DeleteAll(true);
        end;
    end;

    trigger OnInsert()
    begin
        "Created on/at" := CurrentDateTime;
    end;

    trigger OnModify()
    var
        UserSetupLoc: Record "User Setup";
    begin
        UserSetupLoc.Get(UserId);
        UserSetupLoc.TestField("HISSAP Interface Administrator", true);
    end;
}

