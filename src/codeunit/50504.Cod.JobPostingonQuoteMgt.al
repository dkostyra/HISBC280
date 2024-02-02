codeunit 50504 "HISJob Posting on Quote Mgt"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     102          Created


    trigger OnRun()
    begin
    end;

    var
        JobsSetup: Record "Jobs Setup";

    [EventSubscriber(ObjectType::Table, 167, 'OnBeforeInsertEvent', '', false, false)]
    local procedure FillPostingInQuoteFromSetupBeforeInsertJob(var Rec: Record Job; RunTrigger: Boolean)
    begin
        // Init Value From Setup
        if Rec.IsTemporary then begin
            exit;
        end;

        JobsSetup.Get;
        Rec."HISJob Posting in Quote" := JobsSetup."KVSPSAJob Posting in Quote";
    end;
}

