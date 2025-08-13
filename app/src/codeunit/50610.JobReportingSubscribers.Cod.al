codeunit 50610 HISJobReportingMgt
{
    procedure PrintProjectLblConstrFolder(var ForJob: Record Job)
    var
        Job: Record Job;
    begin
        Job.SetRange("No.", ForJob."No.");
        Report.Run(Report::HISProjectLabelConstrFolder, true, true, Job);
    end;

    internal procedure PrintDirectoryConstrMgt(var ForJob: Record Job)
    var
        Job: Record Job;
    begin
        Job.SetRange("No.", ForJob."No.");
        Report.Run(Report::HISDirectoryFolderConstrMgt, true, true, Job);
    end;

    internal procedure PrintJobReporting(var ForJob: Record Job)
    var
        Job: Record Job;
    begin
        Job := ForJob;
        Job.SetRecFilter();
        Report.Run(Report::HISJobReporting, true, true, Job);
    end;
}
