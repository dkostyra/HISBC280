codeunit 50106 "HISExt. Job"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-08  stw     153          Extend Status with Lost
    //                         540          New Field: "Postings allowed until"
    //                                       - Don't block job on validate "Final Invoice Created"
    //                                       set function OpenEvalEntriesExisting from local to global
    //                         38           IndividualFields
    //                         281          New Field "Final Invoice Created" (Boolean)
    //                         102          New Field "Job Posting in Quote"
    //                         1055         new field 50601 Deactivated with Cl. Invoice (Boolean)
    //                         51           New Field: Quote Value (LCY)
    //                         54           New Field Purchase Liability w. OH.(LCY), Change Code
    //                         96           New Field Purch. Liability w. OH.L2 (LCY)
    //                         39           New Field 50800 Outline Agreement No. (Code 20)
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         70           Handle Diff. No. Series
    //                         174          New function "CreateJobShipment"
    //                         38           New Function for Job List PSA
    //                         815/HIS009   New Fields "Job Proceeds", "Post. Sales Inv. Amount Adv."
    //                         922          posting after "Closing Invoice created" allowed, if User "Edit Job Closing"
    //                                       Delete Check in Bill-to contact no. OnValidate (Blocked -> Error Linked Entry)
    //                         922          field 50000: DEU caption changed to "Schlussrechnungsdatum"
    //                                      change status to completed: check UserSetup
    //                         1093         Correct Captions, Editable False for HIS002
    //                         1306         Skip Block Check
    //                         1420         Transfer Administration Job from Job Template to new integrated Dimension Value


    trigger OnRun()
    begin
    end;

    var
        HISMgt: Codeunit "HIS Management";

    [EventSubscriber(ObjectType::Table, 167, 'OnBeforeValidateEvent', 'Status', false, false)]
    local procedure CheckUserPermissionBeforeCompleteStatusInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        UserSetupLoc: Record "User Setup";
    begin
        if Rec.Status <> xRec.Status then begin
            if Rec.Status in [Rec.Status::Completed, Rec.Status::Lost] then begin
                UserSetupLoc.Get(UserId);
                UserSetupLoc.TestField("HISSet Job Status to Completed", true);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnAfterValidateEvent', 'KVSPSAResponsibility Center', false, false)]
    local procedure UpdateDocsFromJobAfterValidateResponsibilityCenterInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        GLSetup: Record "General Ledger Setup";
        DefDim: Record "Default Dimension";
        DimValue: Record "Dimension Value";
    begin
        // HIS253.DAKO++
        GLSetup.Get;
        DefDim."Dimension Code" := GLSetup."Global Dimension 1 Code";
        DefDim."Dimension Value Code" := Rec."Global Dimension 1 Code";
        if Rec."Global Dimension 1 Code" = '' then
            HISMgt.UpdateDocsFromJob(Rec, true, DefDim, true)
        else begin
            DimValue.Get(DefDim."Dimension Code", DefDim."Dimension Value Code");
            HISMgt.UpdateDocsFromJob(Rec, false, DefDim, true);
        end;
        // HIS253.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnAfterValidateEvent', 'KVSPSAClosing Invoice created', false, false)]
    local procedure BlockPSPAfterClosingInvoiceCreated(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    begin
        if Rec."KVSPSAClosing Invoice created" then begin
            BlockPSP(Rec."No.");
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026325, 'OnCopyFieldsFromTmplate', '', false, false)]
    local procedure CopyFieldsFromTemplateOnJobCreation(var JobVar: Record Job; var JobTemplateVar: Record "KVSPSAJob Template")
    begin
        JobVar."HISIndividual Field Caption 1" := JobTemplateVar."HISIndividual Field Caption 1";
        JobVar."HISIndividual Field Value 1" := JobTemplateVar."HISIndividual Field Value 1";
        JobVar."HISIndividual Field Caption 2" := JobTemplateVar."HISIndividual Field Caption 2";
        JobVar."HISIndividual Field Value 2" := JobTemplateVar."HISIndividual Field Value 2";
        JobVar."HISIndividual Field Caption 3" := JobTemplateVar."HISIndividual Field Caption 3";
        JobVar."HISIndividual Field Value 3" := JobTemplateVar."HISIndividual Field Value 3";
        JobVar."HISIndividual Field Caption 4" := JobTemplateVar."HISIndividual Field Caption 4";
        JobVar."HISIndividual Field Value 4" := JobTemplateVar."HISIndividual Field Value 4";
        JobVar."HISIndividual Field Caption 5" := JobTemplateVar."HISIndividual Field Caption 5";
        JobVar."HISIndividual Field Value 5" := JobTemplateVar."HISIndividual Field Value 5";
        JobVar."HISIndividual Field Caption 6" := JobTemplateVar."HISIndividual Field Caption 6";
        JobVar."HISIndividual Field Value 6" := JobTemplateVar."HISIndividual Field Value 6";
        JobVar.Validate("HISOutline Agreement No.", JobTemplateVar."HISOutline Agreement No.");
        JobVar."KVSPSAResponsibility Center" := JobTemplateVar."HISResponsibility Center";
    end;

    local procedure BlockPSP(JobNoPar: Code[20])
    var
        PSAJobPSPHeaderLoc: Record "KVSPSAJobPSPHeader";
    begin
        PSAJobPSPHeaderLoc.Reset;
        PSAJobPSPHeaderLoc.SetRange("Job No.", JobNoPar);
        if PSAJobPSPHeaderLoc.FindFirst then begin
            repeat
                PSAJobPSPHeaderLoc.Validate(Blocked, true);
                PSAJobPSPHeaderLoc.Modify;
            until PSAJobPSPHeaderLoc.Next = 0;
        end;
    end;
}

