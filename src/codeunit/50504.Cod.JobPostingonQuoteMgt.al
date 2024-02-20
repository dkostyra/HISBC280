codeunit 50504 "HISJob Posting on Quote Mgt"
{
    var
        JobsSetup: Record "Jobs Setup";

    [EventSubscriber(ObjectType::Table, Database::Job, 'OnBeforeInsertEvent', '', false, false)]
    local procedure FillPostingInQuoteFromSetupBeforeInsertJob(var Rec: Record Job; RunTrigger: Boolean)
    begin
        // Init Value From Setup
        if Rec.IsTemporary then
            exit;

        JobsSetup.Get();
        Rec."HISJob Posting in Quote" := JobsSetup."KVSPSAJob Posting in Quote";
    end;
}
