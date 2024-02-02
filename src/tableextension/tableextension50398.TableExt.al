tableextension 50398 HIStableextension50398 extends "CDC Template Field"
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
        field(50000; "HISCompare with Header Field No."; Integer)
        {
            BlankZero = true;
            Caption = 'Compare with Header Field No.';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';
            TableRelation = Field."No.";

            trigger OnValidate()
            var
                Template: Record "CDC Template";
                "Field": Record "Field";
                DocCat: Record "CDC Document Category";
                RecIDMgt: Codeunit "CDC Record ID Mgt.";
            begin
                // Start KVS002.psc
                // Code based on Validation of Field "Destination Header Field No."
                if ("HISCompare with Header Field No." = xRec."HISCompare with Header Field No.") or ("HISCompare with Header Field No." = 0) then
                    exit;

                Template.Get("Template No.");
                DocCat.Get(Template."Category Code");
                DocCat.TestField("Destination Header Table No.");

                Field.Get(DocCat."Destination Header Table No.", "HISCompare with Header Field No.");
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
                Template: Record "CDC Template";
                "Field": Record "Field";
                DocCat: Record "CDC Document Category";
                RecIDMgt: Codeunit "CDC Record ID Mgt.";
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
        field(50002; "HISTolerance allowed - Absolute"; Decimal)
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
        field(50003; "HISTolerance allowed - Percentage"; Decimal)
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
        field(50004; "HISTolerance allowed - Date forw."; DateFormula)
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
        field(50005; "HISTolerance allowed - Date back."; DateFormula)
        {
            Caption = 'Tolerance allowed - Early Date';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';

            trigger OnValidate()
            begin
                // Start KVS002.psc
                TestField("Data Type", "Data Type"::Date);
                // Stop KVS002.psc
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
            var
                OrderConfConvCalWeekLoc: Codeunit "Order Conf. - Conv. Cal.Week";
            begin
                // Start KVS002.psc
                // This trigger contains an unused variable "OrderConfConvCalWeekLoc". When this codeunit gets renumbered the following piece of code where NAV auto-assigns this codeunit would fail.
                // Unfortunately the compilier wouldn't warn about it - that's where the variable comes handy as it ensures the compiler will give a warning if the codeunit doesn't exis with this ID anymore.
                if "HISCalendar Week Conversion" = "HISCalendar Week Conversion"::" " then begin
                    if "Codeunit ID: Validate" = CODEUNIT::"Order Conf. - Conv. Cal.Week" then begin
                        Validate("Codeunit ID: Validate", 0);
                    end;
                end else begin
                    TestField("Data Type", "Data Type"::Date);
                    if "Codeunit ID: Validate" <> CODEUNIT::"Order Conf. - Conv. Cal.Week" then begin
                        Validate("Codeunit ID: Validate", CODEUNIT::"Order Conf. - Conv. Cal.Week");
                    end;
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
        field(75000; "HISMultiline Field"; Boolean)
        {
            Caption = 'Multiline Field';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';

            trigger OnValidate()
            var
                MultilineRecognitionLibLoc: Codeunit "KDC Multiline Recognition Lib";
            begin
                // Start KVS001.psc
                MultilineRecognitionLibLoc.UpdateFieldsForMultiLineField(Rec);
                MultilineRecognitionLibLoc.ShowVariableHeightWizardIfManuallyAssigned(Rec, xRec, CurrFieldNo);
                // Stop KVS001.psc
            end;
        }
        field(75001; "HISMultiline Reference Field"; Code[20])
        {
            Caption = 'Reference Field';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
            TableRelation = "CDC Template Field".Code WHERE("Template No." = FIELD("Template No."),
                                                             Type = CONST(Line));

            trigger OnValidate()
            var
                MultilineRecognitionLibLoc: Codeunit "KDC Multiline Recognition Lib";
            begin
                // Start KVS001.psc
                MultilineRecognitionLibLoc.UpdateOffsetByReferenceField(Rec);
                // Stop KVS001.psc
            end;
        }
        field(75002; "HISMultiline Offset Left"; Integer)
        {
            Caption = 'Multiline Offset Left';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75003; "HISMultiline Offset Right"; Integer)
        {
            Caption = 'Multiline Offset Right';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75004; "HISMultiline Offset Top"; Integer)
        {
            Caption = 'Multiline Offset Top';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75005; "HISMultiline Offset Bottom"; Integer)
        {
            Caption = 'Multiline Offset Bottom';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75006; "HISMultiline Variable Height"; Option)
        {
            Caption = 'Multiline variable Height';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
            OptionCaption = ' ,Above Main Line,Below Main Line';
            OptionMembers = " ","Above Main Line","Below Main Line";
        }
        field(75007; "HISMultiline across Positions"; Boolean)
        {
            Caption = 'Across Positions';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75008; "HISMultiline has separate Caption"; Boolean)
        {
            Caption = 'Has separate Caption';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75009; "HISMultiline Caption Offset Left"; Integer)
        {
            Caption = 'Multiline Caption Offset Left';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75010; "HISMultiline Caption Offset Right"; Integer)
        {
            Caption = 'Multiline Caption Offset Right';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75011; "HISMultiline Caption Offset Top"; Integer)
        {
            Caption = 'Multiline Caption Offset Top';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75012; "HISMultiline Caption Offset Botm."; Integer)
        {
            Caption = 'Multiline CaptionOffset Bottom';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
    }
}

