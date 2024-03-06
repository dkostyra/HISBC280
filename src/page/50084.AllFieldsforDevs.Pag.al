#pragma implicitwith disable
page 50084 "HISAll Fields for Devs"
{
    ApplicationArea = All;
    Caption = 'All Fields for Devs';
    Editable = false;
    PageType = List;
    SourceTable = "Field";

    layout
    {
        area(Content)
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
}

#pragma implicitwith restore
