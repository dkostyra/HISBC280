page 50115 HISFields
{
    ApplicationArea = All;
    AdditionalSearchTerms = 'Development';
    Caption = ' Fields';
    PageType = List;
    SourceTable = "Field";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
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

