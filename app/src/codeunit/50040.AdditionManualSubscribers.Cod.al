codeunit 50040 HISAdditionManualSubscribers
{
    EventSubscriberInstance = Manual;

    // Es gibt keine Möglichkeit, den Check Direkt zu übergehen, beim TEsten auf gesperrte sachkonten müsste hier ein subscriber genutzt werden, der
    // hoffentlich an der Stelle, bevor geprüft wird, vorhanden ist.

    // [EventSubscriber(ObjectType::Table, Database::"G/L Account", OnAfterCheckGLAcc, '', false, false)]
    // local procedure SkipBlockedGLAccCheck(var GLAccount: Record "G/L Account"; var IsHandled: Boolean)
    // begin
    //     IsHandled := true;
    // end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::HISGeneralFunctionsPSA, HISOnCheckPrintingAndAdvanceJobBlocked, '', false, false)]
    local procedure SkipTestBlockedJobsGeneralFunctionsPSA(Job: Record Job; var IsHandled: boolean)
    begin
        IsHandled := true;
    end;
}