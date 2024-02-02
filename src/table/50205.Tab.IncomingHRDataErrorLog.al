table 50205 "HISIncoming HR Data Error Log"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     0131         Created

    Caption = 'Incoming HR Data Error Log';
    DrillDownPageID = "HISIncoming HR Data Error List";
    LookupPageID = "HISIncoming HR Data Error List";

    fields
    {
        field(1; "Record ID"; RecordID)
        {
            Caption = 'Record ID';
            Editable = false;
        }
        field(2; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            Editable = false;
        }
        field(11; "Inc. HR Data Header Entry No."; Integer)
        {
            Caption = 'Incoming HR Data Header Entry No.';
            Editable = false;
        }
        field(12; "Inc. HR Data Accounting Unit"; Code[10])
        {
            Caption = 'Inc. HR Data Accounting Unit';
            Editable = false;
        }
        field(13; "Inc. HR Data Line No."; Integer)
        {
            Caption = 'Inc. HR Data Line No.';
            Editable = false;
        }
        field(14; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(15; "Error Message"; Text[250])
        {
            Caption = 'Error Message';
            Editable = false;
        }
        field(16; "Error Message 2"; Text[250])
        {
            Caption = 'Error Message 2';
            Editable = false;
        }
        field(17; "Error Message 3"; Text[250])
        {
            Caption = 'Error Message 3';
            Editable = false;
        }
        field(18; "Error Message 4"; Text[250])
        {
            Caption = 'Error Message 4';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Record ID", "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Inc. HR Data Header Entry No.", "Inc. HR Data Accounting Unit")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        IncomingHRDataErrorLoc: Record "HISIncoming HR Data Error Log";
    begin
        if "Entry No." = 0 then begin
            IncomingHRDataErrorLoc.Reset;
            IncomingHRDataErrorLoc.SetRange("Record ID", "Record ID");
            if IncomingHRDataErrorLoc.FindLast then begin
                "Entry No." := IncomingHRDataErrorLoc."Entry No." + 10000;
            end else begin
                "Entry No." := 10000;
            end;
        end;
    end;

    var
        ErrorNoErrorMessages: Label 'There is no error message.';

    procedure GetErrorMessage(): Text
    begin
        exit("Error Message" + "Error Message 2" + "Error Message 3" + "Error Message 4");
    end;

    procedure SetErrorMessage(ErrorText: Text)
    begin
        "Error Message 2" := '';
        "Error Message 3" := '';
        "Error Message 4" := '';
        "Error Message" := CopyStr(ErrorText, 1, 250);
        if StrLen(ErrorText) > 250 then
            "Error Message 2" := CopyStr(ErrorText, 251, 250);
        if StrLen(ErrorText) > 500 then
            "Error Message 3" := CopyStr(ErrorText, 501, 250);
        if StrLen(ErrorText) > 750 then
            "Error Message 4" := CopyStr(ErrorText, 751, 250);
    end;

    procedure ShowErrorMessage()
    var
        MessageTextLoc: Text;
    begin
        MessageTextLoc := GetErrorMessage;
        if MessageTextLoc = '' then
            MessageTextLoc := ErrorNoErrorMessages;
        Message(MessageTextLoc);
    end;
}

