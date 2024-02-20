codeunit 50610 "HISJob Reporting Subscribers"
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure FillEffortTypeInBudgetLineAfterValidateNo(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    var
        GLAccountLoc: Record "G/L Account";
        ItemLoc: Record Item;
        ResourceLoc: Record Resource;
        ResourceGroupLoc: Record "Resource Group";
    begin
        if Rec."No." = '' then
            exit;

        case Rec.Type of
            Rec.Type::"G/L Account":
                begin
                    GLAccountLoc.Get(Rec."No.");
                    Rec."HISEffort Type Code" := GLAccountLoc."HISEffort Type Code";
                end;
            Rec.Type::"Group (Resource)":
                begin
                    ResourceGroupLoc.Get(Rec."No.");
                    Rec."HISEffort Type Code" := ResourceGroupLoc."HISEffort Type Code";
                end;
            Rec.Type::Item:
                begin
                    ItemLoc.Get(Rec."No.");
                    Rec."HISEffort Type Code" := ItemLoc."HISEffort Type Code";
                end;
            Rec.Type::Resource:
                begin
                    ResourceLoc.Get(Rec."No.");
                    Rec."HISEffort Type Code" := ResourceLoc."HISEffort Type Code";
                end;
            else
                Rec.FieldError(Rec.Type);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job BudgetLine Template", 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure FillEffortTypeInBudgetLineTemplateAfterValidateNo(var Rec: Record "KVSPSA Job BudgetLine Template"; var xRec: Record "KVSPSA Job BudgetLine Template"; CurrFieldNo: Integer)
    var
        GLAccountLoc: Record "G/L Account";
        ItemLoc: Record Item;
        ResourceLoc: Record Resource;
        ResourceGroupLoc: Record "Resource Group";
    begin
        if Rec."No." = '' then
            exit;

        case Rec.Type of
            Rec.Type::"G/L Account":
                begin
                    GLAccountLoc.Get(Rec."No.");
                    Rec."HISEffort Type Code" := GLAccountLoc."HISEffort Type Code";
                end;
            Rec.Type::"Group (Resource)":
                begin
                    ResourceGroupLoc.Get(Rec."No.");
                    Rec."HISEffort Type Code" := ResourceGroupLoc."HISEffort Type Code";
                end;
            Rec.Type::Item:
                begin
                    ItemLoc.Get(Rec."No.");
                    Rec."HISEffort Type Code" := ItemLoc."HISEffort Type Code";
                end;
            Rec.Type::Resource:
                begin
                    ResourceLoc.Get(Rec."No.");
                    Rec."HISEffort Type Code" := ResourceLoc."HISEffort Type Code";
                end;
            else
                Rec.FieldError(Rec.Type);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure FillEffortRangeInPSPLineAfterValidateNo(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    var
        WorkPackageLoc: Record "KVSPSAWork Package";
    begin
        if (Rec."No." = '') or
   (Rec.Type <> Rec.Type::"Work Package")
then
            exit;
        WorkPackageLoc.Get(Rec."No.");
        Rec."HISEffort Range Code" := WorkPackageLoc."HISEffort Range Code";
    end;

    [EventSubscriber(ObjectType::Page, Page::"Job Card", 'OnAfterActionEvent', 'HISJobReporting', false, false)]
    local procedure PrintJobReportingFromPageJobCard(var Rec: Record Job)
    begin
        PrintJobReporting(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Job List", 'OnAfterActionEvent', 'HISJobReporting', false, false)]
    local procedure PrintJobReportingFromPageJobList(var Rec: Record Job)
    begin
        PrintJobReporting(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"KVSPSAPSP Lines with Budget", 'OnAfterActionEvent', 'HISJobReporting', false, false)]
    local procedure PrintJobReportingFromPagePSPLinesWithBudget(var Rec: Record KVSPSAJobPSPLine)
    var
        JobLoc: Record Job;
    begin
        Rec.TestField("Job No.");
        JobLoc.Get(Rec."Job No.");
        PrintJobReporting(JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, Page::KVSPSAJobPSPHeader, 'OnAfterActionEvent', 'HISJobReporting', false, false)]
    local procedure PrintJobReportingFromPagePSAJobPSPHeader(var Rec: Record KVSPSAJobPSPHeader)
    var
        JobLoc: Record Job;
    begin
        Rec.TestField("Job No.");
        JobLoc.Get(Rec."Job No.");
        PrintJobReporting(JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, Page::"KVSPSAJob Forecast Card", 'OnAfterActionEvent', 'HISJobReporting', false, false)]
    local procedure PrintJobReportingFromPageJobForecastCard(var Rec: Record "KVSPSAJob Forecast Header")
    var
        JobLoc: Record Job;
    begin
        Rec.TestField("Job No.");
        JobLoc.Get(Rec."Job No.");
        PrintJobReporting(JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, Page::"KVSPSAJob Forecast List", 'OnAfterActionEvent', 'HISJobReporting', false, false)]
    local procedure PrintJobReportingFromPageJobForecastList(var Rec: Record "KVSPSAJob Forecast Header")
    var
        JobLoc: Record Job;
    begin
        Rec.TestField("Job No.");
        JobLoc.Get(Rec."Job No.");
        PrintJobReporting(JobLoc);
    end;

    local procedure PrintJobReporting(var JobVar: Record Job)
    var
        JobLoc: Record Job;
    begin
        JobLoc := JobVar;
        JobLoc.SetRecFilter();
        Report.Run(Report::"HISJob Reporting", true, true, JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Job Card", 'OnAfterActionEvent', 'HISDirectoryContrMgt', false, false)]
    local procedure PrintDirectoryConstrMgtFromPageJobCard(var Rec: Record Job)
    begin
        PrintDirectoryConstrMgt(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Job List", 'OnAfterActionEvent', 'HISDirectoryContrMgt', false, false)]
    local procedure PrintDirectoryConstrMgtFromPageJobList(var Rec: Record Job)
    begin
        PrintDirectoryConstrMgt(Rec);
    end;

    local procedure PrintDirectoryConstrMgt(var JobVar: Record Job)
    var
        JobLoc: Record Job;
    begin
        JobLoc.SetRange("No.", JobVar."No.");
        Report.Run(Report::"Directory Folder Constr. Mgt.", true, true, JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Job Card", 'OnAfterActionEvent', 'HISProjectLabelConstr', false, false)]
    local procedure PrintProjectLblConstrFolderFromPageJobCard(var Rec: Record Job)
    begin
        PrintProjectLblConstrFolder(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Job List", 'OnAfterActionEvent', 'HISProjectLabelConstr', false, false)]
    local procedure PrintProjectLblConstrFolderFromPageJobList(var Rec: Record Job)
    begin
        PrintProjectLblConstrFolder(Rec);
    end;

    local procedure PrintProjectLblConstrFolder(var JobVar: Record Job)
    var
        JobLoc: Record Job;
    begin
        JobLoc.SetRange("No.", JobVar."No.");
        Report.Run(Report::"Project Label Constr. Folder", true, true, JobLoc);
    end;
}
