#pragma implicitwith disable
codeunit 50017 "HISGuarantee - Register"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-01  TEN   1622        Guarantee Statements: Object created

    Permissions = TableData "CDC Purch. Doc. Match" = rimd;
    TableNo = "CDC Document";

    trigger OnRun()
    var
        DocCat: Record "CDC Document Category";
        Template: Record "CDC Template";
        GuaranteeStatement: Record "HISGuarantee Statement";
    begin
        Rec.ValidateDocument;
        Commit;

        Rec.CheckOkToRegister;

        DocCat.Get(Rec."Document Category Code");
        Template.Get(Rec."Template No.");

        // PERFORM STEP 1
        PerformStep1(Rec, Template, GuaranteeStatement);

        // SHOW REGISTERED DOCUMENT
        if GuiAllowed and Rec."Show after Register" and not Rec."Batch Register" then
            ShowAfterRegister(Rec);
    end;

    var
        CaptureMgt: Codeunit "CDC Capture Management";
        PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
        Text006: Label 'The following error occurred when performing %1 on %2 %3:\\%4';
        Text009: Label '\\Any subsequent steps will have to be performed manually.';
        DCApprovalsBridge: Codeunit "CDC Approvals Bridge";
        C_GuaranteeLbl: Label 'Guarantee Statement %1';
        PostingDisabledDueToItemTracking: Boolean;

    internal procedure UpdateGuaranteeStatement(var Document: Record "CDC Document"; var GuaranteeStatment: Record "HISGuarantee Statement")
    var
        DocumentCategoryLoc: Record "CDC Document Category";
        Template: Record "CDC Template";
        GuaranteeMgt: Codeunit "HISGuarantee Mgt.";
    begin
        Template.Get(Document."Template No.");
        DocumentCategoryLoc.Get(Document."Document Category Code");
        GuaranteeStatment.Get(GuaranteeMgt.GetGuaranteeNo(Document));
        TransferGuaranteeStatment(GuaranteeStatment, Document);
        GuaranteeStatment.Modify(true);
    end;

    internal procedure StoreDocReference(var Document: Record "CDC Document"; GuaranteeStatement: Record "HISGuarantee Statement")
    begin
        // *********************************************************************************************************************************
        // SAVE A REFERENCE TO THE DOCUMENT CREATE FOR LATER TRACKING ETC.
        // *********************************************************************************************************************************
        Document."Created Doc. Table No." := DATABASE::"HISGuarantee Statement";
        Document."Created Doc. No." := GuaranteeStatement."No.";
        Document.Description := StrSubstNo(C_GuaranteeLbl, GuaranteeStatement."No.");
        Document.Modify(false);
    end;

    internal procedure PerformStep1(var Document: Record "CDC Document"; Template: Record "CDC Template"; var GuaranteeStatement: Record "HISGuarantee Statement")
    var
        FieldRule: Record "CDC Template Field Rule";
        ShowError: Boolean;
    begin
        UpdateGuaranteeStatement(Document, GuaranteeStatement);
        StoreDocReference(Document, GuaranteeStatement);

        Document.Validate(Status, Document.Status::Registered);
        Document.Modify(false);

        FieldRule.SetRange("Template No.", Document."Template No.");
        FieldRule.SetRange("Created from Master Template", true);
        if not FieldRule.IsEmpty then
            FieldRule.ModifyAll("Created from Master Template", false, false);

        Commit;

        // PERFORM AFTER STEP 1
        if Template."Codeunit ID: After Step 1" > 0 then begin
            ClearLastError;
            if not CODEUNIT.Run(Template."Codeunit ID: After Step 1", Document) then
                ShowError := true;
            Commit;

            if ShowError and GuiAllowed then
                ShowLastError(GuaranteeStatement, Template.FieldCaption("Codeunit ID: After Step 1"));
        end;
    end;

    internal procedure TransferGuaranteeStatment(var GuaranteeStatement: Record "HISGuarantee Statement"; Document: Record "CDC Document")
    var
        RecRef: RecordRef;
    begin
        RecRef.GetTable(GuaranteeStatement);
        CaptureMgt.TransferTableFields(RecRef, Document, 0, true);
        RecRef.SetTable(GuaranteeStatement);
    end;

    internal procedure ShowAfterRegister(var Document: Record "CDC Document")
    var
        WebClientMgt: Codeunit "CDC Web Client Management";
        GuaranteeStatementLoc: Record "HISGuarantee Statement";
    begin
        GuaranteeStatementLoc.Get(Document."Created Doc. No.");
        if WebClientMgt.IsWebClient then
            PAGE.Run(PAGE::"HISGuarantee Statement Card", GuaranteeStatementLoc)
        else
            PAGE.RunModal(PAGE::"HISGuarantee Statement Card", GuaranteeStatementLoc);
    end;

    local procedure ShowLastError(GuaranteeStatement: Record "HISGuarantee Statement"; MessageToShow: Text[250])
    begin
        if GetLastErrorText = '' then
            exit;

        Message(StrSubstNo(Text006, MessageToShow, LowerCase(Format(GuaranteeStatement."Guarantee Type")), GuaranteeStatement."No.",
          GetLastErrorText) + Text009);
    end;
}

#pragma implicitwith restore

