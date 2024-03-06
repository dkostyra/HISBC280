tableextension 50398 "HISCDC Template Field" extends "CDC Template Field"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw                  MultiLine Recognition:
    //                                      Fields added: 75000 - 75008
    // 002 2022-02-14  psc     HOER46-5     Fields added: 50000 - 50007
    fields
    {
        field(50000; "HISComparewithHeaderFieldNo."; Integer)
        {
            BlankZero = true;
            Caption = 'Compare with Header Field No.';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';
            TableRelation = Field."No.";

            trigger OnValidate()
            var
                DocCat: Record "CDC Document Category";
                Template: Record "CDC Template";
                "Field": Record "Field";
            begin
                // Start KVS002.psc
                // Code based on Validation of Field "Destination Header Field No."
                if ("HISComparewithHeaderFieldNo." = xRec."HISComparewithHeaderFieldNo.") or ("HISComparewithHeaderFieldNo." = 0) then
                    exit;

                Template.Get("Template No.");
                DocCat.Get(Template."Category Code");
                DocCat.TestField("Destination Header Table No.");

                Field.Get(DocCat."Destination Header Table No.", "HISComparewithHeaderFieldNo.");
                Field.TestField(Enabled);
                Field.TestField(Class, Field.Class::Normal);
                // Stop KVS002.psc
            end;
        }
        field(50001; "HISCompare with Line Field No."; Integer)
        {
            BlankZero = true;
            Caption = 'Compare with Line Field No.';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';
            TableRelation = Field."No.";

            trigger OnValidate()
            var
                DocCat: Record "CDC Document Category";
                Template: Record "CDC Template";
                "Field": Record "Field";
            begin
                // Start KVS002.psc
                // Code based on Validation of Field "Destination Line Field No."
                if ("HISCompare with Line Field No." = xRec."HISCompare with Line Field No.") or ("HISCompare with Line Field No." = 0) then
                    exit;

                TestField(Type, Type::Line);

                Template.Get("Template No.");
                DocCat.Get(Template."Category Code");
                DocCat.TestField("Destination Line Table No.");

                Field.Get(DocCat."Destination Line Table No.", "HISCompare with Line Field No.");
                Field.TestField(Enabled);
                Field.TestField(Class, Field.Class::Normal);
                // Stop KVS002.psc
            end;
        }
        field(50002; HISToleranceallowedAbsolute; Decimal)
        {
            Caption = 'Tolerance allowed - Absolute';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';
            MinValue = 0;

            trigger OnValidate()
            begin
                // Start KVS002.psc
                TestField("Data Type", "Data Type"::Number);
                // Stop KVS002.psc
            end;
        }
        field(50003; HISToleranceallowedPercentage; Decimal)
        {
            Caption = 'Tolerance allowed - Percentage Deviation';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';
            MinValue = 0;

            trigger OnValidate()
            begin
                // Start KVS002.psc
                TestField("Data Type", "Data Type"::Number);
                // Stop KVS002.psc
            end;
        }
        field(50004; "HISToleranceAllowedDateForw."; DateFormula)
        {
            Caption = 'Tolerance allowed - Late Date';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';

            trigger OnValidate()
            begin
                // Start KVS002.psc
                TestField("Data Type", "Data Type"::Date);
                // Stop KVS002.psc
            end;
        }
        field(50005; HISToleranceallowedDateback; DateFormula)
        {
            Caption = 'Tolerance allowed - Early Date';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';

            trigger OnValidate()
            begin
                TestField("Data Type", "Data Type"::Date);
            end;
        }
        field(50006; "HISCalendar Week Conversion"; Option)
        {
            Caption = 'Calendar Week Conversion';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';
            OptionCaption = ' ,First Weekday,First Workday,Last Weekday,Last Workday';
            OptionMembers = " ","First Weekday","First Workday","Last Weekday","Last Workday";

            trigger OnValidate()
            begin
                // Start KVS002.psc
                // This trigger contains an unused variable "OrderConfConvCalWeekLoc". When this codeunit gets renumbered the following piece of code where NAV auto-assigns this codeunit would fail.
                // Unfortunately the compilier wouldn't warn about it - that's where the variable comes handy as it ensures the compiler will give a warning if the codeunit doesn't exis with this ID anymore.
                if "HISCalendar Week Conversion" = "HISCalendar Week Conversion"::" " then begin
                    if "Codeunit ID: Validate" = Codeunit::"Order Conf. - Conv. Cal.Week" then
                        Validate("Codeunit ID: Validate", 0);
                end else begin
                    TestField("Data Type", "Data Type"::Date);
                    if "Codeunit ID: Validate" <> Codeunit::"Order Conf. - Conv. Cal.Week" then
                        Validate("Codeunit ID: Validate", Codeunit::"Order Conf. - Conv. Cal.Week");
                end;
                // Stop KVS002.psc
            end;
        }
        field(50007; "HISCalendar Week Specification"; Option)
        {
            Caption = 'Calendar Week Specification';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';
            OptionCaption = 'First CW then Year,First Year then CW';
            OptionMembers = "First CW then Year","First Year then CW";
        }
    }
}
