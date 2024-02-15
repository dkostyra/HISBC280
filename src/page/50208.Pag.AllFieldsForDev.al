#pragma implicitwith disable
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
                field(TableNo; Rec.TableNo) { }
                field("No."; Rec."No.") { }
                field(TableName; Rec.TableName) { }
                field(FieldName; Rec.FieldName) { }
                field(Type; Rec.Type) { }
                field(Len; Rec.Len) { }
                field(Class; Rec.Class) { }
                field(Enabled; Rec.Enabled) { }
                field("Type Name"; Rec."Type Name") { }
                field("Field Caption"; Rec."Field Caption") { }
                field(RelationTableNo; Rec.RelationTableNo) { }
                field(RelationFieldNo; Rec.RelationFieldNo) { }
                field(SQLDataType; Rec.SQLDataType) { }
                field(OptionString; Rec.OptionString) { }
                field(ObsoleteState; Rec.ObsoleteState) { }
                field(ObsoleteReason; Rec.ObsoleteReason) { }
                field(DataClassification; Rec.DataClassification) { }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        if Confirm('Nur die eigenen Felder anzeigen?', true) then begin
            Rec.FilterGroup(-1);
            Rec.SetRange(TableNo, 50000, 99999);
            Rec.SetRange("No.", 50000, 99999);
            Rec.FilterGroup(0);
            if Rec.FindSet then begin
                repeat
                    Rec.Mark := true;
                until Rec.Next = 0;
            end;

            Rec.MarkedOnly := true;
        end;
    end;
}

#pragma implicitwith restore

