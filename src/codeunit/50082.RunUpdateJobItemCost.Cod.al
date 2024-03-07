codeunit 50082 "HISRun Update Job Item Cost"
{
    // 2023-10-18 HIS.DAKO

    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        Job: Record Job;
    begin
        Job.SetRange(Blocked, Job.Blocked::" ");
        Job.SetRange("KVSPSAClosing Invoice created", false);
        Job.SetRange(Status, Job.Status::Open);
        rp_UpdJobItemCost.UseRequestPage(false);
        rp_UpdJobItemCost.SetProperties(true);
        rp_UpdJobItemCost.SetTableView(Job);
        rp_UpdJobItemCost.RunModal();
    end;

    var
        rp_UpdJobItemCost: Report "Update Job Item Cost";
}
