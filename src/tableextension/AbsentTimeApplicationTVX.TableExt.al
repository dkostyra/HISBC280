tableextension 50329 "HISAbsentTimeApplicationTVX" extends AbsentTimeApplicationTVX
{
    fields
    {
        field(50000; "HISAgiles Substitute No."; Code[50])
        {
            Caption = 'Agiles Superior No.';
            DataClassification = CustomerContent;
            TableRelation = "aWF - Employee";

            trigger OnValidate()
            begin
                rec.CalcFields("HISAgiles Substitute Name")
            end;
        }
        field(50001; "HISAgiles Substitute Name"; Text[90])
        {
            CalcFormula = lookup("aWF - Employee".Name where(Code = field("HISAgiles Substitute No.")));
            Caption = 'Agiles Substitute Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
