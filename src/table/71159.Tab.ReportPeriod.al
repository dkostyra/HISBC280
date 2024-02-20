table 71159 "HISReport Period"
{
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         10.02.12 sk     created

    Caption = 'Report Period';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Report Period"; Code[10])
        {
            Caption = 'Report Period';
        }
        field(2; "Use for report"; Integer)
        {
            Caption = 'Use for report';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Report));
            //TableRelation = Object.ID WHERE (Type = CONST (Report));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if Obj.Get(Obj."Object Type"::Report, '', "Use for report") then begin
                    Obj.CalcFields("Object Caption");
                    "Report Name" := Obj."Object Caption";
                end;
            end;
        }
        field(3; "From No. of days"; Integer)
        {
            Caption = 'From No. of days';
        }
        field(4; "To No. of days"; Integer)
        {
            Caption = 'To No. of days';
        }
        field(5; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(6; "Report Name"; Text[50])
        {
            Caption = 'Report Name';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Report Period", "Use for report")
        {
            Clustered = true;
        }
        key(Key2; "Use for report")
        {
        }
    }

    var
        Obj: Record AllObjWithCaption;
}
