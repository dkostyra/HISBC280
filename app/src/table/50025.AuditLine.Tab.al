table 50025 "HISAudit Line"
{
    Caption = 'Audit Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Audit No."; Integer)
        {
            Caption = 'Audit No.';
            NotBlank = true;
            TableRelation = "HISAudit Header";
        }
        field(2; "Audit Code"; Code[20])
        {
            Caption = 'Audit Code';
            NotBlank = true;
        }
        field(3; Question; Text[250])
        {
            Caption = 'Question';
        }
        field(4; Rating; Decimal)
        {
            Caption = 'Rating';

            trigger OnValidate()
            var
                AuditCode: Record "HISAudit Code";
                msgPercent: Decimal;
            begin
                AuditCode.Get("Audit Code", "Audit Type");

                if ((Rating < AuditCode."Min. Value") or (Rating > AuditCode."Max. Value")) and (Rating <> 0) then
                    Error(ErrValueEnterLabel, AuditCode."Min. Value", AuditCode."Max. Value");

                if Rating <> 0 then begin
                    if not AuditCode."School Rating" then
                        Percent := (Rating / AuditCode."Max. Value") * 100
                    else begin
                        Percent := 100 - ((Rating / (AuditCode."Max. Value" + 1)) * 100);
                        if Rating = AuditCode."Min. Value" then
                            Percent := 100;
                        if Rating = AuditCode."Max. Value" then
                            Percent := 0;
                    end;
                    if Percent <= 19 then
                        Indicator := '*';
                    if Percent > 20 then
                        Indicator := '**';
                    if Percent > 40 then
                        Indicator := '***';
                    if Percent > 60 then
                        Indicator := '****';
                    if Percent > 80 then
                        Indicator := '*****';
#pragma warning restore AA0139

                    "Weightning Value" := ((Percent * "Weightning Factor") / 100);
                    if Percent <= 40 then begin
                        msgPercent := Percent;
                        if "Max. Value" > 2 then
                            if GuiAllowed then
                                if not Confirm(QuestBadRatingLabel, false, Round(msgPercent, 0.01, '<'), Indicator) then
                                    Error('');
                    end;
                    Validate(Percent);
                    if Percent = 100 then
                        "Full Points" := true;
#pragma warning disable AA0139

                    if AuditCode."Default Description" <> '' then
                        if (Comment = '') or (StrPos(AuditCode."Default Description", Comment) <> 0) then
                            Comment := SelectStr(Rating, AuditCode."Default Description");
                end else Begin
                    Percent := 0;
                    Comment := '';
                end;

            end;
        }
        field(5; Percent; Decimal)
        {
            Caption = 'Percent';
        }
        field(6; "Audit Type"; Code[20])
        {
            Caption = 'Audit Type';
        }
        field(7; "Weightning Factor"; Integer)
        {
            Caption = 'Weightning Factor';
            Editable = false;
        }
        field(8; "Relevant to Assessment"; Boolean)
        {
            Caption = 'Relevant to Assessment';
            Editable = true;

            trigger OnValidate()
            begin
                TestField("Relevance definable", true);
            end;
        }
        field(9; "Weightning Value"; Decimal)
        {
            Caption = 'Weightning Value';
            Editable = false;
        }
        field(10; Comment; Text[250])
        {
            Caption = 'Comment';
        }
        field(11; "Min. Value"; Decimal)
        {
            CalcFormula = lookup("HISAudit Code"."Min. Value" where(Code = field("Audit Code"),
                                                                  "Audit Type" = field("Audit Type")));
            Caption = 'Min. Value';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Max. Value"; Decimal)
        {
            CalcFormula = lookup("HISAudit Code"."Max. Value" where("Audit Type" = field("Audit Type"),
                                                                  Code = field("Audit Code")));
            Caption = 'Max. Value';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Full Points"; Boolean)
        {
            Caption = 'Full Points';

            trigger OnValidate()
            var
                AuditCode: Record "HISAudit Code";
            begin
                AuditCode.Get("Audit Code", "Audit Type");
                if "Full Points" then begin
                    if AuditCode."School Rating" then
                        Validate(Rating, AuditCode."Min. Value")
                    else
                        Validate(Rating, AuditCode."Max. Value");
                end else
                    if AuditCode."School Rating" then
                        Validate(Rating, AuditCode."Max. Value")
                    else
                        Validate(Rating, AuditCode."Min. Value");
            end;
        }
        field(16; "Yes-No"; Option)
        {
            Caption = 'Yes-No';
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
            trigger OnValidate()
            var
                AuditCode: Record "HISAudit Code";
            begin
                AuditCode.Get("Audit Code", "Audit Type");
                if AuditCode."YesNo Question" then
                    if "Yes-No" = "Yes-No"::Yes then
                        Validate("Full Points", true)
                    else
                        Validate("Full Points", false);
            end;
        }
        field(20; Indicator; Text[5])
        {
            Caption = 'Indicator';
            Editable = false;
        }
        field(30; "Progress Bar"; Blob)
        {
            Caption = 'Indicator';
            Subtype = Bitmap;
        }
        field(31; "Relevance definable"; Boolean)
        {
            Caption = 'Relevance definable';
        }
    }

    keys
    {
        key(Key1; "Audit No.", "Audit Code")
        {
            Clustered = true;
        }
    }

    var
        ErrValueEnterLabel: Label 'Please enter values between %1 and %2.';
        QuestBadRatingLabel: Label 'Are you sure to give only %1 Percent (Stars %2 from *****)?';
}
