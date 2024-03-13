codeunit 50009 HISAdditionManualSubscribers
{
    EventSubscriberInstance = Manual;

    // [EventSubscriber(ObjectType::Table, Database::"G/L Account", OnAfterCheckGLAcc, '', false, false)]
    // local procedure SkipBlockedGLAccCheck(var GLAccount: Record "G/L Account"; var IsHandled: Boolean)
    // begin
    //     IsHandled := true;
    // end;
}