codeunit 50116 "HISExt. Job Document Header"
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Document Header", 'OnBeforeInsertEvent', '', false, false)]
    local procedure SetPurchaserBeforeInsert(var Rec: Record "KVSPSAJob Document Header"; RunTrigger: Boolean)
    var
        UserSetupLoc: Record "User Setup";
    begin
        if not RunTrigger then
            exit;

        if not UserSetupLoc.Get(UserId) then
            exit;

        if UserSetupLoc."Salespers./Purch. Code" = '' then
            exit;
        Rec."HISPurchaser Code" := UserSetupLoc."Salespers./Purch. Code";
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Document Header", 'OnAfterValidateEvent', 'Language Code', false, false)]
    local procedure GetTranslationAfterValidateLanguageCode(var Rec: Record "KVSPSAJob Document Header"; var xRec: Record "KVSPSAJob Document Header"; CurrFieldNo: Integer)
    begin
        GetTranslation(Rec);
    end;

    local procedure GetTranslation(var JobDocumentHeaderVar: Record "KVSPSAJob Document Header")
    var
        ItemLoc: Record Item;
        ItemTranslationLoc: Record "Item Translation";
        JobDocumentLineLoc: Record "KVSPSAJob Document Line";
        UoMLoc: Record "Unit of Measure";
        UoMTranslationLoc: Record "Unit of Measure Translation";
    begin
        JobDocumentLineLoc.Reset();
        JobDocumentLineLoc.SetRange("Document Type", JobDocumentHeaderVar."Document Type");
        JobDocumentLineLoc.SetRange("Document No.", JobDocumentHeaderVar."No.");
        JobDocumentLineLoc.SetFilter(Type, '%1|%2', JobDocumentLineLoc.Type::Item, JobDocumentLineLoc.Type::Resource);
        if not JobDocumentLineLoc.FindSet() then
            exit;

        repeat
            if JobDocumentLineLoc.Type = JobDocumentLineLoc.Type::Item then
                if ItemTranslationLoc.Get(JobDocumentLineLoc."No.", JobDocumentLineLoc."Variant Code", JobDocumentHeaderVar."Language Code") then begin
                    JobDocumentLineLoc.Description := ItemTranslationLoc.Description;
                    JobDocumentLineLoc."Description 2" := ItemTranslationLoc."Description 2";
                end;
            if UoMTranslationLoc.Get(JobDocumentLineLoc."Unit of Measure Code", JobDocumentHeaderVar."Language Code") then
                JobDocumentLineLoc."Unit of Measure" := UoMTranslationLoc.Description;
            if JobDocumentHeaderVar."Language Code" = '' then begin
                if JobDocumentLineLoc.Type = JobDocumentLineLoc.Type::Item then
                    if ItemLoc.Get(JobDocumentLineLoc."No.") then begin
                        JobDocumentLineLoc.Description := ItemLoc.Description;
                        JobDocumentLineLoc."Description 2" := ItemLoc."Description 2";
                    end;
                if UoMLoc.Get(JobDocumentLineLoc."Unit of Measure Code") then
                    JobDocumentLineLoc."Unit of Measure" := UoMLoc.Description;
            end;
            JobDocumentLineLoc.Modify();
        until JobDocumentLineLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Document Header", 'OnBeforePrint', '', false, false)]
    local procedure UpdateUnitCostAndWeightBeforePrint(var JobDocumentHeaderVar: Record "KVSPSAJob Document Header")
    begin
        UpdateUnitCostAndWeight(JobDocumentHeaderVar);
    end;

    [EventSubscriber(ObjectType::Page, Page::"KVSPSAJob Shipment", 'OnBeforeActionEvent', Print, false, false)]
    local procedure UpdateUnitCostAndWeightBeforeRelease(var Rec: Record "KVSPSAJob Document Header")
    begin
        Rec.TestField(Status, Rec.Status::Open);
        UpdateUnitCostAndWeight(Rec);
    end;

    procedure UpdateUnitCostAndWeight(var JobDocumentHeaderVar: Record "KVSPSAJob Document Header")
    var
        rItem: Record Item;
        JobsSetupLoc: Record "Jobs Setup";
        rJobDocLine: Record "KVSPSAJob Document Line";
    begin
        // HIS069.DAKO++
        JobsSetupLoc.Get();
        if not JobsSetupLoc."HISUpdUnitCost for Job Shipmt." then
            exit;
        rJobDocLine.SetRange("Document Type", JobDocumentHeaderVar."Document Type");
        rJobDocLine.SetRange("Document No.", JobDocumentHeaderVar."No.");
        rJobDocLine.SetRange(Type, rJobDocLine.Type::Item);
        if rJobDocLine.FindSet(true) then begin
            repeat
                if rItem.Get(rJobDocLine."No.") then begin
                    rJobDocLine.Validate("Unit Cost (LCY)", rItem."Unit Cost");
                    rJobDocLine.Validate("Net Weight", rItem."Net Weight");
                    rJobDocLine.Validate("Gross Weight", rItem."Gross Weight");
                    rJobDocLine.Modify();
                end;
            until rJobDocLine.Next() = 0;
            Commit();
        end;
        // HIS069.DAKO--
    end;
}
