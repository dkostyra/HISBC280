codeunit 50610 "HISJob Reporting Subscribers"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     51           Created
    //                         100          New Functions to print Job Report from Forecast
    //                         185          Fill Effort Type in Budget Line Template
    //                         172          Print Report 50006 from Job Pages
    //                         173          Print Report 50007 from Job Pages


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure FillEffortTypeInBudgetLineAfterValidateNo(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
    var
        GLAccountLoc: Record "G/L Account";
        ResourceGroupLoc: Record "Resource Group";
        ItemLoc: Record Item;
        ResourceLoc: Record Resource;
    begin
        with Rec do begin
            if "No." = '' then begin
                exit;
            end;

            case Type of
                Type::"Account (G/L)":
                    begin
                        GLAccountLoc.Get("No.");
                        "Effort Type Code" := GLAccountLoc."Effort Type Code";
                    end;
                Type::"Group (Resource)":
                    begin
                        ResourceGroupLoc.Get("No.");
                        "Effort Type Code" := ResourceGroupLoc."Effort Type Code";
                    end;
                Type::Item:
                    begin
                        ItemLoc.Get("No.");
                        "Effort Type Code" := ItemLoc."Effort Type Code";
                    end;
                Type::Resource:
                    begin
                        ResourceLoc.Get("No.");
                        "Effort Type Code" := ResourceLoc."Effort Type Code";
                    end;
                else
                    FieldError(Type);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5025886, 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure FillEffortTypeInBudgetLineTemplateAfterValidateNo(var Rec: Record "PSA Job Budget Line Template"; var xRec: Record "PSA Job Budget Line Template"; CurrFieldNo: Integer)
    var
        GLAccountLoc: Record "G/L Account";
        ResourceGroupLoc: Record "Resource Group";
        ItemLoc: Record Item;
        ResourceLoc: Record Resource;
    begin
        with Rec do begin
            if "No." = '' then begin
                exit;
            end;

            case Type of
                Type::"Account (G/L)":
                    begin
                        GLAccountLoc.Get("No.");
                        "Effort Type Code" := GLAccountLoc."Effort Type Code";
                    end;
                Type::"Group (Resource)":
                    begin
                        ResourceGroupLoc.Get("No.");
                        "Effort Type Code" := ResourceGroupLoc."Effort Type Code";
                    end;
                Type::Item:
                    begin
                        ItemLoc.Get("No.");
                        "Effort Type Code" := ItemLoc."Effort Type Code";
                    end;
                Type::Resource:
                    begin
                        ResourceLoc.Get("No.");
                        "Effort Type Code" := ResourceLoc."Effort Type Code";
                    end;
                else
                    FieldError(Type);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure FillEffortRangeInPSPLineAfterValidateNo(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    var
        WorkPackageLoc: Record "Work Package";
    begin
        with Rec do begin
            if ("No." = '') or
               (Type <> Type::"Work Package")
            then begin
                exit;
            end;
            WorkPackageLoc.Get("No.");
            "Effort Range Code" := WorkPackageLoc."Effort Range Code";
        end;
    end;

    [EventSubscriber(ObjectType::Page, 88, 'OnAfterActionEvent', 'JobReporting', false, false)]
    local procedure PrintJobReportingFromPageJobCard(var Rec: Record Job)
    begin
        PrintJobReporting(Rec);
    end;

    [EventSubscriber(ObjectType::Page, 89, 'OnAfterActionEvent', 'JobReporting', false, false)]
    local procedure PrintJobReportingFromPageJobList(var Rec: Record Job)
    begin
        PrintJobReporting(Rec);
    end;

    [EventSubscriber(ObjectType::Page, 5026056, 'OnAfterActionEvent', 'JobReporting', false, false)]
    local procedure PrintJobReportingFromPagePSPLinesWithBudget(var Rec: Record "PSA Job PSP Line")
    var
        JobLoc: Record Job;
    begin
        Rec.TestField("Job No.");
        JobLoc.Get(Rec."Job No.");
        PrintJobReporting(JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, 5026270, 'OnAfterActionEvent', 'JobReporting', false, false)]
    local procedure PrintJobReportingFromPagePSAJobPSPHeader(var Rec: Record "PSA Job PSP-Header")
    var
        JobLoc: Record Job;
    begin
        Rec.TestField("Job No.");
        JobLoc.Get(Rec."Job No.");
        PrintJobReporting(JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, 5026100, 'OnAfterActionEvent', 'JobReporting', false, false)]
    local procedure PrintJobReportingFromPageJobForecastCard(var Rec: Record "Job Forecast Header")
    var
        JobLoc: Record Job;
    begin
        Rec.TestField("Job No.");
        JobLoc.Get(Rec."Job No.");
        PrintJobReporting(JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, 5026102, 'OnAfterActionEvent', 'JobReporting', false, false)]
    local procedure PrintJobReportingFromPageJobForecastList(var Rec: Record "Job Forecast Header")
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
        JobLoc.SetRecFilter;
        REPORT.Run(REPORT::"Job Reporting", true, true, JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, 88, 'OnAfterActionEvent', 'DirectoryContrMgt', false, false)]
    local procedure PrintDirectoryConstrMgtFromPageJobCard(var Rec: Record Job)
    begin
        PrintDirectoryConstrMgt(Rec);
    end;

    [EventSubscriber(ObjectType::Page, 89, 'OnAfterActionEvent', 'DirectoryContrMgt', false, false)]
    local procedure PrintDirectoryConstrMgtFromPageJobList(var Rec: Record Job)
    begin
        PrintDirectoryConstrMgt(Rec);
    end;

    local procedure PrintDirectoryConstrMgt(var JobVar: Record Job)
    var
        JobLoc: Record Job;
    begin
        JobLoc.SetRange("No.", JobVar."No.");
        REPORT.Run(REPORT::"Directory Folder Constr. Mgt.", true, true, JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, 88, 'OnAfterActionEvent', 'ProjectLabelConstr', false, false)]
    local procedure PrintProjectLblConstrFolderFromPageJobCard(var Rec: Record Job)
    begin
        PrintProjectLblConstrFolder(Rec);
    end;

    [EventSubscriber(ObjectType::Page, 89, 'OnAfterActionEvent', 'ProjectLabelConstr', false, false)]
    local procedure PrintProjectLblConstrFolderFromPageJobList(var Rec: Record Job)
    begin
        PrintProjectLblConstrFolder(Rec);
    end;

    local procedure PrintProjectLblConstrFolder(var JobVar: Record Job)
    var
        JobLoc: Record Job;
    begin
        JobLoc.SetRange("No.", JobVar."No.");
        REPORT.Run(REPORT::"Project Label Constr. Folder", true, true, JobLoc);
    end;
}

