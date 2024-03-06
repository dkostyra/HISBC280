table 50502 "HISAddition Rate"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     54,112,156   created
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         957          Check Use Indirect Cost % in Product Group.
    //                         #
    //
    // HIS.DAKO  2022-12-07  Field "Gen. Product Posting Group" Field Length from 10 to 20

    Caption = 'Addition Rate';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Addition Code"; Code[10])
        {
            Caption = 'Addition Code';
            TableRelation = HISAddition;
        }
        field(2; "Gen. Product Posting Group"; Code[20])
        {
            Caption = 'Gen. Product Posting Group';
            NotBlank = true;
            TableRelation = "Gen. Product Posting Group";

            trigger OnValidate()
            var
                GenProductPostingGroupLoc: Record "Gen. Product Posting Group";
            begin
                if "Gen. Product Posting Group" <> '' then begin
                    GenProductPostingGroupLoc.Get("Gen. Product Posting Group");
                    if GenProductPostingGroupLoc."HISUse Indirect Cost %" then
                        if not Confirm(KVS_DoubleRateSetupQst, false, GenProductPostingGroupLoc.TableCaption, "Gen. Product Posting Group", GenProductPostingGroupLoc.FieldCaption("HISUse Indirect Cost %")) then
                            Error('');
                end;
            end;
        }
        field(3; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            NotBlank = true;

            trigger OnValidate()
            begin
                CheckDate();
            end;
        }
        field(4; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            Description = 'Empty Values allowed';
            NotBlank = false;

            trigger OnValidate()
            var
                JobLoc: Record Job;
            begin
                if "Job No." <> '' then begin
                    JobLoc.Get("Job No.");
                    "Responsibility Center" := JobLoc."KVSPSAResponsibility Center";
                end else
                    "Responsibility Center" := '';
            end;
        }
        field(5; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            Description = 'Empty Values allowed';
            NotBlank = false;
            TableRelation = "Responsibility Center";
        }
        field(10; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            Editable = false;

            trigger OnValidate()
            begin
                CheckDate();
            end;
        }
        field(11; "Addition %"; Decimal)
        {
            Caption = 'Addition %';
            DecimalPlaces = 2 : 5;
        }
        field(12; "Default Addition %"; Decimal)
        {
            Caption = 'Default Addition %';
            Editable = false;
        }
        field(90000; "Job No. Filter"; Code[20])
        {
            CalcFormula = lookup("HISAddition Rate"."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Responsibility Center", "Job No.", "Addition Code", "Gen. Product Posting Group", "Starting Date")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    begin
        AdaptOtherLines(false);
    end;

    trigger OnInsert()
    begin
        AdaptOtherLines(true);
    end;

    trigger OnRename()
    begin
        Error(C_KVS_RenameNotAllowedErr, TableCaption);
    end;

    var
        C_KVS_RenameNotAllowedErr: Label '%1 cannot be renamed.';
        C_KVS_StartingDateAfterEndingDateErr: Label 'Starting Date must not be after Ending Date.';
        KVS_DoubleRateSetupQst: Label 'In %1 %2, %3 is activated. If you add this value to %4, additions might be calculated twice. Do you want to continue?';

    local procedure CheckDate()
    begin
        if ("Starting Date" = 0D) or
           ("Ending Date" = 0D)
        then
            exit;
        if "Starting Date" > "Ending Date" then
            Error(C_KVS_StartingDateAfterEndingDateErr);
    end;

    local procedure AdaptOtherLines(FromInsertPar: Boolean)
    var
        AdditionRate2Loc: Record "HISAddition Rate";
        AdditionRateLoc: Record "HISAddition Rate";
    begin
        // Find Line Before
        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange("Addition Code", "Addition Code");
        AdditionRateLoc.SetRange("Gen. Product Posting Group", "Gen. Product Posting Group");
        AdditionRateLoc.SetRange("Responsibility Center", "Responsibility Center");
        AdditionRateLoc.SetRange("Job No.", "Job No.");
        AdditionRateLoc.SetFilter("Starting Date", '<%1', "Starting Date");
        if AdditionRateLoc.FindLast() then
            if FromInsertPar then begin
                AdditionRateLoc."Ending Date" := "Starting Date" - 1;
                AdditionRateLoc.Modify(false);
            end;

        // Find Line After
        AdditionRate2Loc.Reset();
        AdditionRate2Loc.SetRange("Addition Code", "Addition Code");
        AdditionRate2Loc.SetRange("Gen. Product Posting Group", "Gen. Product Posting Group");
        AdditionRate2Loc.SetRange("Responsibility Center", "Responsibility Center");
        AdditionRate2Loc.SetRange("Job No.", "Job No.");
        AdditionRate2Loc.SetFilter("Starting Date", '>%1', "Starting Date");
        if AdditionRate2Loc.FindFirst() then begin
            if FromInsertPar then
                "Ending Date" := AdditionRate2Loc."Starting Date" - 1
            else
                if AdditionRateLoc."Starting Date" <> 0D then begin
                    AdditionRateLoc."Ending Date" := AdditionRate2Loc."Starting Date" - 1;
                    AdditionRateLoc.Modify(false);
                end;
        end else
            if not FromInsertPar then
                if AdditionRateLoc."Starting Date" <> 0D then begin
                    AdditionRateLoc."Ending Date" := 0D;
                    AdditionRateLoc.Modify(false);
                end;
    end;

    internal procedure UpdateDefaultRate()
    var
        AdditionRateLoc: Record "HISAddition Rate";
    begin
        if "Responsibility Center" <> '' then begin
            if not AdditionRateLoc.Get("Responsibility Center", '', "Addition Code", "Gen. Product Posting Group", "Starting Date") then
                if AdditionRateLoc.Get('', '', "Addition Code", "Gen. Product Posting Group", "Starting Date") then;
        end else
            if AdditionRateLoc.Get('', '', "Addition Code", "Gen. Product Posting Group", "Starting Date") then;
        "Default Addition %" := AdditionRateLoc."Addition %";
    end;
}
