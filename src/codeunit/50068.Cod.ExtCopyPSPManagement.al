codeunit 50068 "HISExt. Copy PSP Management"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-09  stw     54           Clear FC Values when copying from another job
    //                         39           Refill OutlineAgreement No.
    //                         139          Get Addendum from WP


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026251, 'OnAfterCopyPSPLineFieldsOnPSPCopy', '', false, false)]
    local procedure CopyMyFieldsAfterCopyPSPLineFieldsOnPSPCopy(var FromPSAJobPSPLineVar: Record "PSA Job PSP Line"; var ToPSAJobPSPLineVar: Record "PSA Job PSP Line")
    var
        FromJobLoc: Record Job;
        ToJobLoc: Record Job;
        WorkPackageLoc: Record "Work Package";
    begin
        FromPSAJobPSPLineVar.TestField("Job No.");
        ToPSAJobPSPLineVar.TestField("Job No.");

        if FromPSAJobPSPLineVar."Job No." <> ToPSAJobPSPLineVar."Job No." then begin
            ToPSAJobPSPLineVar."FC Overhead Level 1 (LCY)" := 0;
            ToPSAJobPSPLineVar."FC Overhead Level 2 (LCY)" := 0;
            ToPSAJobPSPLineVar."FC Administration Oh. (LCY)" := 0;
            ToPSAJobPSPLineVar."FC Sales Overhead (LCY)" := 0;
            ToPSAJobPSPLineVar."FC Risk Overhead (LCY)" := 0;
            ToPSAJobPSPLineVar."FC Interest Overhead (LCY)" := 0;
            ToPSAJobPSPLineVar."FC Total Cost with Oh. (LCY)" := 0;
            ToPSAJobPSPLineVar."Quantity FC" := 0;
            ToPSAJobPSPLineVar."Total Cost (LCY) FC" := 0;
            ToPSAJobPSPLineVar."Total Price (LCY) FC" := 0;
        end;

        FromJobLoc.Get(FromPSAJobPSPLineVar."Job No.");
        ToJobLoc.Get(ToPSAJobPSPLineVar."Job No.");

        if ToJobLoc."Outline Agreement No." <> FromJobLoc."Outline Agreement No." then begin
            if ToPSAJobPSPLineVar."Outline Agreement Performance" then begin
                ToPSAJobPSPLineVar."Outline Agreement No." := ToJobLoc."Outline Agreement No.";
            end else begin
                ToPSAJobPSPLineVar."Outline Agreement No." := '';
            end;
        end;

        if (ToPSAJobPSPLineVar.Type = ToPSAJobPSPLineVar.Type::"Work Package") and
           (ToPSAJobPSPLineVar."No." <> '')
        then begin
            WorkPackageLoc.Get(ToPSAJobPSPLineVar."No.");
            ToPSAJobPSPLineVar.Addendum := WorkPackageLoc.Addendum;
        end;
    end;
}

