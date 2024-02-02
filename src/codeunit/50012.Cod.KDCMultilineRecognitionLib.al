codeunit 50012 "KDC Multiline Recognition Lib"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw                  MultiLine Recognition:
    //                                      Object created
    // 
    // 
    // Hint when importing this object into a customer database:
    // This codeunit contains several subscriber to DocumentCapture Event Publishers, based on DC-Version 6.50.01. These Publishers may not exist in older DC Versions.
    // So if you use a DC-Version < 6.50.01, please check if all subscriber of this codeunit are active.
    // You may use the event subsriber list found via Tools\Debugger\"Event Subsribtions" to do so.


    trigger OnRun()
    begin
    end;

    local procedure __SUBSCRIBER__()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 6085580, 'OnAfterValidateEvent', 'Required', true, false)]
    local procedure UpdateReferencingMultilineFieldsTemplateFieldOnAfterValidateRequired(var Rec: Record "CDC Template Field"; var xRec: Record "CDC Template Field"; CurrFieldNo: Integer)
    begin
        UpdateReferencingMultiLineFields(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 6085580, 'OnAfterValidateEvent', 'Search for Value', true, false)]
    local procedure UpdateReferencingMultilineFieldsTemplateFieldOnAfterValidateSearchForValue(var Rec: Record "CDC Template Field"; var xRec: Record "CDC Template Field"; CurrFieldNo: Integer)
    begin
        UpdateReferencingMultiLineFields(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 6085580, 'OnAfterDeleteEvent', '', true, false)]
    local procedure UpdateReferencingMultilineFieldsTemplateFieldOnAfterDelete(var Rec: Record "CDC Template Field"; RunTrigger: Boolean)
    begin
        UpdateReferencingMultiLineFields(Rec);
    end;

    [EventSubscriber(ObjectType::Codeunit, 6085576, 'OnAfterUpdateFieldValue', '', true, false)]
    local procedure UpdateMultiLineDataCaptureMgtOnAfterUpdateFieldValue(DocumentNo: Code[20]; PageNo: Integer; LineNo: Integer; var "Field": Record "CDC Template Field"; Word: Text[1024]; Manual: Boolean; UpdatedByUser: Boolean)
    begin
        UpdateMultilineDataAfterCapture(Field, DocumentNo, LineNo, Manual, UpdatedByUser);
    end;

    local procedure __FUNCTIONS__()
    begin
    end;

    internal procedure MultilineRecognitionIsActive(): Boolean
    var
        DocumentCaptureSetupLoc: Record "CDC Document Capture Setup";
    begin
        DocumentCaptureSetupLoc.Get;

        exit(DocumentCaptureSetupLoc."HISMulti-Line Recognition Mode" > DocumentCaptureSetupLoc."HISMulti-Line Recognition Mode"::" ");
    end;

    internal procedure UpdateFieldsForMultiLineField(var Rec: Record "CDC Template Field")
    var
        MultilineRecognitionMgtLoc: Codeunit "KDC Multiline Recognition Mgt";
    begin
        if Rec.IsTemporary then
            exit;
        if not Rec."HISMultiline Field" then
            exit;
        if not MultilineRecognitionIsActive then
            exit;

        Rec.TestField(Type, Rec.Type::Line);
        Rec.Validate("Search for Value", true);

        // Update Own offset
        if Rec."HISMultiline Reference Field" <> '' then begin
            MultilineRecognitionMgtLoc.CheckIfReferenceFieldIsValidAndUpdateIt(Rec, '');
            MultilineRecognitionMgtLoc.UpdateOffsetByReferenceField(Rec, '');
        end;

        // Update other referencing fields offsets
        UpdateReferencingMultiLineFields(Rec);

        //Update template
        MultilineRecognitionMgtLoc.UpdateTemplateForMultilineRecognition(Rec."Template No.");
    end;

    local procedure UpdateReferencingMultiLineFields(var Rec: Record "CDC Template Field")
    var
        TemplateFieldLoc: Record "CDC Template Field";
        MultilineRecognitionMgtLoc: Codeunit "KDC Multiline Recognition Mgt";
    begin
        if Rec.IsTemporary then
            exit;
        if not MultilineRecognitionIsActive then
            exit;
        if Rec.Type <> Rec.Type::Line then
            exit;

        TemplateFieldLoc.SetRange("Template No.", Rec."Template No.");
        TemplateFieldLoc.SetRange(Type, Rec.Type::Line);
        TemplateFieldLoc.SetRange("HISMultiline Field", true);
        TemplateFieldLoc.SetRange("HISMultiline Reference Field", Rec.Code);
        if TemplateFieldLoc.FINDSET(TRUE) then begin
            repeat
                MultilineRecognitionMgtLoc.AutoAssignReferenceFieldWithUnkownDocValue(TemplateFieldLoc, '');
                TemplateFieldLoc.Modify(false);
            until TemplateFieldLoc.Next = 0;
        end;
    end;

    internal procedure UpdateOffsetByReferenceField(var TemplateFieldVar: Record "CDC Template Field")
    var
        MultilineRecognitionMgtLoc: Codeunit "KDC Multiline Recognition Mgt";
    begin
        if TemplateFieldVar.IsTemporary then
            exit;
        if (not TemplateFieldVar."HISMultiline Field") or (TemplateFieldVar."HISMultiline Reference Field" = '') then
            exit;

        MultilineRecognitionMgtLoc.UpdateOffsetByReferenceField(TemplateFieldVar, '');
    end;

    internal procedure ShowVariableHeightWizardIfManuallyAssigned(var Rec: Record "CDC Template Field"; var xRec: Record "CDC Template Field"; CurrFieldNo: Integer)
    var
        DocValueLoc: Record "CDC Document Value";
        C_NoDocValueExistsErrLoc: Label 'No Value has been captured for the template field %1. The definition of a multiline field can only be done if at least a single value has been captured on a document. ';
        MultilineRecognitionMgtLoc: Codeunit "KDC Multiline Recognition Mgt";
    begin
        if Rec.IsTemporary then
            exit;

        if CurrFieldNo <> Rec.FieldNo("HISMultiline Field") then
            exit;

        if not Rec."HISMultiline Field" then
            exit;

        DocValueLoc.SetCurrentKey("Template No.", "Is Value", Type, Code);
        DocValueLoc.SetRange("Template No.", Rec."Template No.");
        DocValueLoc.SetRange("Is Value", true);
        DocValueLoc.SetRange(Type, Rec.Type);
        DocValueLoc.SetRange(Code, Rec.Code);
        if not DocValueLoc.FindLast then
            Error(C_NoDocValueExistsErrLoc, Rec."Field Name");

        MultilineRecognitionMgtLoc.ShowMultiLineWizard(Rec, DocValueLoc, true);

        Rec.Find('=');
    end;

    internal procedure UpdateMultilineDataAfterCapture(var TemplateFieldVar: Record "CDC Template Field"; DocumentNoPar: Code[20]; LineNoPar: Integer; ManualPar: Boolean; UpdatedByUserPar: Boolean)
    var
        DocumentValueLoc: Record "CDC Document Value";
        TemplateFieldLoc: Record "CDC Template Field";
        MultilineRecognitionMgtLoc: Codeunit "KDC Multiline Recognition Mgt";
    begin
        if (ManualPar or (not UpdatedByUserPar)) then
            exit;
        if not MultilineRecognitionIsActive then
            exit;
        if not DocumentValueLoc.Get(DocumentNoPar, true, TemplateFieldVar.Code, LineNoPar) then
            exit;
        if DocumentValueLoc.Type <> DocumentValueLoc.Type::Line then
            exit;
        if (not DocumentValueLoc."Is Value") and (not TemplateFieldVar."HISMultiline has separate Caption") then
            exit;

        DocumentValueLoc.Find('=');
        if DocumentValueLoc."Value (Text)" = '' then
            exit;

        //May this field be a multiline field?
        if DocumentValueLoc."Is Value" then begin
            if MultilineRecognitionMgtLoc.ComfortModeIsActive then begin
                MultilineRecognitionMgtLoc.ComfortMultilineRecognition(DocumentValueLoc, TemplateFieldVar);
            end;
        end;

        //Is the field a multiline field? Then update it's reference field & offset
        if (TemplateFieldVar."HISMultiline Field") and (TemplateFieldVar."HISMultiline Reference Field" <> '') then begin
            MultilineRecognitionMgtLoc.CheckIfReferenceFieldIsValidAndUpdateIt(TemplateFieldVar, DocumentValueLoc."Document No.");
            MultilineRecognitionMgtLoc.UpdateOffsetByReferenceField(TemplateFieldVar, DocumentValueLoc."Document No.");
        end;

        // Is it used as a reference by one? Then update their offsets
        if DocumentValueLoc."Is Value" then begin
            TemplateFieldLoc.SetRange("Template No.", TemplateFieldVar."Template No.");
            TemplateFieldLoc.SetRange(Type, TemplateFieldVar.Type::Line);
            TemplateFieldLoc.SetRange("HISMultiline Field", true);
            TemplateFieldLoc.SetRange("HISMultiline Reference Field", DocumentValueLoc.Code);
            if TemplateFieldLoc.FINDSET(TRUE) then begin
                repeat
                    MultilineRecognitionMgtLoc.UpdateOffsetByReferenceField(TemplateFieldLoc, DocumentValueLoc."Document No.");
                until TemplateFieldLoc.Next = 0;
            end;
        end;
    end;
    // ToDo : Import Wizard For DCSetup
    // internal procedure ImportWizardExamplesForDCSetup(var DCSetupVar: Record "CDC Document Capture Setup")
    // begin
    //     DCSetupVar.Get;

    //     ImportFileToBlob(DCSetupVar, 1);
    //     ImportFileToBlob(DCSetupVar, 2);
    //     ImportFileToBlob(DCSetupVar, 3);
    //     ImportFileToBlob(DCSetupVar, 4);

    //     DCSetupVar.Modify(true);
    // end;

    // local procedure ImportFileToBlob(var DCSetupVar: Record "CDC Document Capture Setup"; StepPar: Integer)
    // var
    //     TempBlobLoc: Record TempBlob;
    //     FileNameLoc: Text;
    //     InStreamLoc: InStream;
    //     OutStreamLoc: OutStream;
    //     C_SelectFileLblLoc: Label 'Select the example file for step %1.';
    //     C_ImportCanceledErrLoc: Label 'The import has been canceled.';
    //     C_PDFFilesLblLoc: Label 'PDF Files (*.pdf)|*.pdf';
    //     C_FileNameLblLoc: Label 'Example %1.pdf';
    // begin
    //     FileNameLoc := StrSubstNo(C_FileNameLblLoc, StepPar);
    //     UploadIntoStream(StrSubstNo(C_SelectFileLblLoc, StepPar), '', C_PDFFilesLblLoc, FileNameLoc, InStreamLoc);
    //     if FileNameLoc = '' then
    //         Error(C_ImportCanceledErrLoc);

    //     TempBlobLoc.Blob.CreateOutStream(OutStreamLoc);
    //     CopyStream(OutStreamLoc, InStreamLoc);

    //     case StepPar of
    //         1:
    //             DCSetupVar."HISMulti-Line Wizard Example 1" := TempBlobLoc.Blob;
    //         2:
    //             DCSetupVar."HISMulti-Line Wizard Example 2" := TempBlobLoc.Blob;
    //         3:
    //             DCSetupVar."HISMulti-Line Wizard Example 3" := TempBlobLoc.Blob;
    //         4:
    //             DCSetupVar."HISMulti-Line Wizard Example 4" := TempBlobLoc.Blob;
    //     end;
    // end;

    // internal procedure ShowWizardExamples(StepPar: Integer)
    // var
    //     DCSetupLoc: Record "CDC Document Capture Setup";
    //     TempBlobLoc: Record TempBlob;
    //     TempFileNameLoc: Text[1024];
    //     InStreamLoc: InStream;
    //     C_ExamplesNoImportedErrLoc: Label 'The example files have not been imported to the %1.';
    //     C_MulitlineExampleLblLoc: Label 'Example Document for multiline Recognition';
    //     C_PDFFilesLblLoc: Label 'PDF Files (*.pdf)|*.pdf';
    //     C_FileNameLblLoc: Label 'Example %1.pdf';
    // begin
    //     DCSetupLoc.Get;

    //     case StepPar of
    //         1:
    //             begin
    //                 DCSetupLoc.CalcFields("HISMulti-Line Wizard Example 1");
    //                 TempBlobLoc.Blob := DCSetupLoc."HISMulti-Line Wizard Example 1";
    //             end;
    //         2:
    //             begin
    //                 DCSetupLoc.CalcFields("HISMulti-Line Wizard Example 2");
    //                 TempBlobLoc.Blob := DCSetupLoc."HISMulti-Line Wizard Example 2";
    //             end;
    //         3:
    //             begin
    //                 DCSetupLoc.CalcFields("HISMulti-Line Wizard Example 3");
    //                 TempBlobLoc.Blob := DCSetupLoc."HISMulti-Line Wizard Example 3";
    //             end;
    //         4:
    //             begin
    //                 DCSetupLoc.CalcFields("HISMulti-Line Wizard Example 4");
    //                 TempBlobLoc.Blob := DCSetupLoc."HISMulti-Line Wizard Example 4";
    //             end;
    //         else
    //             exit;
    //     end;

    //     if not TempBlobLoc.Blob.HasValue then
    //         Error(C_ExamplesNoImportedErrLoc, DCSetupLoc.TableCaption);

    //     TempBlobLoc.Blob.CreateInStream(InStreamLoc);
    //     TempFileNameLoc := StrSubstNo(C_FileNameLblLoc, StepPar);
    //     DownloadFromStream(InStreamLoc, C_MulitlineExampleLblLoc, '', C_PDFFilesLblLoc, TempFileNameLoc);
    // end;
}

