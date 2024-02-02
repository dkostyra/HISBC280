table 50500 "HISAddition Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     54           created

    Caption = 'Addition Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(20; "HISSales Overhead Addition"; Code[10])
        {
            Caption = 'Sales Overhead Addition Code';
            TableRelation = HISAddition;
        }
        field(21; "Administr. Overhead Addition"; Code[10])
        {
            Caption = 'Administration Overhead Addition Code';
            TableRelation = HISAddition;
        }
        field(30; "Risk Overhead Addition"; Code[10])
        {
            Caption = 'Risk Overhead Addition Code';
            TableRelation = HISAddition;
        }
        field(31; "Interest Overhead Addition"; Code[10])
        {
            Caption = 'Interest Overhead Addition Code';
            TableRelation = HISAddition;
        }
        field(40; "Ovrhd Level 1 Not in Unit Cost"; Boolean)
        {
            Caption = 'Overhead Level 1 Not in Unit Cost';

            trigger OnValidate()
            begin
                if "Ovrhd Level 1 Not in Unit Cost" <> xRec."Ovrhd Level 1 Not in Unit Cost" then begin
                    if not Confirm(C_ConfirmOverheadQst, false) then begin
                        Error('');
                    end;
                    Message(C_RunUpdateAdditionsMsg);
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        C_ConfirmOverheadQst: Label 'Do you really want to change the calculation method for additions?';
        C_RunUpdateAdditionsMsg: Label 'You should run report "Update Additions" now without a filter.';
}

