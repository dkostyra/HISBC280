codeunit 50610 "HISJob Reporting Subscribers"
{
    internal procedure PrintJobReporting(var JobVar: Record Job)
    var
        JobLoc: Record Job;
    begin
        JobLoc := JobVar;
        JobLoc.SetRecFilter();
        Report.Run(Report::"HISJob Reporting", true, true, JobLoc);
    end;


    internal procedure PrintDirectoryConstrMgt(var JobVar: Record Job)
    var
        JobLoc: Record Job;
    begin
        JobLoc.SetRange("No.", JobVar."No.");
        Report.Run(Report::"Directory Folder Constr. Mgt.", true, true, JobLoc);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Job Card", OnAfterActionEvent, HISProjectLabelConstr, false, false)]
    local procedure PrintProjectLblConstrFolderFromPageJobCard(var Rec: Record Job)
    begin
        PrintProjectLblConstrFolder(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Job List", OnAfterActionEvent, HISProjectLabelConstr, false, false)]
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
