codeunit 50116 "HISExt. Job Document Header"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-12  stw     1051         Insert Translation
    //                                      Fill Purchaser
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS069  2020-04-07  DAKO    KVS1109      New Function "UpdateUnitCostAndWeight"


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5025920, 'OnBeforeInsertEvent', '', false, false)]
    local procedure SetPurchaserBeforeInsert(var Rec: Record "KVSPSAJob Document Header"; RunTrigger: Boolean)
    var
        UserSetupLoc: Record "User Setup";
    begin
        if not RunTrigger then begin
            exit;
        end;

        if not UserSetupLoc.Get(UserId) then begin
            exit;
        end;

        if UserSetupLoc."Salespers./Purch. Code" = '' then begin
            exit;
        end;
        Rec."Purchaser Code" := UserSetupLoc."Salespers./Purch. Code";
    end;

    [EventSubscriber(ObjectType::Table, 5025920, 'OnAfterValidateEvent', 'Language Code', false, false)]
    local procedure GetTranslationAfterValidateLanguageCode(var Rec: Record "KVSPSAJob Document Header"; var xRec: Record "KVSPSAJob Document Header"; CurrFieldNo: Integer)
    begin
        GetTranslation(Rec);
    end;

    local procedure GetTranslation(var JobDocumentHeaderVar: Record "KVSPSAJob Document Header")
    var
        ItemTranslationLoc: Record "Item Translation";
        UoMTranslationLoc: Record "Unit of Measure Translation";
        JobDocumentLineLoc: Record "KVSPSAJob Document Line";
        ItemLoc: Record Item;
        UoMLoc: Record "Unit of Measure";
    begin
        JobDocumentLineLoc.Reset;
        JobDocumentLineLoc.SetRange("Document Type", JobDocumentHeaderVar."Document Type");
        JobDocumentLineLoc.SetRange("Document No.", JobDocumentHeaderVar."No.");
        JobDocumentLineLoc.SetFilter(Type, '%1|%2', JobDocumentLineLoc.Type::Item, JobDocumentLineLoc.Type::Resource);
        if not JobDocumentLineLoc.FindSet then begin
            exit;
        end;

        repeat
            if JobDocumentLineLoc.Type = JobDocumentLineLoc.Type::Item then begin
                if ItemTranslationLoc.Get(JobDocumentLineLoc."No.", JobDocumentLineLoc."Variant Code", JobDocumentHeaderVar."Language Code") then begin
                    JobDocumentLineLoc.Description := ItemTranslationLoc.Description;
                    JobDocumentLineLoc."Description 2" := ItemTranslationLoc."Description 2";
                end;
            end;
            if UoMTranslationLoc.Get(JobDocumentLineLoc."Unit of Measure Code", JobDocumentHeaderVar."Language Code") then begin
                JobDocumentLineLoc."Unit of Measure" := UoMTranslationLoc.Description;
            end;
            if JobDocumentHeaderVar."Language Code" = '' then begin
                if JobDocumentLineLoc.Type = JobDocumentLineLoc.Type::Item then begin
                    if ItemLoc.Get(JobDocumentLineLoc."No.") then begin
                        JobDocumentLineLoc.Description := ItemLoc.Description;
                        JobDocumentLineLoc."Description 2" := ItemLoc."Description 2";
                    end;
                end;
                if UoMLoc.Get(JobDocumentLineLoc."Unit of Measure Code") then begin
                    JobDocumentLineLoc."Unit of Measure" := UoMLoc.Description;
                end;
            end;
            JobDocumentLineLoc.Modify;
        until JobDocumentLineLoc.Next = 0;
    end;

    [EventSubscriber(ObjectType::Table, 5025920, 'OnBeforePrint', '', false, false)]
    local procedure UpdateUnitCostAndWeightBeforePrint(var JobDocumentHeaderVar: Record "KVSPSAJob Document Header")
    begin
        UpdateUnitCostAndWeight(JobDocumentHeaderVar);
    end;

    [EventSubscriber(ObjectType::Page, 5026010, 'OnBeforeActionEvent', 'Action5025863', false, false)]
    local procedure UpdateUnitCostAndWeightBeforeRelease(var Rec: Record "KVSPSAJob Document Header")
    begin
        Rec.TestField(Status, Rec.Status::Open);
        UpdateUnitCostAndWeight(Rec);
    end;

    procedure UpdateUnitCostAndWeight(var JobDocumentHeaderVar: Record "KVSPSAJob Document Header")
    var
        JobsSetupLoc: Record "Jobs Setup";
        rItem: Record Item;
        rJobDocLine: Record "KVSPSAJob Document Line";
    begin
        // HIS069.DAKO++
        JobsSetupLoc.Get;
        if not JobsSetupLoc."Upd. Unit Cost for Job Shipmt." then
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
                    rJobDocLine.Modify;
                end;
            until rJobDocLine.Next = 0;
            Commit;
        end;
        // HIS069.DAKO--
    end;
}

