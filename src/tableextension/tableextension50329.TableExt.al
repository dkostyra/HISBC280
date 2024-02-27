tableextension 50329 "HISAbsentTimeApplicationTVX" extends AbsentTimeApplicationTVX
{
    // DS01 30.10.2020 Neue Felder für Agiles Workflow
    fields
    {
        //Unsupported feature: Property Modification (Data type) on ""Stand-In Name 2"(Field 27)".

        modify("Created by User No.")
        {
            TableRelation = UserLineVol1TVX."User No.";
        }
        field(50000; "HISAgiles Substitute No."; Code[20])
        {
            Caption = 'Agiles Superior No.';
            DataClassification = CustomerContent;
            Description = 'DS01';
            TableRelation = "aWF - Employee".Code;
        }
        field(50001; "HISAgiles Substitute Name"; Text[90])
        {
            CalcFormula = lookup("aWF - Employee".Name where(Code = field("HISAgiles Substitute No.")));
            Caption = 'Agiles Substitute Name';
            Description = 'DS01';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
