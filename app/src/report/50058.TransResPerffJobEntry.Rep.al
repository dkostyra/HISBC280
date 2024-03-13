report 50058 "Trans. Res. Perf. f. Job Entry"
{
    ApplicationArea = All;
    Caption = 'Trans. Res. Perf. f. Job Entry';
    // ToDo : Check if Object still needed
    /*
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-18  stw     1487         Copy report 5000231 "Transfer Res.Perf. to ProjAcc." inkl. KVS001
    //                                      Changed from Resource Entry to Job Ledger Entry
    //
    // HIS.DAKO  2022-10-26  Save Values for Request Page

    Caption = 'Transfer Resource Performance from Job Ledger Entry to Proj. Acc.';
    Permissions = TableData "Res. Ledger Entry" = r,
                  TableData "Ref. Unit Posting Setup" = r;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Job Ledger Entry"; "Job Ledger Entry")
        {
            DataItemTableView = SORTING("Entry Type", Type, "No.", "Posting Date");
            RequestFilterFields = "No.", "Resource Group No.", "Posting Date";

            trigger OnAfterGetRecord()
            begin
                // Only Entries with Projects were transferred
                if ("Global Dimension 2 Code" = '') then
                    CurrReport.Skip;

                Pointer := Pointer + 1;
                if Pointer mod 100 = 0 then begin
                    Window.Update(1, Pointer);
                    Window.Update(2, Round(Pointer / NoOfData * 10000, 1));
                end;

                ProjAccLedgEntry.Reset;
                ProjAccLedgEntry.SetCurrentKey("Performance Source Type", ProjAccLedgEntry."Entry No. Performance Source");
                ProjAccLedgEntry.SetRange("Performance Source Type", ProjAccLedgEntry."Performance Source Type"::"Job Ledger Entry");
                ProjAccLedgEntry.SetRange("Entry No. Performance Source", "Entry No.");
                ProjAccLedgEntry.SetRange(Correction, false);
                if not ProjAccLedgEntry.FindFirst then begin
                    ProjAccJnlLine.Reset;
                    ProjAccJnlLine.SetCurrentKey("Performance Source Type", "Entry No. Performance Source");
                    ProjAccJnlLine.SetRange("Performance Source Type", ProjAccJnlLine."Performance Source Type"::"Job Ledger Entry");
                    ProjAccJnlLine.SetRange("Entry No. Performance Source", "Entry No.");
                    if not ProjAccJnlLine.FindFirst then begin
                        Pointer2 := Pointer2 + 1;
                        if Pointer2 mod 100 = 0 then
                            Window.Update(3, Pointer2);
                        SourceType := SourceType::"Job Ledger Entry";
                        InsertProjJournalLine(SourceType);
                    end;
                end;
            end;

            trigger OnPreDataItem()
            begin
                // Start KVS001.job
                SetRange(Type, Type::Resource);
                SetRange("Entry Type", "Entry Type"::Usage);
                // Stop KVS001.job
                NoOfData := Count;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        if SystCreatedEntry = false then
            Window.Open(
              Text1105000000 +
              Text1105000001)
        else
            Window.Open(
              Text1105000000 +
              Text1105000001 +
              Text1105000002);

        SourceCodeSetup.Get;
        ProjectAccSetup.Get;
    end;

    var
        Text1105000000: Label 'Check Performance Entries       #1###### @2@@@@@@@@@@@@@ \';
        Text1105000001: Label 'Transfer Performance Entries    #3###### \';
        Text1105000002: Label 'Post Lines                      #4###### @5@@@@@@@@@@@@@';
        Text1105000003: Label 'There are no performance entries to transfer.';
        Text1105000004: Label 'The performance entries were transfered and posted.';
        Text1105000005: Label 'The perfromance entries were transfered.';
        Text1105000006: Label '%1 Journal';
        SourceCodeSetup: Record "Source Code Setup";
        ProjectAccSetup: Record "Project Account Setup";
        ProjAccLedgEntry: Record "Project Account Ledger Entry";
        ProjAccJnlTemplate2: Record "Project Acc. Journal Template";
        ProjAccJnlName2: Record "Project Account Journal Batch";
        ProjAccJnlLine: Record "Project Account Journal Line";
        ProjAccJnlLine2: Record "Project Account Journal Line";
        Dimension: Record Dimension;
        DimensionValue: Record "Dimension Value";
        Resource: Record Resource;
        UnitOfMeasure: Record "Unit of Measure";
        CostRatePerfSource: Record "Cost Rate Performance Source";
        PostProjAccJnlLine: Codeunit "Proj.Acc. Journal-Post Line";
        DimManagement: Codeunit DimensionManagement;
        AutomaticCAPosting: Codeunit AutomaticCAPosting;
        Window: Dialog;
        NoOfData: Integer;
        Pointer: Integer;
        Pointer2: Integer;
        SystCreatedEntry: Boolean;
        LastData: Integer;
        SourceType: Option " ",Resource,"Machine Centers","Work Centers",,,,,,,,,,"Performance Type","Job Ledger Entry";
        _KVS_: Integer;
        RefUnitPostingSetupExists: Boolean;
        RefUnitPostingSetup: Record "Ref. Unit Posting Setup";

    internal procedure ActJournal(var ProjAccJnlLine3: Record "Project Account Journal Line")
    begin
        ProjAccJnlLine2 := ProjAccJnlLine3;
        ProjAccJnlTemplate2.Get(ProjAccJnlLine3."Journal Template Name");
        ProjAccJnlName2.Get(ProjAccJnlLine3."Journal Template Name", ProjAccJnlLine3."Journal Batch Name");
        SystCreatedEntry := false;
        if ProjAccJnlLine3.Find('+') then
            LastData := ProjAccJnlLine3."Line No."
        else
            LastData := 0;
    end;

    internal procedure WithoutJournal()
    begin
        ProjAccJnlTemplate2.SetRange(Type, 0);
        if not ProjAccJnlTemplate2.Find('-') then begin
            ProjAccJnlTemplate2.Init;
            ProjAccJnlTemplate2.Type := 0;
            ProjAccJnlTemplate2.Name := Format(ProjAccJnlTemplate2.Type, MaxStrLen(ProjAccJnlTemplate2.Name));
            ProjAccJnlTemplate2.Description := StrSubstNo(Text1105000006, ProjAccJnlTemplate2.Type);
            ProjAccJnlTemplate2.Validate(Type);
            ProjAccJnlTemplate2.Insert;
            Commit;
        end;
        SystCreatedEntry := true;
    end;

    internal procedure InsertProjJournalLine(var SourceType: Option " ",Resource,"Machine Centers","Work Centers",,,,,,,,,,"Performance Type","Job Ledger Entry")
    var
        WorkType: Record "Work Type";
    begin
        with ProjAccJnlLine do begin
            Init;
            "Line No." := LastData + 10000;
            "Journal Template Name" := ProjAccJnlTemplate2.Name;
            if not SystCreatedEntry then begin
                "Journal Batch Name" := ProjAccJnlLine2."Journal Batch Name";
                "Reason Code" := ProjAccJnlName2."Reason Code";
            end;
            "Posting Type" := "Posting Type"::"Reference Unit";

            "Performance Source Type" := SourceType;
            "Entry No. Performance Source" := "Job Ledger Entry"."Entry No.";
            "Posting Date" := "Job Ledger Entry"."Posting Date";
            "Shortcut Dimension 2 Code" := "Job Ledger Entry"."Global Dimension 2 Code";
            Quantity := "Job Ledger Entry".Quantity;
            // Find the Project Account No.
            if "Job Ledger Entry"."Work Type Code" <> '' then begin
                WorkType.Get("Job Ledger Entry"."Work Type Code");
                "Project Account No." := WorkType."Project Account No.";
                Validate("Project Account No.");
            end;
            if ("Project Account No." = '') then begin
                "Project Account No." := ProjectAccSetup."Project Account No.";
                Validate("Project Account No.");
            end;

            // find the Reference Unit for Posting
            if ("Job Ledger Entry"."Unit of Measure Code" <> '') then begin
                if UnitOfMeasure.Get("Job Ledger Entry"."Unit of Measure Code") then begin
                    if (UnitOfMeasure."Reference Unit Code" <> '') then
                        "Reference Unit Code" := UnitOfMeasure."Reference Unit Code";
                end else begin
                    if Resource.Get("Job Ledger Entry"."No.") then
                        if (Resource."Base Unit of Measure" <> '') then
                            if UnitOfMeasure.Get(Resource."Base Unit of Measure") then
                                if (UnitOfMeasure."Reference Unit Code" <> '') then
                                    "Reference Unit Code" := UnitOfMeasure."Reference Unit Code";
                end;
                Validate("Reference Unit Code");
            end else begin
                if Resource.Get("Job Ledger Entry"."No.") then begin
                    if (Resource."Base Unit of Measure" <> '') then
                        if UnitOfMeasure.Get(Resource."Base Unit of Measure") then
                            if (UnitOfMeasure."Reference Unit Code" <> '') then
                                "Reference Unit Code" := UnitOfMeasure."Reference Unit Code";
                end;
                Validate("Reference Unit Code");
            end;
            if ("Reference Unit Code" = '') then begin
                if (ProjectAccSetup."Reference Unit Code" <> '') then
                    "Reference Unit Code" := ProjectAccSetup."Reference Unit Code";
                Validate("Reference Unit Code");
            end;

            "Source Code" := SourceCodeSetup."Trans. Perfo. to Proj. Account";
            "Document No." := "Job Ledger Entry"."Document No.";
            "Gen. Bus. Posting Group" := "Job Ledger Entry"."Gen. Bus. Posting Group";
            "Gen. Prod. Posting Group" := "Job Ledger Entry"."Gen. Prod. Posting Group";
            Description := "Job Ledger Entry".Description;
            "Dimension Set ID" := "Job Ledger Entry"."Dimension Set ID";
            if "Job Ledger Entry"."No." <> '' then begin
                Resource.Get("Job Ledger Entry"."No.");
                Validate("Shortcut Dimension 1 Code", Resource."Global Dimension 1 Code");
            end;

            AutomaticCAPosting.CreateDimProjAcc(ProjAccJnlLine, SourceCodeSetup."Trans. Perfo. to Proj. Account");

            RefUnitPostingSetupExists := InsertPerformanceRefUnitPostSetup;

            if not RefUnitPostingSetupExists then
                InsertPerformanceSourceValues;

            "User ID" := UserId;
            "Document Date" := Today;
            "Operational Amount Var" := Round("Operational Amount Var");
            "Tax Amount Var" := Round("Tax Amount Var");
            "Operational Amount" := Round("Operational Amount");
            "Tax Amount" := Round("Tax Amount");
            "Operational Amount Fix" := Round("Operational Amount Fix");
            "Tax Amount Fix" := Round("Tax Amount Fix");
            if ("Operational Amount" + "Tax Amount" <> 0) then begin
                Insert;
                LastData := "Line No.";
            end;
        end;
    end;

    internal procedure InsertPerformanceSourceValues()
    begin
        with ProjAccJnlLine do begin
            if (CostRatePerfSource."Ref. Unit Type" <> CostRatePerfSource."Ref. Unit Type"::"Reference Unit") or
               (CostRatePerfSource."Reference Unit Code" <> "Reference Unit Code") or
               (CostRatePerfSource.Type <> CostRatePerfSource.Type::"Work Type") or
               (CostRatePerfSource.Code <> "Job Ledger Entry"."No.")
            then begin
                if not CostRatePerfSource.GetCostRatePerformanceSource(
                  "Posting Date",
                  CostRatePerfSource."Ref. Unit Type"::"Reference Unit",
                  "Reference Unit Code",
                  CostRatePerfSource.Type::"Work Type",
                  "Job Ledger Entry"."Work Type Code",
                  "Job Ledger Entry"."No.",
                  "Shortcut Dimension 1 Code",
                  CostRatePerfSource)
                then
                    exit;
            end;

            Validate("Cost Rate Fix", 0);
            Validate("Cost Rate Var", 0);

            if CostRatePerfSource."Project Account Direct Cost" <> CostRatePerfSource."Project Account Overhead Cost" then begin
                // use direct cost values for first line and insert that line
                if CostRatePerfSource."Project Account Direct Cost" <> '' then begin
                    "Project Account No." := CostRatePerfSource."Project Account Direct Cost";
                    Validate("Project Account No.");
                end;
                case CostRatePerfSource."Cost Type Direct Cost" of
                    CostRatePerfSource."Cost Type Direct Cost"::Fix:
                        Validate("Cost Rate Fix", "Job Ledger Entry"."Direct Unit Cost (LCY)");
                    CostRatePerfSource."Cost Type Direct Cost"::Variable:
                        Validate("Cost Rate Var", "Job Ledger Entry"."Direct Unit Cost (LCY)");
                    CostRatePerfSource."Cost Type Direct Cost"::"Mixed %":
                        begin
                            Validate("Cost Rate Fix", Round("Job Ledger Entry"."Direct Unit Cost (LCY)" * CostRatePerfSource."Fix % Direct Cost" / 100));
                            Validate("Cost Rate Var", "Job Ledger Entry"."Direct Unit Cost (LCY)" - "Cost Rate Fix");
                        end;
                end;

                "User ID" := UserId;
                "Document Date" := Today;
                "Operational Amount Var" := Round("Operational Amount Var");
                "Tax Amount Var" := Round("Tax Amount Var");
                "Operational Amount" := Round("Operational Amount");
                "Tax Amount" := Round("Tax Amount");
                "Operational Amount Fix" := Round("Operational Amount Fix");
                "Tax Amount Fix" := Round("Tax Amount Fix");
                Insert;
                LastData := "Line No.";

                // Change to overhead cost values for second line
                "Line No." := LastData + 10000;
                "Second Split Line Perf. Source" := true;

                if CostRatePerfSource."Project Account Overhead Cost" <> '' then begin
                    "Project Account No." := CostRatePerfSource."Project Account Overhead Cost";
                    Validate("Project Account No.");
                end;

                // Start KVS001.job
                Quantity := 1;
                // Stop KVS001.job
                Validate("Cost Rate Fix", 0);
                Validate("Cost Rate Var", 0);

                case CostRatePerfSource."Cost Type Overhead Cost" of
                    CostRatePerfSource."Cost Type Direct Cost"::Fix:
                        Validate("Cost Rate Fix", "Job Ledger Entry"."HISOverhead Level 1 (LCY)");
                    CostRatePerfSource."Cost Type Overhead Cost"::Variable:
                        Validate("Cost Rate Var", "Job Ledger Entry"."HISOverhead Level 1 (LCY)");
                    CostRatePerfSource."Cost Type Overhead Cost"::"Mixed %":
                        begin
                            Validate("Cost Rate Fix", Round(
                              ("Job Ledger Entry"."HISOverhead Level 1 (LCY)") * CostRatePerfSource."Fix % Direct Cost" / 100));
                            Validate("Cost Rate Var",
                              "Job Ledger Entry"."HISOverhead Level 1 (LCY)" - "Cost Rate Fix");
                        end;
                end;
            end else begin
                // Use unit cost values
                if CostRatePerfSource."Project Account Direct Cost" <> '' then begin
                    "Project Account No." := CostRatePerfSource."Project Account Direct Cost";
                    Validate("Project Account No.");
                end;
                case CostRatePerfSource."Cost Type Direct Cost" of
                    CostRatePerfSource."Cost Type Direct Cost"::Fix:
                        Validate("Cost Rate Fix", "Job Ledger Entry"."Unit Cost (LCY)");
                    CostRatePerfSource."Cost Type Direct Cost"::Variable:
                        Validate("Cost Rate Var", "Job Ledger Entry"."Unit Cost (LCY)");
                    CostRatePerfSource."Cost Type Direct Cost"::"Mixed %":
                        begin
                            Validate("Cost Rate Fix", Round("Job Ledger Entry"."Unit Cost (LCY)" * CostRatePerfSource."Fix % Direct Cost" / 100));
                            Validate("Cost Rate Var", "Job Ledger Entry"."Unit Cost (LCY)" - "Cost Rate Fix");
                        end;
                end;
            end;
        end;
    end;

    local procedure _KVSf_()
    begin
    end;

    local procedure InsertPerformanceRefUnitPostSetup(): Boolean
    begin
        with ProjAccJnlLine do begin
            if not RefUnitPostingSetup.GetRefUnitPostingSetup(
                "Reference Unit Code",
                "Posting Date",
                "Job Ledger Entry"."Resource Group No.",
                "Shortcut Dimension 1 Code",
                "Shortcut Dimension 2 Code",
                RefUnitPostingSetup)
            then
                exit(false);

            Validate("Cost Rate Fix", 0);
            Validate("Cost Rate Var", 0);

            if RefUnitPostingSetup."Proj. Acc. Direct Cost" <> RefUnitPostingSetup."Proj. Acc. Overhead Cost" then begin
                // use direct cost values for first line and insert that line
                if RefUnitPostingSetup."Proj. Acc. Direct Cost" <> '' then begin
                    "Project Account No." := RefUnitPostingSetup."Proj. Acc. Direct Cost";
                    Validate("Project Account No.");
                end;
                case RefUnitPostingSetup."Cost Type Direct Cost" of
                    RefUnitPostingSetup."Cost Type Direct Cost"::Fix:
                        Validate("Cost Rate Fix", "Job Ledger Entry"."Direct Unit Cost (LCY)" - RefUnitPostingSetup."Car Share");
                    RefUnitPostingSetup."Cost Type Direct Cost"::Variable:
                        Validate("Cost Rate Var", "Job Ledger Entry"."Direct Unit Cost (LCY)" - RefUnitPostingSetup."Car Share");
                    RefUnitPostingSetup."Cost Type Direct Cost"::"Mixed %":
                        begin
                            Validate("Cost Rate Fix", Round(("Job Ledger Entry"."Direct Unit Cost (LCY)" - RefUnitPostingSetup."Car Share") * RefUnitPostingSetup."Fix % Direct Cost" / 100));
                            Validate("Cost Rate Var", "Job Ledger Entry"."Direct Unit Cost (LCY)" - RefUnitPostingSetup."Car Share" - "Cost Rate Fix");
                        end;
                end;

                "User ID" := UserId;
                "Document Date" := Today;
                "Operational Amount Var" := Round("Operational Amount Var");
                "Tax Amount Var" := Round("Tax Amount Var");
                "Operational Amount" := Round("Operational Amount");
                "Tax Amount" := Round("Tax Amount");
                "Operational Amount Fix" := Round("Operational Amount Fix");
                "Tax Amount Fix" := Round("Tax Amount Fix");
                if ("Operational Amount" + "Tax Amount" <> 0) then begin
                    Insert;
                    LastData := "Line No.";
                end;

                // Change to overhead cost values for second line
                "Line No." := LastData + 10000;
                "Second Split Line Perf. Source" := true;

                if RefUnitPostingSetup."Proj. Acc. Overhead Cost" <> '' then begin
                    "Project Account No." := RefUnitPostingSetup."Proj. Acc. Overhead Cost";
                    Validate("Project Account No.");
                end;

                // Start KVS001.job
                Quantity := 1;
                // Stop KVS001.job
                Validate("Cost Rate Fix", 0);
                Validate("Cost Rate Var", 0);

                case RefUnitPostingSetup."Cost Type Overhead Cost" of
                    RefUnitPostingSetup."Cost Type Overhead Cost"::Fix:
                        Validate("Cost Rate Fix", "Job Ledger Entry"."HISOverhead Level 1 (LCY)");
                    RefUnitPostingSetup."Cost Type Overhead Cost"::Variable:
                        Validate("Cost Rate Var", "Job Ledger Entry"."HISOverhead Level 1 (LCY)");
                    RefUnitPostingSetup."Cost Type Overhead Cost"::"Mixed %":
                        begin
                            Validate("Cost Rate Fix", Round(
                              ("Job Ledger Entry"."HISOverhead Level 1 (LCY)") * RefUnitPostingSetup."Fix % Overhead Cost" / 100));
                            Validate("Cost Rate Var",
                              "Job Ledger Entry"."HISOverhead Level 1 (LCY)" - "Cost Rate Fix");
                        end;
                end;
            end else begin
                // Use unit cost values
                if RefUnitPostingSetup."Proj. Acc. Direct Cost" <> '' then begin
                    "Project Account No." := RefUnitPostingSetup."Proj. Acc. Direct Cost";
                    Validate("Project Account No.");
                end;
                case RefUnitPostingSetup."Cost Type Direct Cost" of
                    RefUnitPostingSetup."Cost Type Direct Cost"::Fix:
                        Validate("Cost Rate Fix", "Job Ledger Entry"."Unit Cost (LCY)" - RefUnitPostingSetup."Car Share");
                    RefUnitPostingSetup."Cost Type Direct Cost"::Variable:
                        Validate("Cost Rate Var", "Job Ledger Entry"."Unit Cost (LCY)" - RefUnitPostingSetup."Car Share");
                    RefUnitPostingSetup."Cost Type Direct Cost"::"Mixed %":
                        begin
                            Validate("Cost Rate Fix", Round(("Job Ledger Entry"."Unit Cost (LCY)" - RefUnitPostingSetup."Car Share") * RefUnitPostingSetup."Fix % Direct Cost" / 100));
                            Validate("Cost Rate Var", "Job Ledger Entry"."Unit Cost (LCY)" - RefUnitPostingSetup."Car Share" - "Cost Rate Fix");
                        end;
                end;
            end;
            "User ID" := UserId;
            "Document Date" := Today;
            "Operational Amount Var" := Round("Operational Amount Var");
            "Tax Amount Var" := Round("Tax Amount Var");
            "Operational Amount" := Round("Operational Amount");
            "Tax Amount" := Round("Tax Amount");
            "Operational Amount Fix" := Round("Operational Amount Fix");
            "Tax Amount Fix" := Round("Tax Amount Fix");
            if ("Operational Amount" + "Tax Amount" <> 0) and (RefUnitPostingSetup."Car Share" <> 0) then begin
                Insert;
                LastData := "Line No.";
            end;

            // Change to car share values for third line
            if (RefUnitPostingSetup."Car Share" <> 0) then begin
                "Line No." := LastData + 10000;
                "Second Split Line Perf. Source" := true;

                if RefUnitPostingSetup."Proj. Acc. Car Share" <> '' then begin
                    "Project Account No." := RefUnitPostingSetup."Proj. Acc. Car Share";
                    Validate("Project Account No.");
                end;

                // Start KVS001.job
                Quantity := "Job Ledger Entry".Quantity;
                // Stop KVS001.job
                Validate("Cost Rate Fix", 0);
                Validate("Cost Rate Var", 0);

                case RefUnitPostingSetup."Cost Type Car Share" of
                    RefUnitPostingSetup."Cost Type Car Share"::Fix:
                        Validate("Cost Rate Fix", RefUnitPostingSetup."Car Share");
                    RefUnitPostingSetup."Cost Type Car Share"::Variable:
                        Validate("Cost Rate Var", RefUnitPostingSetup."Car Share");
                    RefUnitPostingSetup."Cost Type Car Share"::"Mixed %":
                        begin
                            Validate("Cost Rate Fix", Round(
                              RefUnitPostingSetup."Car Share" * RefUnitPostingSetup."Fix % Car Share" / 100));
                            Validate("Cost Rate Var",
                              RefUnitPostingSetup."Car Share" - "Cost Rate Fix");
                        end;
                end;
            end;

            exit(true);
        end;
    end;
    */
}
