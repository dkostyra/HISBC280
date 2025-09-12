report 50009 HISCopyPSPTemplatePerStep
{
    ApplicationArea = All;
    Caption = 'CopyPSPTemplatePerStep';
    UsageCategory = Tasks;
    ProcessingOnly = true;

    dataset
    {

        dataitem(Job; Job)
        {
            trigger OnPreDataItem()
            begin
                PSPTemplateHeader.GET(PSPTemplateCode);
            end;

            trigger OnAfterGetRecord()
            var
                PSPHeader: Record KVSPSAJobPSPHeader;

            begin
                GetPSPHeader(PSPHeader, Job);
                JobSteps.SetRange("Job No.", Job."No.");
                if JobSteps.FindSet() then
                    repeat
                        HISAddPSPLinesFromTemplate(GetLastLineNo(PSPHeader), PSPHeader, JobSteps.Code, Job, PSPTemplateHeader);
                    until JobSteps.Next() = 0;

            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(HISPSPTemplateCode; PSPTemplateCode)
                    {
                        Caption = 'PSP Template Code';
                        ApplicationArea = All;
                        TableRelation = "KVSPSAJob Template".Code;
                    }
                }
            }
        }
        trigger OnOpenPage()
        begin
            JobsSetup.Get();
            PSPTemplateCode := JobsSetup.HISStepPSPTemplate;
        end;

    }
    local procedure HISAddPSPLinesFromTemplate(NextLineNo: Integer; PSPHeader: Record KVSPSAJobPSPHeader; StepCode: Code[20]; Job: Record Job; JobTemplate: Record "KVSPSAJob Template")
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
        CopyPSPTemplateMgt: Codeunit KVSPSACopyPSPTemplateMgmt;
    begin
        JobPSPLine.SetRange("Job No.", Job."No.");
        JobPSPLine.SetRange("Version No.", PSPHeader."Version No.");
        JobPSPLine.SetRange("Step Code", StepCode);
        JobPSPLine.SetRange(Active, true);
        if not JobPSPLine.IsEmpty then
            exit;

        JobPSPLine.Init();
        JobPSPLine.SetSkipWPText(true);
        JobPSPLine."Job No." := PSPHeader."Job No.";
        JobPSPLine."Job Budget Name" := PSPHeader."Job Budget Name";
        JobPSPLine."Version No." := PSPHeader."Version No.";
        JobPSPLine."Line No." := NextLineNo;
        JobPSPLine.Insert(true);
        JobPSPLine."Invoice Currency Factor" := PSPHeader."Invoice Currency Factor";
        JobPSPLine."Invoice Currency Date" := PSPHeader."Invoice Currency Date";
        JobPSPLine."Starting Date" := 0D;
        JobPSPLine."Ending Date" := 0D;
        JobPSPLine.PSPStatus := JobPSPLine.PSPStatus::Open;
        JobPSPLine.Active := true;
        JobPSPLine."Location Code" := Job."Location Code";
        JobPSPLine."Bin Code" := Job."Bin Code";
        JobPSPLine.Type := JobPSPLine.Type::Block;
        JobPSPLine."No." := JobTemplate.Code;
        JobPSPLine.Validate(Type, JobPSPLine.Type::Block);
        JobPSPLine.Validate("No.", JobTemplate.Code);
        JobPSPLine.Validate("Step Code", StepCode);
        JobPSPLine.Modify(true);

        CopyPSPTemplateMgt.SetHideConfirm(true);
        CopyPSPTemplateMgt.SetHideMessage(true);
        CopyPSPTemplateMgt.SetCommitIsSupressed(true);
        CopyPSPTemplateMgt.ExplodeCatalog(JobPSPLine);
        CopyPSPTemplateMgt.SetHideConfirm(false);
        CopyPSPTemplateMgt.SetHideMessage(false);
        CopyPSPTemplateMgt.SetCommitIsSupressed(false);
        SetStepDescription(JobSteps, PSPHeader);
    end;

    local procedure GetLastLineNo(PSPHeader: Record KVSPSAJobPSPHeader): Integer
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        JobPSPLine.SetRange("Job No.", PSPHeader."Job No.");
        JobPSPLine.SetRange("Job Budget Name", PSPHeader."Job Budget Name");
        JobPSPLine.SetRange("Version No.", PSPHeader."Version No.");
        if not JobPSPLine.FindLast() then
            exit(10000);

        exit(JobPSPLine."Line No." + 10000);
    end;

    local procedure GetPSPHeader(var PSPHeader: Record KVSPSAJobPSPHeader; Job: Record Job)
    begin
        Job.CalcFields("KVSPSAActive Job Budget Name", "KVSPSAActive Version No.");
        PSPHeader.Get(Job."No.", Job."KVSPSAActive Job Budget Name", Job."KVSPSAActive Version No.");
    end;

    local procedure SetStepDescription(JobStepsPar: Record KVSPSAStep; PSPHeader: Record KVSPSAJobPSPHeader)
    var
        PSPLine: Record KVSPSAJobPSPLine;
    begin
        PSPLine.SetRange("Job No.", PSPHeader."Job No.");
        PSPLine.SetRange("Version No.", PSPHeader."Version No.");
        PSPLine.SetRange(Type, PSPLine.Type::"Begin-Total");
        if PSPLine.FindLast() then begin
            PSPLine.Description := JobStepsPar.Description;
            PSPLine.Modify();
        end;
        PSPLine.Reset();
        PSPLine.SetRange("Job No.", PSPHeader."Job No.");
        PSPLine.SetRange("Version No.", PSPHeader."Version No.");
        PSPLine.SetRange(Type, PSPLine.Type::"End-Total");
        if PSPLine.FindLast() then begin
            PSPLine.Description := JobStepsPar.Description;
            PSPLine.Modify();
        end;

    end;

    var
        PSPTemplateHeader: Record "KVSPSAJob Template";
        JobSteps: Record KVSPSAStep;
        JobsSetup: Record "Jobs Setup";
        PSPTemplateCode: Code[20];

}
