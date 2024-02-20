report 50013 "Fill FA Post. Type Dimension"
{
    ApplicationArea = All;
    Caption = 'Fill FA Post. Type Dimension';
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     272          Created
    DefaultLayout = RDLC;
    Permissions = tabledata "G/L Entry" = rm;
    RDLCLayout = './src/layout/FillFAPostTypeDimension.rdlc';

    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            DataItemTableView = sorting("G/L Account No.", "Posting Date");
            RequestFilterFields = "G/L Account No.", "Posting Date", "FA Entry No.";
            column(COMPANYNAME; CompanyName)
            {
            }
            column(Descr_GLE; Description)
            {
                IncludeCaption = true;
            }
            column(EntryNo_GLE; "Entry No.")
            {
                IncludeCaption = true;
            }
            column(EntryNoFALedg; FALedgerEntry."Entry No.")
            {
            }
            column(FillingTypeText; FillingTypeText)
            {
            }
            column(GLAccNo_GLE; "G/L Account No.")
            {
                IncludeCaption = true;
            }
            column(GLEntryFilters; "G/L Entry".GetFilters)
            {
            }
            column(NewCode; NewCode)
            {
            }
            column(OldCode; OldCode)
            {
            }
            column(PostingDate_GLE; "Posting Date")
            {
                IncludeCaption = true;
            }

            trigger OnAfterGetRecord()
            var
                TempDimSetEntry: Record "Dimension Set Entry" temporary;
                GLEntry2Loc: Record "G/L Entry";
            begin
                if FillingType = FillingType::"per Account" then begin
                    NewCode := FADimValue;
                    OldCode := "HISFA Posting Type Dim. Value";
                    // change G/L Entry + Dim.
                    GLEntry2Loc.Get("Entry No.");
                    GLEntry2Loc."HISFA Posting Type Dim. Value" := NewCode;
                    GLEntry2Loc.Modify();
                    DimMgt.GetDimensionSet(TempDimSetEntry, GLEntry2Loc."Dimension Set ID");
                    TempDimSetEntry.Reset();
                    TempDimSetEntry.Init();
                    TempDimSetEntry."Dimension Set ID" := GLEntry2Loc."Dimension Set ID";
                    TempDimSetEntry.Validate("Dimension Code", FADimCode);
                    TempDimSetEntry.Validate("Dimension Value Code", NewCode);
                    if not TempDimSetEntry.Insert() then
                        TempDimSetEntry.Modify();
                    GLEntry2Loc."Dimension Set ID" := DimMgt.GetDimensionSetID(TempDimSetEntry);
                    GLEntry2Loc.Modify();
                end else
                    // get FA Ledger Entry
                    if FALedgerEntry.Get("FA Entry No.") then begin
                        FAPostingDim.SetCurrentKey("FA Posting Type", "FA Reclassification Entry", "FA Disposal");
                        FAPostingDim.Reset();
                        if FALedgerEntry."FA Posting Type" = FALedgerEntry."FA Posting Type"::"Acquisition Cost" then
                            FAPostingDim.SetRange("FA Posting Type");

                        if FALedgerEntry."FA Posting Type" = FALedgerEntry."FA Posting Type"::Depreciation then
                            FAPostingDim.SetRange("FA Posting Type", FAPostingDim."FA Posting Type"::Depreciation);

                        if FALedgerEntry."FA Posting Type" = FALedgerEntry."FA Posting Type"::"Write-Down" then
                            FAPostingDim.SetRange("FA Posting Type", FAPostingDim."FA Posting Type"::"Write-Down");

                        if FALedgerEntry."FA Posting Type" = FALedgerEntry."FA Posting Type"::Appreciation then
                            FAPostingDim.SetRange("FA Posting Type", FAPostingDim."FA Posting Type"::Appreciation);
                        if FALedgerEntry."FA Posting Type" = FALedgerEntry."FA Posting Type"::"Custom 1" then
                            FAPostingDim.SetRange("FA Posting Type", FAPostingDim."FA Posting Type"::"Custom 1");
                        if FALedgerEntry."FA Posting Type" = FALedgerEntry."FA Posting Type"::"Custom 2" then
                            FAPostingDim.SetRange("FA Posting Type", FAPostingDim."FA Posting Type"::"Custom 2");
                        if FALedgerEntry."FA Posting Type" = FALedgerEntry."FA Posting Type"::"Book Value on Disposal" then
                            FAPostingDim.SetRange("FA Posting Type", FAPostingDim."FA Posting Type"::Disposal);

                        FAPostingDim.SetRange("FA Reclassification Entry", FALedgerEntry."Reclassification Entry");
                        if FALedgerEntry."FA Posting Category" = FALedgerEntry."FA Posting Category"::Disposal then
                            FAPostingDim.SetRange("FA Disposal", true);
                        if not FAPostingDim.FindFirst() then
                            Error(FAPostingDimSetupo2Err, FALedgerEntry."FA Posting Type");
                        NewCode := FAPostingDim."Dimension Value Code";

                        OldCode := "HISFA Posting Type Dim. Value";

                        // change G/L Entry + Dim.
                        GLEntry2Loc.Get("Entry No.");
                        GLEntry2Loc."HISFA Posting Type Dim. Value" := NewCode;
                        GLEntry2Loc.Modify();
                        DimMgt.GetDimensionSet(TempDimSetEntry, GLEntry2Loc."Dimension Set ID");
                        TempDimSetEntry.Reset();
                        TempDimSetEntry.Init();
                        TempDimSetEntry."Dimension Set ID" := GLEntry2Loc."Dimension Set ID";
                        TempDimSetEntry.Validate("Dimension Code", FAPostingDim."Dimension Code");
                        TempDimSetEntry.Validate("Dimension Value Code", NewCode);
                        if not TempDimSetEntry.Insert() then
                            TempDimSetEntry.Modify();
                        GLEntry2Loc."Dimension Set ID" := DimMgt.GetDimensionSetID(TempDimSetEntry);
                        DimMgt.UpdateGlobalDimFromDimSetID(GLEntry2Loc."Dimension Set ID", GLEntry2Loc."Global Dimension 1 Code", GLEntry2Loc."Global Dimension 2 Code");
                        GLEntry2Loc.Modify();
                        DimMgt.GetDimensionSet(TempDimSetEntry, FALedgerEntry."Dimension Set ID");
                        TempDimSetEntry.Reset();
                        TempDimSetEntry.Init();
                        TempDimSetEntry."Dimension Set ID" := FALedgerEntry."Dimension Set ID";
                        TempDimSetEntry.Validate("Dimension Code", FAPostingDim."Dimension Code");
                        TempDimSetEntry.Validate("Dimension Value Code", FAPostingDim."Dimension Code");
                        if not TempDimSetEntry.Insert() then
                            TempDimSetEntry.Modify();
                        FALedgerEntry."Dimension Set ID" := DimMgt.GetDimensionSetID(TempDimSetEntry);
                        DimMgt.UpdateGlobalDimFromDimSetID(FALedgerEntry."Dimension Set ID", FALedgerEntry."Global Dimension 1 Code", FALedgerEntry."Global Dimension 2 Code");
                        FALedgerEntry.Modify(false);
                    end;
            end;

            trigger OnPreDataItem()
            begin
                if FillingType = FillingType::"per Account" then begin
                    if GetFilter("G/L Account No.") = '' then
                        Error(MissingGLAccFilterErr);
                    if FADimValue = '' then
                        Error(MissingDefDimValueErr);
                    FillingTypeText := FillDimFromGLAccTxt;
                end else begin
                    if not FAPostingDim.FindFirst() then
                        Error(FAPostingSetupErr);
                    FillingTypeText := FillDimFromAssetTxt;
                end;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                field(FillingType; FillingType)
                {
                    ApplicationArea = All;
                    Caption = 'Quellart';
                    OptionCaption = 'Per Account,From Fixed Asset';
                }
                field(FADimValue; FADimValue)
                {
                    ApplicationArea = All;
                    Caption = 'Fixed Asset Dimension Value';
                    ShowMandatory = FillingType = FillingType::"per Account";
                }
            }
        }

        trigger OnOpenPage()
        begin
            /*IF FillingType = FillingType::"per Account" THEN BEGIN
              RequestOptionsPage.EnterDimCodePage.ENABLED(TRUE);
              RequestOptionsPage.EnterDimValPage.ENABLED(TRUE);
            END ELSE BEGIN
              RequestOptionsPage.EnterDimCodePage.ENABLED(FALSE);
              RequestOptionsPage.EnterDimValPage.ENABLED(FALSE);
            END;
            */
        end;
    }

    labels
    {
        ReportCaptionLbl = 'Fill FA Post. Type Dimension';
        PageCaptionLbl = 'Page';
        NewFADimCaptionLbl = 'New FA Posting Type Dim Code';
        OldFADimCaptionLbl = 'Old FA Posting Type Dim Code';
        EntryNoFAEntryCaptionLbl = 'Entry No. FA Ledger Entry';
    }

    var
        FALedgerEntry: Record "FA Ledger Entry";
        FAPostingDim: Record "HISFA Posting Type Dimensions";
        DimMgt: Codeunit DimensionManagement;
        FADimCode: Code[20];
        FADimValue: Code[20];
        NewCode: Code[20];
        OldCode: Code[20];
        FAPostingDimSetupo2Err: Label 'FA Posting Type %1 not found Table in FA Posting Type Dimension';
        FAPostingSetupErr: Label 'Table FA Posting Types is empty.';
        FillDimFromAssetTxt: Label 'Fill Dimension from Fixed Asset.';
        FillDimFromGLAccTxt: Label 'Fill Dimension per G/L Account';
        MissingDefDimValueErr: Label 'You have to define a Dimension Value.';
        MissingGLAccFilterErr: Label 'You have to define a G/L Account Filter.';
        FillingType: Option "per Account","from Fixed Asset";
        FillingTypeText: Text[250];
}
