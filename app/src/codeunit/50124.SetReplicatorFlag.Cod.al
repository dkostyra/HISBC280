codeunit 50124 HISSetReplicatorFlag
{
    trigger OnRun()
    begin
        CheckJobs('Hörmann Logistik');
    end;

    local procedure CheckJobs(pCompanyName: Text)
    var
        MyJobs: Record Job;
    begin
        MyJobs.SetRange(HISReplicated, false);
        if MyJobs.FindSet(true) then
            repeat
                if CheckJob(MyJobs."No.", pCompanyName) then begin
                    MyJobs.HISReplicated := true;
                    MyJobs.Modify();
                end;
            until MyJobs.Next() = 0;
    end;


    local procedure CheckJob(pJobNo: Code[20]; pCompanyName: Text): Boolean
    var
        Job: Record Job;
    begin
        Job.ChangeCompany(pCompanyName);
        if Job.Get(pJobNo) then
            exit(true)
        else
            exit(false);
    end;



}
