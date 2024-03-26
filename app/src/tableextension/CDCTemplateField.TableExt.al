tableextension 50398 HISCDCTemplateField extends "CDC Template Field"
{

    fields
    {
        field(50000; "HISComparewithHeaderFieldNo."; Integer)
        {
            BlankZero = true;
            Caption = 'Compare with Header Field No.';
            DataClassification = CustomerContent;
            TableRelation = Field."No.";

            trigger OnValidate()
            var

            begin
                // Code based on Validation of Field "Destination Header Field No."
                if (Rec."HISComparewithHeaderFieldNo." = xRec."HISComparewithHeaderFieldNo.") or
                    (Rec."HISComparewithHeaderFieldNo." = 0)
                then
                    exit;

                CheckFieldType(Rec.Type::Header, Rec."HISComparewithHeaderFieldNo.");
            end;
        }
        field(50001; "HISCompare with Line Field No."; Integer)
        {
            BlankZero = true;
            Caption = 'Compare with Line Field No.';
            DataClassification = CustomerContent;
            TableRelation = Field."No.";

            trigger OnValidate()
            begin
                // Code based on Validation of Field "Destination Line Field No."
                if (Rec."HISCompare with Line Field No." = xRec."HISCompare with Line Field No.") or
                    (Rec."HISCompare with Line Field No." = 0)
                then
                    exit;

                CheckFieldType(Rec.Type::Line, Rec."HISCompare with Line Field No.");
            end;
        }
        field(50002; HISToleranceallowedAbsolute; Decimal)
        {
            Caption = 'Tolerance allowed - Absolute';
            DataClassification = CustomerContent;
            MinValue = 0;

            trigger OnValidate()
            begin
                if Rec.HISToleranceallowedAbsolute <> 0 then
                    Rec.TestField("Data Type", Rec."Data Type"::Number);
            end;
        }
        field(50003; HISToleranceallowedPercentage; Decimal)
        {
            Caption = 'Tolerance allowed - Percentage Deviation';
            DataClassification = CustomerContent;
            MinValue = 0;

            trigger OnValidate()
            begin
                if Rec.HISToleranceallowedPercentage <> 0 then
                    Rec.TestField("Data Type", Rec."Data Type"::Number);
            end;
        }
        field(50004; "HISToleranceAllowedDateForw."; DateFormula)
        {
            Caption = 'Tolerance allowed - Late Date';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';

            trigger OnValidate()
            begin
                if Format(Rec."HISToleranceAllowedDateForw.") <> '' then
                    Rec.TestField("Data Type", Rec."Data Type"::Date);
            end;
        }
        field(50005; HISToleranceallowedDateback; DateFormula)
        {
            Caption = 'Tolerance allowed - Early Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if format(Rec.HISToleranceallowedDateback) <> '' then
                    Rec.TestField("Data Type", Rec."Data Type"::Date);
            end;
        }
        field(50006; "HISCalendar Week Conversion"; Enum HISCDCCalendarWeekConversion)
        {
            Caption = 'Calendar Week Conversion';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                // This trigger contains an unused variable "OrderConfConvCalWeekLoc". When this codeunit gets renumbered the following piece of code where NAV auto-assigns this codeunit would fail.
                // Unfortunately the compilier wouldn't warn about it - that's where the variable comes handy as it ensures the compiler will give a warning if the codeunit doesn't exis with this ID anymore.
                if Rec."HISCalendar Week Conversion" = Enum::HISCDCCalendarWeekConversion::" " then begin
                    if "Codeunit ID: Validate" = Codeunit::HISOrderConfConvCalWeek then
                        Rec.Validate("Codeunit ID: Validate", 0);
                end else begin
                    Rec.TestField("Data Type", Rec."Data Type"::Date);
                    if Rec."Codeunit ID: Validate" <> Codeunit::HISOrderConfConvCalWeek then
                        Rec.Validate("Codeunit ID: Validate", Codeunit::HISOrderConfConvCalWeek);
                end;
            end;
        }
        field(50007; "HISCalendar Week Specification"; enum HISCDCCalendarWeekSpecificatn)
        {
            Caption = 'Calendar Week Specification';
            DataClassification = CustomerContent;
        }
    }

    local procedure CheckFieldType(RecordType: Option Header,Line; FieldNo: Integer)
    var
        CDCDocumentCategory: Record "CDC Document Category";
        CDCTemplate: Record "CDC Template";
        "Field": Record "Field";
        TableNo: Integer;
    begin
        Rec.TestField(Type, RecordType);

        CDCTemplate.Get("Template No.");
        CDCDocumentCategory.Get(CDCTemplate."Category Code");
        case recordtype of
            Recordtype::Header:
                begin
                    CDCDocumentCategory.TestField("Destination Header Table No.");
                    TableNo := CDCDocumentCategory."Destination Header Table No.";
                end;
            RecordType::Line:
                begin
                    CDCDocumentCategory.TestField("Destination Line Table No.");
                    TableNo := CDCDocumentCategory."Destination Line Table No.";
                end;
        end;
        Field.Get(TableNo, FieldNo);
        Field.TestField(Enabled);
        Field.TestField(Class, Field.Class::Normal);
    end;
}
