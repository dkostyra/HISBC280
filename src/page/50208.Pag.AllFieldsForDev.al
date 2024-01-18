page 50208 "HISAll Fields For Dev"
{
    Caption = 'All Fields For Dev';
    Editable = false;
    PageType = List;
    SourceTable = "Field";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(TableNo; TableNo)
                {
                }
                field("No."; "No.")
                {
                }
                field(TableName; TableName)
                {
                }
                field(FieldName; FieldName)
                {
                }
                field(Type; Type)
                {
                }
                field(Len; Len)
                {
                }
                field(Class; Class)
                {
                }
                field(Enabled; Enabled)
                {
                }
                field("Type Name"; "Type Name")
                {
                }
                field("Field Caption"; "Field Caption")
                {
                }
                field(RelationTableNo; RelationTableNo)
                {
                }
                field(RelationFieldNo; RelationFieldNo)
                {
                }
                field(SQLDataType; SQLDataType)
                {
                }
                field(OptionString; OptionString)
                {
                }
                field(ObsoleteState; ObsoleteState)
                {
                }
                field(ObsoleteReason; ObsoleteReason)
                {
                }
                field(DataClassification; DataClassification)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        if Confirm('Nur die eigenen Felder anzeigen?', true) then begin
            FilterGroup(-1);
            SetRange(TableNo, 50000, 99999);
            SetRange("No.", 50000, 99999);
            FilterGroup(0);
            if FindSet then begin
                repeat
                    Mark := true;
                until Next = 0;
            end;

            MarkedOnly := true;
        end;
    end;
}

