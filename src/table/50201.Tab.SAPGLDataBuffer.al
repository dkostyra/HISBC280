table 50201 "HISSAP G/L Data Buffer"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-10  stw      0134         Created

    Caption = 'SAP G/L Data Buffer';

    fields
    {
        field(1; "Transaction No."; Code[10])
        {
            Caption = 'Transaction No.';
            Editable = false;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(10; "Accounting Unit"; Code[10])
        {
            Caption = 'Accounting Unit';
            Editable = false;
        }
        field(11; "Document Date"; Date)
        {
            Caption = 'Document Date';
            Editable = false;
        }
        field(12; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            Editable = false;
        }
        field(13; "G/L Account"; Code[20])
        {
            Caption = 'G/L Account';
            Editable = false;
            TableRelation = "G/L Account";
            ValidateTableRelation = false;
        }
        field(14; "Fiscal Year"; Text[30])
        {
            Caption = 'Fiscal Year';
            Editable = false;
        }
        field(15; "Fiscal Period"; Text[30])
        {
            Caption = 'Fiscal Period';
            Editable = false;
        }
        field(16; "Accounting Period"; Date)
        {
            Caption = 'Accounting Period';
            Editable = false;
        }
        field(17; "Cost Center"; Code[20])
        {
            Caption = 'Cost Center';
            Editable = false;
        }
        field(18; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;
            ValidateTableRelation = false;
        }
        field(19; "Amount (LCY)"; Decimal)
        {
            Caption = 'Amount (LCY)';
            Editable = false;
        }
        field(20; "Amount Base (LCY)"; Decimal)
        {
            Caption = 'Amount Base (LCY)';
            Editable = false;
        }
        field(21; "Posting Description"; Text[50])
        {
            Caption = 'Posting Description';
            Editable = false;
        }
        field(22; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Imported,Error,Transferred in General Journal,Error in Transfer,Posted,Posting Error,Ignored';
            OptionMembers = Imported,Error,"Transferred in General Journal","Error in Transfer",Posted,"Posting Error",Ignored;
        }
        field(23; "Qty. Errors"; Integer)
        {
            CalcFormula = Count("HISSAP Inc. G/L Data Error Log" WHERE("G/L Data Transaction No." = FIELD("Transaction No."),
                                                                     "G/L Data Line No." = FIELD("Line No.")));
            Caption = 'Qty. Errors';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Created on/at"; DateTime)
        {
            Caption = 'Created on/at';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Transaction No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        SAPIncGLDataErrorLogLoc: Record "HISSAP Inc. G/L Data Error Log";
    begin
        SAPIncGLDataErrorLogLoc.SetRange("G/L Data Transaction No.", "Transaction No.");
        SAPIncGLDataErrorLogLoc.SetRange("G/L Data Line No.", "Line No.");
        if not SAPIncGLDataErrorLogLoc.IsEmpty then begin
            SAPIncGLDataErrorLogLoc.DeleteAll(false);
        end;
    end;

    trigger OnInsert()
    begin
        "Created on/at" := CurrentDateTime;
    end;
}

