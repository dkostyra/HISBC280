table 50502 HISAdditionRate
{
    Caption = 'Addition Rate';
    DataClassification = CustomerContent;

    fields
    {
        field(1; AdditionCode; Code[10])
        {
            Caption = 'Addition Code';
            TableRelation = HISAddition;
        }
        field(2; GeneralProductPostingGroup; Code[20])
        {
            Caption = 'Gen. Product Posting Group';
            NotBlank = true;
            TableRelation = "Gen. Product Posting Group";

            trigger OnValidate()
            var
                GenProductPostingGroup: Record "Gen. Product Posting Group";
                DoubleRateSetupQst: Label 'In %1 %2, %3 is activated. If you add this value to %4, additions might be calculated twice. Do you want to continue?';
            begin
                if Rec.GeneralProductPostingGroup <> '' then begin
                    GenProductPostingGroup.Get(Rec.GeneralProductPostingGroup);
                    if GenProductPostingGroup.HISUseIndirectCostPerc then
                        if not Confirm(DoubleRateSetupQst, false, GenProductPostingGroup.TableCaption, GenProductPostingGroup, GenProductPostingGroup.FieldCaption(HISUseIndirectCostPerc)) then
                            Error('');
                end;
            end;
        }
        field(3; StartingDate; Date)
        {
            Caption = 'Starting Date';
            NotBlank = true;

            trigger OnValidate()
            begin
                CheckDate();
            end;
        }
        field(4; JobNo; Code[20])
        {
            Caption = 'Job No.';
            NotBlank = false;
            TableRelation = Job;

            trigger OnValidate()
            var
                Job: Record Job;
            begin
                if Rec.JobNo <> '' then begin
                    Job.Get(JobNo);
                    Rec.ResponsibilityCenter := Job."KVSPSAResponsibility Center";
                end else
                    Rec.ResponsibilityCenter := '';
            end;
        }
        field(5; ResponsibilityCenter; Code[10])
        {
            Caption = 'Responsibility Center';
            NotBlank = false;
            TableRelation = "Responsibility Center";
        }
        field(6; WorkPackageCode; Code[20])
        {
            Caption = 'Work Package Code';
            TableRelation = "KVSPSAWork Package";
        }
        field(10; EndingDate; Date)
        {
            Caption = 'Ending Date';
            Editable = false;

            trigger OnValidate()
            begin
                CheckDate();
            end;
        }
        field(11; AdditionPercentage; Decimal)
        {
            Caption = 'Addition %';
            DecimalPlaces = 2 : 5;
        }
        field(12; DefaultAdditionPercentage; Decimal)
        {
            Caption = 'Default Addition %';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; ResponsibilityCenter, JobNo, WorkPackageCode, AdditionCode, GeneralProductPostingGroup, StartingDate)
        {
            Clustered = true;
        }
        key(Key2; JobNo, WorkPackageCode, AdditionCode, GeneralProductPostingGroup, StartingDate, EndingDate) { }
    }

    trigger OnInsert()
    begin
        AdaptOtherLines(true);
    end;

    trigger OnDelete()
    begin
        AdaptOtherLines(false);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label '%1 cannot be renamed.';
    begin
        Error(RenameNotAllowedErr, TableCaption);
    end;

    var

    internal procedure UpdateDefaultRate()
    var
        AdditionRate: Record HISAdditionRate;
    begin
        if Rec.ResponsibilityCenter <> '' then begin
            if not AdditionRate.Get(Rec.ResponsibilityCenter, '', Rec.WorkPackageCode, Rec.AdditionCode, Rec.GeneralProductPostingGroup, Rec.StartingDate) then
                if AdditionRate.Get('', '', Rec.WorkPackageCode, Rec.AdditionCode, Rec.GeneralProductPostingGroup, Rec.StartingDate) then;
        end else
            if AdditionRate.Get('', '', Rec.WorkPackageCode, Rec.AdditionCode, Rec.GeneralProductPostingGroup, Rec.StartingDate) then;
        Rec.DefaultAdditionPercentage := AdditionRate.AdditionPercentage;
    end;

    local procedure AdaptOtherLines(FromInsertTrigger: Boolean)
    var
        FutureAdditionRate, OldAdditionRate : Record HISAdditionRate;
    begin
        // Find Line Before
        OldAdditionRate.Reset();
        OldAdditionRate.SetRange(AdditionCode, Rec.AdditionCode);
        OldAdditionRate.SetRange(GeneralProductPostingGroup, Rec.GeneralProductPostingGroup);
        OldAdditionRate.SetRange(WorkPackageCode, Rec.WorkPackageCode);
        OldAdditionRate.SetRange(ResponsibilityCenter, Rec.ResponsibilityCenter);
        OldAdditionRate.SetRange(JobNo, Rec.JobNo);
        OldAdditionRate.SetFilter(StartingDate, '<%1', Rec.StartingDate);
        if OldAdditionRate.FindLast() then
            if FromInsertTrigger then begin
                OldAdditionRate.EndingDate := Rec.StartingDate - 1;
                OldAdditionRate.Modify(false);
            end;

        // Find Line After
        FutureAdditionRate.Reset();
        FutureAdditionRate.SetRange(AdditionCode, Rec.AdditionCode);
        FutureAdditionRate.SetRange(GeneralProductPostingGroup, Rec.GeneralProductPostingGroup);
        FutureAdditionRate.SetRange(WorkPackageCode, Rec.WorkPackageCode);
        FutureAdditionRate.SetRange(ResponsibilityCenter, Rec.ResponsibilityCenter);
        FutureAdditionRate.SetRange(JobNo, Rec.JobNo);
        FutureAdditionRate.SetFilter(StartingDate, '>%1', Rec.StartingDate);
        if FutureAdditionRate.FindFirst() then begin
            if FromInsertTrigger then
                Rec.EndingDate := FutureAdditionRate.StartingDate - 1
            else
                if OldAdditionRate.StartingDate <> 0D then begin
                    OldAdditionRate.EndingDate := FutureAdditionRate.StartingDate - 1;
                    OldAdditionRate.Modify(false);
                end;
        end else
            if not FromInsertTrigger then
                if OldAdditionRate.StartingDate <> 0D then begin
                    OldAdditionRate.EndingDate := 0D;
                    OldAdditionRate.Modify(false);
                end;
    end;

    local procedure CheckDate()
    var
        StartingDateAfterEndingDateErr: Label 'Starting Date must not be after Ending Date.';
    begin
        if (Rec.StartingDate = 0D) or
           (Rec.EndingDate = 0D)
        then
            exit;
        if Rec.StartingDate > Rec.EndingDate then
            Error(StartingDateAfterEndingDateErr);
    end;
}
