tableextension 50034 HISAbsentTimeApplicationTVX extends AbsentTimeApplicationTVX
{
    fields
    {
        field(50000; "HISAgiles Substitute No."; Code[20])
        {
            Caption = 'HISAgiles Substitute No.';
            DataClassification = CustomerContent;
            tablerelation = "awf - Employee";

        }
        field(50001; "HISAgiles Substitute Name"; Text[100])
        {
            Caption = 'HISAgiles Substitute Name';
            fieldclass = flowfield;
            calcformula = Lookup("aWF - Employee".Name WHERE(Code = FIELD("HISAgiles Substitute No.")));
            Editable = false;

        }
    }
}
