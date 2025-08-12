table 50500 HISAdditionSetup
{
    Caption = 'Addition Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = false;
        }
        field(20; SalesOverheadAddition; Code[10])
        {
            Caption = 'Sales Overhead Addition Code';
            TableRelation = HISAddition where(
                Level = const(HISAdditionLevel::LevelTwo));
        }
        field(21; AdministrOverheadAddition; Code[10])
        {
            Caption = 'Administration Overhead Addition Code';
            TableRelation = HISAddition where(
                Level = const(HISAdditionLevel::LevelTwo));
        }
        field(30; RiskOverheadAddition; Code[10])
        {
            Caption = 'Risk Overhead Addition Code';
            TableRelation = HISAddition where(
                Level = const(HISAdditionLevel::LevelTwo));
        }
        field(31; InterestOverheadAddition; Code[10])
        {
            Caption = 'Interest Overhead Addition Code';
            TableRelation = HISAddition where(
                Level = const(HISAdditionLevel::LevelTwo));
        }
        field(40; OverheadLevel1NotInUnitCost; Boolean)
        {
            Caption = 'Overhead Level 1 Not in Unit Cost';
            InitValue = true;

            trigger OnValidate()
            var
                ConfirmOverheadQst: Label 'Do you really want to change the calculation method for additions?';
                RunUpdateAdditionsMsg: Label 'You should run report "Update Additions" now without a filter.';
                UnsupportedErr: Label '%1 must be set since business central.';
            begin
                if OverheadLevel1NotInUnitCost <> xRec.OverheadLevel1NotInUnitCost then begin
                    if not Confirm(ConfirmOverheadQst, false) then
                        Error('');
                    Message(RunUpdateAdditionsMsg);
                end;
                if not Rec.OverheadLevel1NotInUnitCost then
                    Error(UnsupportedErr, Rec.FieldCaption(OverheadLevel1NotInUnitCost));
            end;
        }
        field(50; "Commit after every"; Integer)
        {
            Caption = 'Commit after No. of Entries';
        }
        field(51; "Last committed EntryNo"; Integer)
        {
            Caption = 'Last Committed Entry No.';
        }
        field(52; "Last committed Job No"; Code[20])
        {
            Caption = 'Last Committed Job No.';
        }
    }

    keys
    {
        key(Key1; PrimaryKey)
        {
            Clustered = true;
        }
    }

    var
        GlobalRecordHasBeenRead: Boolean;

    internal procedure GetRecordOnce()
    begin
        if GlobalRecordHasBeenRead then
            exit;
        Rec.Get();
        GlobalRecordHasBeenRead := true;
    end;
}
