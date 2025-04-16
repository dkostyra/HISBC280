tableextension 50069 HISEmployeeFieldLineTVX extends EmployeeFieldLineTVX
{
    fields
    {
        field(50000; "HISAgiles Substitute No."; Code[20])
        {
            Caption = 'Agiles Substitute No.';
            DataClassification = CustomerContent;
        }
        field(50001; "HISAgiles Subtitute Name"; Text[100])
        {
            Caption = 'Agiles Subtitute Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Resource.Name where("No." = field("HISAgiles Substitute No.")));
            editable = false;
        }
    }
}
