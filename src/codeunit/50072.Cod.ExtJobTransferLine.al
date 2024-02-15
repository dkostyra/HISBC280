codeunit 50072 "HISExt. Job Transfer Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-13  stw     39           Add "Outline Agreement No."
    // 
    // 
    // HIS.DAKO  2023-03-20   Get Gen. Prod. Posting Group from Work Package


    trigger OnRun()
    begin
    end;
    // ToDo : Missing Events

    // [EventSubscriber(ObjectType::Codeunit, 1004, 'OnAfterFoundActivePsplineInCopyFieldsFromJnlLineToLedgEntry', '', false, false)]
    // local procedure TransferOutlineAgreementNo(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine; var JobLedgerEntryVar: Record "Job Ledger Entry")
    // begin
    //     // Fill on Posting only, not in Job Journal Line.
    //     // This Search will be made regardless of other info;
    //     // But so a lot of filling in job journal line does not have to be made, with many more changes

    //     JobLedgerEntryVar."HISOutline Agreement No." := PSAJobPSPLineVar."HISOutline Agreement No.";
    // end;

    // [EventSubscriber(ObjectType::Codeunit, 1004, 'OnAfterCopyFieldsFromZDELineToJobJnlLine', '', false, false)]
    // local procedure TransferGenProdPostGrpFromWorkPackageToJournalLine(ZDELinePar: Record "KVSPSAZDE-Line"; ZDEHeaderPar: Record "KVSPSAZDE-Header"; var JobJournalLineVar: Record "Job Journal Line")
    // var
    //     WorkPackage: Record "KVSPSAWork Package";
    // begin
    //     // HIS.DAKO++

    //     // Get Gen. Prod. Posting Group from Work Package.
    //     // Try to skip Addition for JobTime Transfer to Tempvision in Case of "Spesen"

    //     //IF WorkPackage.GET(JobJournalLineVar."Work Package Code") THEN
    //     //  IF WorkPackage."Gen. Prod. Posting Group" <> '' THEN
    //     //    JobJournalLineVar."Gen. Prod. Posting Group" := WorkPackage."Gen. Prod. Posting Group" ;

    //     // HIS.DAKO--
    // end;
}

