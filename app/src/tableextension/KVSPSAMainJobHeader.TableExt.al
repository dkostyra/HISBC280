tableextension 50122 HISKVSPSAMainJobHeader extends KVSPSAMainJobHeader
{
    fields
    {
        field(50000; "HISExpected total order value"; Decimal)
        {
            Caption = 'Expected total order value';
            DataClassification = CustomerContent;
        }
        field(50001; "HISExpected Siren Count"; Integer)
        {
            Caption = 'Expected Siren Count', Comment = 'Erwartete Sirenenanzahl';
            DataClassification = CustomerContent;
        }
        field(50002; "HISOrder Type HP"; Text[100])
        {
            Caption = 'Order Type HP', Comment = 'Auftragsart HP';
            DataClassification = CustomerContent;
        }
        field(50003; "HISResponsibility Center Code"; Code[10])
        {
            Caption = 'Responsibility Unit', Comment = 'Zuständigkeitseinheit';
            DataClassification = CustomerContent;
            TableRelation = "Responsibility Center";
        }
        field(50004; HISCompleted; Boolean)
        {
            Caption = 'Completed', Comment = 'Abgeschlossen';
            DataClassification = CustomerContent;
        }
        field(50005; "HISOrder Receipt Date HP"; Date)
        {
            Caption = 'Order Receipt Date HP', Comment = 'Auftragseingangsdatum HP';
            DataClassification = CustomerContent;
        }
    }
}
