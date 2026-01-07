codeunit 50026 "HISOrder Confirm. - Register"
{
    /*
        // ---------------------------------------------------------------
        // KUMAVISION AG
        // ---------------------------------------------------------------
        // No. Date        Dev  ToDo         Description
        // ---------------------------------------------------------------
        // 000 2022-02-25  PSC   HOER46-5    Object created
        // 001 2022-03-21  PSC   HOER46-5    Functions added: CreateOrderConfirmationLines, CreateSingleOrderConfirmationLine
        //                                   Code added
        // 002 2022-04-08  PSC   HOER46-5    Code changed
        // 003 2022-05-23  PSC   HOER46-5    Code changed
        //                                   Function added: CheckNonEnforceableErrorsExist
        // 004 2023-04-21  psc  HOER46-80    Code changed

        TableNo = "CDC Document";
        trigger OnRun()
        var
            DocCat: Record "CDC Document Category";
            Template: Record "CDC Template";
            SelectedMode: Integer;
            UpdateMode: Option "Yes - Update Order Positions incl. Prices","Yes - Update Order Positions without Prices","Yes - Do not update Order Positions",No;
        begin
            // The following code is based on Codeunit 6085706 "Purch. Doc. - Register", Trigger OnRun
            Rec.ValidateDocument();

            // Enforce Registration?
            DocCat.Get(Rec."Document Category Code");
            Template.Get(Rec."Template No.");

            // Start KVS003.psc
            CheckNonEnforceableErrorsExist(Rec);
            // Stop KVS003.psc

            if Template."HISUpdate Order Lines on Reg." then begin
                // Start KVS003.psc
                if not Template.HISTransferPricestoOrderLines then
                    UpdateMode := UpdateMode::"Yes - Update Order Positions without Prices"
                else
                    // Stop KVS003.psc
                    UpdateMode := UpdateMode::"Yes - Update Order Positions incl. Prices";
            end else
                UpdateMode := UpdateMode::"Yes - Do not update Order Positions";

            if not Rec.OK then begin

                SelectedMode := StrMenu(SelectionMenuEnforceRegisterLbl, 4, StrSubstNo(SelectEnforceRegisterAsk, Rec."No."));

                if SelectedMode in [0, 4] then
                    Error('');

                UpdateMode := SelectedMode - 1;

                Rec.OK := true;
                Rec.Modify(false);
            end;

            Commit();

            Rec.CheckOkToRegister();

            if DocCat."Destination Header Table No." <> 0 then
                DocCat.TestField("Destination Header Table No.", Database::"Purchase Header");

            if DocCat."Destination Line Table No." <> 0 then
                DocCat.TestField("Destination Line Table No.", Database::"Purchase Line");

            PerformStep1(Rec, Template, UpdateMode);

            if GuiAllowed and (Rec."Show after Register") and not Rec."Batch Register" then
                ShowAfterRegister(Rec);
        end;

        var
            OrderConfNo: Code[20];
            OrderConfDate: Date;
            DocNotRegistableNoOrderFounderr: Label 'The Document %1 cannot be registered. No Orders have been found with the given Order Nos.:\%2';
            NoOrderMatchDespiteLineRecognitionErr: Label 'Lines have been recognized for the document %1, but no Order Lines have been matched.';
            POLineMatchToReceiptsErr: Label 'Purchase Order Line (%1 %2) has been matched to two Order Conrimation Lines with either a different %3 or %4.';
            SelectEnforceRegisterAsk: Label 'The Document %1 contains errors. Do you want to enforce the registration anyway?';
            SelectionMenuEnforceRegisterLbl: Label 'Yes - Update Order Positions incl. Prices,Yes - Update Order Positions without Prices,Yes - Do not update Order Positions,No';
            Text005: Label 'No Account has been configured for %1.';

        internal procedure CreateHeaderAmounts(var Document: Record "CDC Document"; var PurchHeader: Record "Purchase Header"; LinesRecognised: Boolean; Description: Text[250])
        var
            Template: Record "CDC Template";
            "Field": Record "CDC Template Field";
            CaptureMgt: Codeunit "CDC Capture Management";
            Amount: Decimal;
        begin
            Field.SetRange("Template No.", Document."Template No.");
            Field.SetRange(Type, Field.Type::Header);
            Field.SetRange("Data Type", Field."Data Type"::Number);
            if LinesRecognised then
                Field.SetRange("Transfer Amount to Document", Field."Transfer Amount to Document"::Always)
            else
                Field.SetFilter("Transfer Amount to Document", '<>%1', Field."Transfer Amount to Document"::" ");

            Template.Get(Document."Template No.");

            if Field.FindSet() then
                repeat
                    Amount := CaptureMgt.GetDecimal(Document, Field.Type, Field.Code, 0);

                    // FIND POTENTIAL AMOUNTS (FROM OTHER TEMPLATE FIELDS) TO BE SUBTRACTED
                    Amount -= CaptureMgt.GetAmountToSubtract(Document, Field);

                    if Amount <> 0 then
                        CreatePurchLine(Document, PurchHeader, Field, Amount, Description, Template."Allow Register without Amounts");
                until Field.Next() = 0;
        end;

        internal procedure CreateMatchVarianceLine(var PurchHeader: Record "Purchase Header"; Document: Record "CDC Document"; Amount: Decimal; Description: Text[250])
        var
            Template: Record "CDC Template";
            PurchLine: Record "Purchase Line";
            NextLineNo: Integer;
        begin
            Template.Get(Document."Template No.");
            NextLineNo := GetNextLineNo(PurchHeader);

            PurchLine.Init();
            PurchLine."Document Type" := PurchHeader."Document Type";
            PurchLine.Validate("Document No.", PurchHeader."No.");
            PurchLine."Line No." := NextLineNo;
            PurchLine.Insert(true);

            PurchLine.Validate(Type, PurchLine.Type::"G/L Account");
            PurchLine.Validate("No.", Template."Variance Posting Account");
            PurchLine.Validate(Description, CopyStr(Description, 1, MaxStrLen(PurchLine.Description)));
            PurchLine.Validate(Quantity, 1);
            PurchLine.Validate("Direct Unit Cost", Amount);

            TransferPurchLine(PurchLine, Document, 0);
            PurchLine.Modify(true);
            // Start KVS001.psc
            CreateSingleOrderConfirmationLine(PurchLine);
            // Stop KVS001.psc
        end;

        internal procedure CreatePurchLine(var Document: Record "CDC Document"; var PurchHeader: Record "Purchase Header"; "Field": Record "CDC Template Field"; Amount: Decimal; Description: Text[250]; CreateIfNoAccountNo: Boolean)
        var
            DataTransl: Record "CDC Data Translation";
            DataTransl2: Record "CDC Data Translation";
            TemplField2: Record "CDC Template Field";
            EmptyPurchLine: Record "Purchase Line";
            PurchLine: Record "Purchase Line";
            CaptureMgt: Codeunit "CDC Capture Management";
            PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
            IsHeadingLine: Boolean;
            AccountNo: Code[20];
            FirstLineNo: Integer;
            NextLineNo: Integer;
            LineAction: Option ReplaceLines,KeepLines;
        begin
            if Field."G/L Account Field Code" <> '' then
                if TemplField2.Get(Field."Template No.", Field.Type, Field."G/L Account Field Code") then
    #pragma warning disable AA0139        
                    AccountNo := CaptureMgt.GetValueAsText(Document."No.", 0, TemplField2);
    #pragma warning restore AA0139            

            DataTransl.Init();
            if DataTransl2.Get(Document."Template No.", Field.Type, Field.Code) then begin
                if (DataTransl2."Translate to No." <> AccountNo) and (AccountNo <> '') then begin
                    DataTransl."Translate to Type" := DataTransl2."Translate to Type"::"G/L Account";
                    DataTransl."Translate to No." := AccountNo;
                end else
                    DataTransl := DataTransl2;
            end else
                if AccountNo <> '' then begin
                    DataTransl."Translate to Type" := DataTransl."Translate to Type"::"G/L Account";
                    DataTransl."Translate to No." := AccountNo;
                end else
                    if not CreateIfNoAccountNo then
                        Error(Text005, Field."Field Name")
                    else
                        if Description = '' then
                            exit;

            NextLineNo := GetNextLineNo(PurchHeader);

            // *********************************************************************************************************************************
            // CREATE THE PURCHASE LINE
            // *********************************************************************************************************************************
            if DataTransl."Translate to Type" = DataTransl."Translate to Type"::"Amount Distribution Code" then begin
                DataTransl.TestField("Translate to No.");
                PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                PurchLine.SetRange("Document No.", PurchHeader."No.");
                if PurchLine.FindLast() then
                    FirstLineNo := PurchLine."Line No.";
                Clear(EmptyPurchLine);
    #pragma warning disable AA0139
                PurchDocMgt.ApplyAmountDistribution2(PurchHeader, EmptyPurchLine, DataTransl."Translate to No.", LineAction::KeepLines, Amount);
    #pragma warning restore AA0139                  

                IsHeadingLine := true;
                PurchLine.SetFilter("Line No.", '>%1', FirstLineNo);
                if PurchLine.FindSet(true) then
                    repeat
                        if not IsHeadingLine then
                            case true of
                                DataTransl."Translate to (Text)" <> '':
                                    PurchLine.Validate(Description, CopyStr(DataTransl."Translate to (Text)", 1, MaxStrLen(PurchLine.Description)));
                                Description <> '':
                                    PurchLine.Validate(Description, CopyStr(Description, 1, MaxStrLen(PurchLine.Description)));
                            end;

                        TransferPurchLine(PurchLine, Document, 0);
                        PurchLine.Modify(true);
                        CreateSingleOrderConfirmationLine(PurchLine);

                        TransferLineDim(Document, 0, PurchLine, DataTransl);

                        IsHeadingLine := false;
                    until PurchLine.Next() = 0;
            end else begin
                PurchLine.Init();
                PurchLine."Document Type" := PurchHeader."Document Type";
                PurchLine.Validate("Document No.", PurchHeader."No.");
                PurchLine."Line No." := NextLineNo;
                PurchLine.Insert(true);

                if DataTransl."Translate to No." <> '' then begin
                    PurchLine.Validate(Type, DataTransl."Translate to Type");
                    PurchLine.Validate("No.", DataTransl."Translate to No.");

                    if DataTransl."Transl. to VAT Prod. Post.Grp." <> '' then
                        PurchLine.Validate("VAT Prod. Posting Group", DataTransl."Transl. to VAT Prod. Post.Grp.");

                    if DataTransl."Translate to Variant Code" <> '' then
                        PurchLine.Validate("Variant Code", DataTransl."Translate to Variant Code");

                    if DataTransl."Translate to UOM Code" <> '' then
                        PurchLine.Validate("Unit of Measure Code", DataTransl."Translate to UOM Code");
                end;

                case true of
                    DataTransl."Translate to (Text)" <> '':
                        PurchLine.Validate(Description, CopyStr(DataTransl."Translate to (Text)", 1, MaxStrLen(PurchLine.Description)));
                    Description <> '':
                        PurchLine.Validate(Description, CopyStr(Description, 1, MaxStrLen(PurchLine.Description)));
                end;

                if DataTransl."Translate to No." <> '' then begin
                    PurchLine.Validate(Quantity, 1);
                    PurchLine.Validate("Direct Unit Cost", Amount);
                end;

                TransferPurchLine(PurchLine, Document, 0);
                PurchLine.Modify(true);
                CreateSingleOrderConfirmationLine(PurchLine);
                TransferLineDim(Document, 0, PurchLine, DataTransl);
            end;
        end;

        internal procedure GetNextLineNo(PurchHeader: Record "Purchase Header"): Integer
        var
            PurchLine: Record "Purchase Line";
        begin
            PurchLine.SetRange("Document Type", PurchHeader."Document Type");
            PurchLine.SetRange("Document No.", PurchHeader."No.");
            if PurchLine.FindLast() then
                exit(PurchLine."Line No." + 10000)
            else
                exit(10000);
        end;

        internal procedure HandleVariance(var Template: Record "CDC Template"; var PurchHeader: Record "Purchase Header") SkipNextStep: Boolean
        var
            PurchLine: Record "Purchase Line";
            TempPurchLine: Record "Purchase Line" temporary;
        begin
            if (PurchHeader."Document Type" = PurchHeader."Document Type"::Order) and (Template."Auto Receive Order Variance") then begin
                PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                PurchLine.SetRange("Document No.", PurchHeader."No.");
                PurchLine.SetRange("No.", Template."Variance Posting Account");
                PurchLine.SetFilter("Outstanding Quantity", '<>%1', 0);
                if PurchLine.FindSet(true) then begin
                    repeat
                        PurchLine.Validate("Qty. to Receive", PurchLine."Outstanding Quantity");
                        PurchLine.Modify(true);
                    until PurchLine.Next() = 0;

                    PurchLine.SetFilter("No.", '<>%1', Template."Variance Posting Account");
                    if PurchLine.FindSet(true) then
                        repeat
                            if PurchLine."Qty. to Receive" <> 0 then begin
                                TempPurchLine := PurchLine;
                                TempPurchLine.Insert();
                                PurchLine.Validate("Qty. to Receive", 0);
                                PurchLine.Modify(true);
                            end;
                        until PurchLine.Next() = 0;

                    Commit();
                    PurchHeader.Receive := true;
                    PurchHeader.Ship := false;
                    PurchHeader.Invoice := false;
                    SkipNextStep := not Codeunit.Run(Codeunit::"Purch.-Post", PurchHeader);

                    if TempPurchLine.FindSet() then
                        repeat
                            PurchLine.Get(TempPurchLine."Document Type", TempPurchLine."Document No.", TempPurchLine."Line No.");
                            PurchLine.Validate("Qty. to Receive", TempPurchLine."Qty. to Receive");
                            PurchLine.Modify(true);
                        until TempPurchLine.Next() = 0;
                end;
            end else
                if (PurchHeader."Document Type" = PurchHeader."Document Type"::"Return Order") and
                  (Template."Auto Ship Return Order Var.")
                then begin
                    PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                    PurchLine.SetRange("Document No.", PurchHeader."No.");
                    PurchLine.SetRange("No.", Template."Variance Posting Account");
                    PurchLine.SetFilter("Outstanding Quantity", '<>%1', 0);
                    if PurchLine.FindSet(true) then begin
                        repeat
                            PurchLine.Validate("Return Qty. to Ship", PurchLine."Outstanding Quantity");
                            PurchLine.Modify(true);
                        until PurchLine.Next() = 0;

                        PurchLine.SetFilter("No.", '<>%1', Template."Variance Posting Account");
                        if PurchLine.FindSet(true) then
                            repeat
                                if PurchLine."Return Qty. to Ship" <> 0 then begin
                                    TempPurchLine := PurchLine;
                                    TempPurchLine.Insert();
                                    PurchLine.Validate("Return Qty. to Ship", 0);
                                    PurchLine.Modify(true);
                                end;
                            until PurchLine.Next() = 0;

                        Commit();
                        PurchHeader.Receive := false;
                        PurchHeader.Ship := true;
                        PurchHeader.Invoice := false;
                        SkipNextStep := not Codeunit.Run(Codeunit::"Purch.-Post", PurchHeader);

                        if TempPurchLine.FindSet() then
                            repeat
                                PurchLine.Get(TempPurchLine."Document Type", TempPurchLine."Document No.", TempPurchLine."Line No.");
                                PurchLine.Validate("Return Qty. to Ship", TempPurchLine."Return Qty. to Ship");
                                PurchLine.Modify(true);
                            until TempPurchLine.Next() = 0;
                    end;
                end;
        end;

        internal procedure TransferDates(var PurchHeader: Record "Purchase Header"; Template: Record "CDC Template"; Document: Record "CDC Document"; IsInvoice: Boolean)
        var
            PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
            DueDate: Date;
        begin
            PurchHeader.Validate("Posting Date", PurchDocMgt.GetPurchPostingDate(Document, Template));
            PurchHeader.Validate("Document Date", PurchDocMgt.GetDocumentDate(Document));

            if IsInvoice then begin
                DueDate := PurchDocMgt.GetDueDate(Document);

                if DueDate <> 0D then
                    PurchHeader.Validate("Due Date", DueDate);
            end else
                PurchHeader.Validate("Due Date", WorkDate());
        end;

        internal procedure TransferLineDim(var Document: Record "CDC Document"; LineNo: Integer; var PurchLine: Record "Purchase Line"; var LineTrans: Record "CDC Data Translation")
        var
            DataTranslDim: Record "CDC Data Translation Dimension";
            "Field": Record "CDC Template Field";
            GLSetup: Record "General Ledger Setup";
            CaptureMgt: Codeunit "CDC Capture Management";
            DimValueCode: Code[20];
            OldDimID: Integer;
        begin
            GLSetup.Get();

            DataTranslDim.SetRange("Template No.", LineTrans."Template No.");
            DataTranslDim.SetRange("Field Type", LineTrans.Type);
            DataTranslDim.SetRange("Field Code", LineTrans."Field Code");
            DataTranslDim.SetRange("Translate From", LineTrans."Translate From");
            if DataTranslDim.FindSet() then begin
                OldDimID := PurchLine."Dimension Set ID";
                repeat
                    case true of
                        DataTranslDim."Dimension Code" = GLSetup."Global Dimension 1 Code":
                            PurchLine.Validate("Shortcut Dimension 1 Code", DataTranslDim."Dimension Value Code");
                        DataTranslDim."Dimension Code" = GLSetup."Global Dimension 2 Code":
                            PurchLine.Validate("Shortcut Dimension 2 Code", DataTranslDim."Dimension Value Code");
                        else
                            PurchLine."Dimension Set ID" := UpdateDimension(PurchLine."Dimension Set ID", DataTranslDim."Dimension Code", DataTranslDim."Dimension Value Code");
                    end;
                until DataTranslDim.Next() = 0;
                if OldDimID <> PurchLine."Dimension Set ID" then
                    PurchLine.Modify(true);
            end;

            if LineNo = 0 then
                exit;

            Field.SetRange("Template No.", Document."Template No.");
            Field.SetRange(Type, Field.Type::Line);
            Field.SetRange("Data Type", Field."Data Type"::Lookup);
            Field.SetRange("Source Table No.", Database::"Dimension Value");
            if Field.FindSet() then begin
                OldDimID := PurchLine."Dimension Set ID";
                repeat
    #pragma warning disable AA0139
                    DimValueCode := CaptureMgt.GetValueAsText(Document."No.", LineNo, Field);
    #pragma warning restore AA0139            
                    if (DimValueCode <> '') or Field."Transfer Blank Values" then
                        case true of
                            Field.Code = GLSetup."Global Dimension 1 Code":
                                PurchLine.Validate("Shortcut Dimension 1 Code", DimValueCode);
                            Field.Code = GLSetup."Global Dimension 2 Code":
                                PurchLine.Validate("Shortcut Dimension 2 Code", DimValueCode);
                            else
                                PurchLine."Dimension Set ID" := UpdateDimension(PurchLine."Dimension Set ID", Field.Code, DimValueCode);
                        end;
                until Field.Next() = 0;

                if OldDimID <> PurchLine."Dimension Set ID" then
                    PurchLine.Modify(true);
            end;
        end;

        internal procedure TransferPurchHeader(var PurchHeader: Record "Purchase Header"; Document: Record "CDC Document")
        var
            CaptureMgt: Codeunit "CDC Capture Management";
            RecRef: RecordRef;
        begin
            RecRef.GetTable(PurchHeader);
            CaptureMgt.TransferTableFields(RecRef, Document, 0, true);
            RecRef.SetTable(PurchHeader);
        end;

        internal procedure TransferPurchLine(var PurchLine: Record "Purchase Line"; Document: Record "CDC Document"; DocumentLineNo: Integer)
        var
            CaptureMgt: Codeunit "CDC Capture Management";
            RecRef: RecordRef;
        begin
            RecRef.GetTable(PurchLine);
            CaptureMgt.TransferTableFields(RecRef, Document, DocumentLineNo, false);
            RecRef.SetTable(PurchLine);
        end;

        internal procedure UpdateDimension(DimSetID: Integer; DimCode: Code[20]; DimValueCode: Code[20]): Integer
        var
            TempDimSetEntry: Record "Dimension Set Entry" temporary;
            DimMgt: Codeunit DimensionManagement;
        begin
            DimMgt.GetDimensionSet(TempDimSetEntry, DimSetID);

            if TempDimSetEntry.Get(DimSetID, DimCode) then begin
                if TempDimSetEntry."Dimension Value Code" <> DimValueCode then
                    if DimValueCode <> '' then begin
                        TempDimSetEntry.Validate("Dimension Value Code", DimValueCode);
                        TempDimSetEntry.Modify(true);
                    end else
                        TempDimSetEntry.Delete();
            end else begin
                TempDimSetEntry.Init();
                TempDimSetEntry."Dimension Set ID" := DimSetID;
                TempDimSetEntry.Validate("Dimension Code", DimCode);
                TempDimSetEntry.Validate("Dimension Value Code", DimValueCode);
                TempDimSetEntry.Insert(true);
            end;

            exit(DimMgt.GetDimensionSetID(TempDimSetEntry));
        end;


        local procedure CheckNonEnforceableErrorsExist(var Document: Record "CDC Document")
        var
            DocumentValueLoc: Record "CDC Document Value";
            PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
        begin
            // Start KVS003.psc
            // Check if lines exist but no order match
            DocumentValueLoc.SetRange("Document No.", Document."No.");
            DocumentValueLoc.SetRange(Type, DocumentValueLoc.Type::Line);
            DocumentValueLoc.SetRange("Is Value", true);
            DocumentValueLoc.SetFilter("Line No.", '>%1', 0);
            if not DocumentValueLoc.IsEmpty then begin
                PurchDocMatchLoc.SetRange("Document No.", Document."No.");
                if PurchDocMatchLoc.IsEmpty then
                    Error(NoOrderMatchDespiteLineRecognitionErr, Document."No.");
            end;
            // Stop KVS003.psc
        end;

        local procedure CreateOrderConfirmationLines(DocumentPar: Record "CDC Document"; PurchaseHeaderPar: Record "Purchase Header")
        var
            PurchDocMatchLoc: Record "CDC Purch. Doc. Match";
            PurchaseLineLoc: Record "Purchase Line";
        begin
            // Start KVS001.psc
            PurchDocMatchLoc.SetRange("Document No.", DocumentPar."No.");
            PurchDocMatchLoc.SetRange("Purch. Doc. No.", PurchaseHeaderPar."No.");
            if PurchDocMatchLoc.FindSet(false) then
                repeat
                    PurchaseLineLoc.Get(PurchaseLineLoc."Document Type"::Order, PurchDocMatchLoc."Purch. Doc. No.", PurchDocMatchLoc."Purch. Line No.");
                    CreateSingleOrderConfirmationLine(PurchaseLineLoc);
                until PurchDocMatchLoc.Next() = 0
            else begin // Create for all purchase lines
                PurchaseLineLoc.SetRange("Document Type", PurchaseHeaderPar."Document Type");
                PurchaseLineLoc.SetRange("Document No.", PurchaseHeaderPar."No.");
                PurchaseLineLoc.SetFilter(Type, '<>%1', PurchaseLineLoc.Type::" ");
                PurchaseLineLoc.SetFilter("No.", '<>%1', '');
                if not PurchaseLineLoc.FindSet(false) then
                    exit;

                repeat
                    CreateSingleOrderConfirmationLine(PurchaseLineLoc);
                until PurchaseLineLoc.Next() = 0;
            end;

            // Stop KVS001.psc
        end;

        local procedure CreateSingleOrderConfirmationLine(PurchaseLinePar: Record "Purchase Line")
        var
            OrderConfLineLoc: Record KVSKBAPurchOrderConfLine;
            PurchaseLibLoc: Codeunit KVSKBAPurchaseLib;
        begin
            // Start KVS001.psc
            OrderConfLineLoc.SetRange("Document Type", PurchaseLinePar."Document Type");
            OrderConfLineLoc.SetRange("Document No.", PurchaseLinePar."Document No.");
            OrderConfLineLoc.SetRange("Line No.", PurchaseLinePar."Line No.");
            OrderConfLineLoc.SetRange("Confirmation No.", OrderConfNo);
            // Start KVS002.psc
            // IF OrderConfLineLoc.FINDFIRST THEN
            //  EXIT;
            // Stop KVS002.psc

            PurchaseLibLoc.CalcPurchOrderConfLine4PurchLi(PurchaseLinePar, OrderConfNo, OrderConfDate, OrderConfLineLoc);
            if not OrderConfLineLoc.Modify(false) then
                OrderConfLineLoc.Insert(false);
            // Stop KVS001.psc
        end;

        local procedure PerformStep1(var Document: Record "CDC Document"; Template: Record "CDC Template"; UpdateMode: Option "Yes - Update Order Positions incl. Prices","Yes - Update Order Positions without Prices","Yes - Do not update Order Positions",No)
        var
            PurchDocMatch: Record "CDC Purch. Doc. Match";
            FieldRule: Record "CDC Template Field Rule";
            PurchHeader: Record "Purchase Header";
            PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
            OrderConfirmMgt: Codeunit HISSingleInstDocCaptOrderConf;
            OrderNoFound: Boolean;
            OrderNoFilter: Text;
        begin
            // The following code is based on Codeunit 6085706 "Purch. Doc. - Register", Function PerformStep1
            OrderNoFilter := OrderConfirmMgt.GetOrderNoFilter(Document, OrderNoFound, false);
            PurchHeader.SetRange("Document Type", PurchHeader."Document Type"::Order);
            PurchHeader.SetFilter("No.", OrderNoFilter);
            if not PurchHeader.FindSet(true) then
                Error(DocNotRegistableNoOrderFounderr, Document."No.", OrderNoFilter);

            OrderConfDate := PurchDocMgt.GetDocumentDate(Document);
            if OrderConfDate = 0D then
                OrderConfDate := WorkDate();
    #pragma warning disable AA0139        
            OrderConfNo := PurchDocMgt.GetDocumentNo(Document);
    #pragma warning restore AA0139            

            repeat
                UpdateOrderWithMatch(Document, Template, UpdateMode, PurchHeader);
            until PurchHeader.Next() = 0;

            Document."Amount Excl. VAT" := PurchDocMgt.GetAllAmountsExclVAT(Document);
            Document."Amount Incl. VAT" := PurchDocMgt.GetAmountInclVAT(Document);
            StoreDocReference(Document, PurchHeader);

            PurchDocMatch.SetRange("Document No.", Document."No.");
            PurchDocMatch.DeleteAll();

            Document.Validate(Status, Document.Status::Registered);
            Document.Modify();

            FieldRule.SetRange("Template No.", Document."Template No.");
            FieldRule.SetRange("Created from Master Template", true);
            if not FieldRule.IsEmpty then
                FieldRule.ModifyAll("Created from Master Template", false);

            PurchHeader.FindSet(true);
            repeat
                // PERFORM AFTER STEP 1
                Commit();

                if Template."Codeunit ID: After Step 1" > 0 then begin
                    ClearLastError();
                    // Start KVS003.psc
                    // IF CODEUNIT.RUN(Template."Codeunit ID: After Step 1",Document) THEN;
                    if not Codeunit.Run(Template."Codeunit ID: After Step 1", Document) then
                        if GuiAllowed and (GetLastErrorText <> '') then
                            Message(GetLastErrorText);
                    // Stop KVS003.psc
                    Commit();
                end;

                // POST VARIANCE LINE WHEN UPDATING ORDER
                // Start KVS003.psc
                // IF UpdateMode = UpdateMode::"Yes - Update Order Positions" THEN BEGIN
                if UpdateMode in [UpdateMode::"Yes - Update Order Positions incl. Prices", UpdateMode::"Yes - Update Order Positions without Prices"] then begin
                    // Stop KVS003.p
                    ClearLastError();
                    HandleVariance(Template, PurchHeader);
                    Commit();
                end;
            until PurchHeader.Next() = 0;
        end;

        local procedure ShowAfterRegister(var Document: Record "CDC Document")
        var
            PurchHeader: Record "Purchase Header";
            PageManagement: Codeunit "Page Management";
            RecRef: RecordRef;
        begin
            if not PurchHeader.Get(Document."Created Doc. Subtype", Document."Created Doc. No.") then
                exit;

            RecRef.GetTable(PurchHeader);
            Page.Run(PageManagement.GetConditionalCardPageID(RecRef), PurchHeader);
        end;

        local procedure StoreDocReference(var Document: Record "CDC Document"; var PurchHeader: Record "Purchase Header")
        begin
            // *********************************************************************************************************************************
            // SAVE A REFERENCE TO THE DOCUMENT CREATE FOR LATER TRACKING ETC.
            // *********************************************************************************************************************************
            Document.Description := StrSubstNo('%1 %2', PurchHeader."Document Type", PurchHeader."No.");
            Document."Created Doc. Table No." := Database::"Purchase Header";
            Document."Created Doc. Subtype" := PurchHeader."Document Type".AsInteger();
            Document."Created Doc. No." := PurchHeader."No.";
            Document.Modify();
        end;

        local procedure UpdateOrderWithMatch(var Document: Record "CDC Document"; Template: Record "CDC Template"; UpdateMode: Option "Yes - Update Order Positions incl. Prices","Yes - Update Order Positions without Prices","Yes - Do not update Order Positions",No; var PurchHeader: Record "Purchase Header")
        var
            FirstPurchDocMatch: Record "CDC Purch. Doc. Match";
            PurchDocMatch: Record "CDC Purch. Doc. Match";
            PurchLine: Record "Purchase Line";
            ArchiveManagement: Codeunit ArchiveManagement;
            DCApprovalsBridge: Codeunit "CDC Approvals Bridge";
            PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
            ArchiveDocumentManualSubcr: Codeunit HISArchiveDocumentManualSubcr;
            ReleasePurchDoc: Codeunit "Release Purchase Document";
            ReleaseDoc: Boolean;
            LatestReceiptDate: Date;
            AmountToMatch: Decimal;
            LineSum: Decimal;
            QtyToInvoice: Decimal;
        begin
            // The following code is based on Codeunit 6085706 "Purch. Doc. - Register", Function UpdateOrderWithMatch
            LatestReceiptDate := 0D;
            if PurchHeader.Status <> PurchHeader.Status::Open then begin
                DCApprovalsBridge.CheckPendingApproval(PurchHeader);

                ReleasePurchDoc.Reopen(PurchHeader);
                ReleaseDoc := true;
            end;

            TransferDates(PurchHeader, Template, Document, true);

            TransferPurchHeader(PurchHeader, Document);
            PurchHeader.Modify(true);


            if UpdateMode in [UpdateMode::"Yes - Update Order Positions incl. Prices", UpdateMode::"Yes - Update Order Positions without Prices"] then begin
                PurchDocMatch.LockTable(); // Added to prevent deadlocks on Purch. Doc. Match
                PurchDocMatch.SetRange("Document No.", Document."No.");
                PurchDocMatch.SetRange("Purch. Doc. No.", PurchHeader."No.");

                PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                PurchLine.SetRange("Document No.", PurchHeader."No.");
                if PurchLine.FindSet(true) then
                    repeat
                        QtyToInvoice := 0;
                        PurchDocMatch.SetRange("Purch. Line No.", PurchLine."Line No.");

                        if PurchDocMatch.FindSet(false) then begin
                            FirstPurchDocMatch := PurchDocMatch;

                            repeat
                                // Start KVS003.psc
                                if UpdateMode = UpdateMode::"Yes - Update Order Positions incl. Prices" then
                                    // Stop KVS003.psc
                                    if (FirstPurchDocMatch."Direct Unit Cost" <> PurchDocMatch."Direct Unit Cost") or
                                      (FirstPurchDocMatch."Line Discount %" <> PurchDocMatch."Line Discount %")
                                    then
                                        Error(POLineMatchToReceiptsErr, PurchLine.FieldCaption("Line No."), PurchLine."Line No.",
                                          PurchLine.FieldCaption("Direct Unit Cost"), PurchLine.FieldCaption("Line Discount %"));
                                // Start KVS003.psc
                                // Stop KVS003.psc
                                QtyToInvoice := QtyToInvoice + PurchDocMatch.Quantity;
                            until PurchDocMatch.Next() = 0;

                            // Start KVS004.psc
                            if (not Template.HISTransferQtyfromOrderConf) and (UpdateMode = UpdateMode::"Yes - Update Order Positions incl. Prices") and
                              (QtyToInvoice <> PurchLine.Quantity) and (PurchLine.Quantity <> 0) then
                                // Recalculate direct unit cost to match line amount with unchanged quantity
                                PurchDocMatch."Direct Unit Cost" *= QtyToInvoice / PurchLine.Quantity;
                            // Stop KVS004.psc

                            if (PurchLine."Direct Unit Cost" <> PurchDocMatch."Direct Unit Cost") or
                              (PurchLine."Line Discount %" <> PurchDocMatch."Line Discount %") or
                              (PurchLine.Quantity <> QtyToInvoice)
                            then begin
                                if PurchHeader.Status = PurchHeader.Status::Released then begin
                                    ReleasePurchDoc.Reopen(PurchHeader);
                                    PurchLine.Find('=');
                                    ReleaseDoc := true;
                                end;
                                PurchLine.SetPurchHeader(PurchHeader);
                                // Start KVS003.psc
                                if UpdateMode = UpdateMode::"Yes - Update Order Positions incl. Prices" then begin
                                    // Stop KVS003.psc
                                    PurchLine.Validate("Direct Unit Cost", PurchDocMatch."Direct Unit Cost");
                                    PurchLine.Validate("Line Discount %", PurchDocMatch."Line Discount %");
                                    // Start KVS003.psc
                                end;
                                // Stop KVS003.psc
                                // Start KVS004.psc
                                if Template.HISTransferQtyfromOrderConf then
                                    // Stop KVS004.psc
                                    PurchLine.Validate(Quantity, QtyToInvoice)
                            end;

                            TransferPurchLine(PurchLine, Document, PurchDocMatch."Document Line No.");
                        end;

                        PurchLine.Modify(true);

                        LineSum := LineSum + PurchLine."Line Amount";
                        if PurchLine."Promised Receipt Date" > LatestReceiptDate then
                            LatestReceiptDate := PurchLine."Promised Receipt Date";
                    until PurchLine.Next() = 0;

                // Start KVS003.psc
                if UpdateMode = UpdateMode::"Yes - Update Order Positions incl. Prices" then begin
                    // Stop KVS003.psc
                    AmountToMatch := PurchDocMgt.GetAmountToMatch(Document);
                    if AmountToMatch <> LineSum then
                        if PurchDocMgt.MatchWithinTolerance(Template, PurchHeader."Posting Date", PurchHeader."Currency Code", 0, AmountToMatch,
                          LineSum)
                        then begin
                            Template.TestField("Variance Posting Account");
                            CreateMatchVarianceLine(PurchHeader, Document, AmountToMatch - LineSum, PurchHeader."Pay-to Name");
                        end;
                    // Start KVS003.psc
                end;
                // Stop KVS003.psc
                CreateHeaderAmounts(Document, PurchHeader, true, '');

                // Assign latest receipt date to header
                if LatestReceiptDate <> 0D then begin
                    PurchHeader."Promised Receipt Date" := LatestReceiptDate; // Don't validate - we don't want to update the lines
                    PurchHeader.Modify(false);
                end;
            end;

            // Start KVS001.psc
            CreateOrderConfirmationLines(Document, PurchHeader);
            // Stop KVS001.psc

            if ReleaseDoc then
                Codeunit.Run(Codeunit::"Release Purchase Document", PurchHeader);

            // Archive Purchase Order
            if Template."HISArch. Order on Register" then begin
                Commit();
                BindSubscription(ArchiveDocumentManualSubcr);
                ArchiveManagement.ArchivePurchDocument(PurchHeader);
                UnbindSubscription(ArchiveDocumentManualSubcr);
            end;
        end;
        */
}
