report 50058 HISTransResPerffJobEntry
{
    ApplicationArea = All;
    Caption = 'Trans. Res. Perf. f. Job Entry';
    Permissions = tabledata "HISRef. Unit Posting Setup" = r,
tabledata "Res. Ledger Entry" = r;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Job Ledger Entry"; "Job Ledger Entry")
        {
            DataItemTableView = sorting("Entry Type", Type, "No.", "Posting Date");
            RequestFilterFields = "No.", "Resource Group No.", "Posting Date";

            trigger OnAfterGetRecord()
            begin
                // Only Entries with Projects were transferred
                if ("Global Dimension 2 Code" = '') then
                    CurrReport.Skip();

                Pointer := Pointer + 1;
                if Pointer mod 100 = 0 then begin
                    Window.Update(1, Pointer);
                    Window.Update(2, Round(Pointer / NoOfData * 10000, 1));
                end;

                "Job Ledger Entry".GetAdditionEntry(JobLedgerEntryAdd);

                ProjAccLedgEntry.Reset();
                ProjAccLedgEntry.SetCurrentKey("Performance Source Type", ProjAccLedgEntry."Entry No. Performance Source");
                // TODO - Activatenext line with COA
                // ProjAccLedgEntry.SetRange("Performance Source Type", Enum::PerformanceSourceTypeCOA::HISJobLedgerEntry);
                ProjAccLedgEntry.SetRange("Entry No. Performance Source", "Entry No.");
                ProjAccLedgEntry.SetRange(Correction, false);
                if not ProjAccLedgEntry.FindFirst() then begin
                    ProjAccJnlLine.Reset();
                    ProjAccJnlLine.SetCurrentKey("Performance Source Type", "Entry No. Performance Source");
                    // TODO - Activatenext line with COA
                    // ProjAccJnlLine.SetRange("Performance Source Type", Enum::PerformanceSourceTypeCOA::"Job Ledger Entry");
                    ProjAccJnlLine.SetRange("Entry No. Performance Source", "Entry No.");
                    if not ProjAccJnlLine.FindFirst() then begin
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

        SourceCodeSetup.Get();
        ProjectAccSetup.Get();
    end;

    var
        JobLedgerEntryAdd: record HISJobLedgerEntryAdd;
        CostRatePerfSource: Record "Cost Rate Performance Src. COA";
        RefUnitPostingSetup: Record "HISRef. Unit Posting Setup";
        ProjAccJnlTemplate2: Record "Project Acc. Jnl. Template COA";
        ProjAccLedgEntry: Record "Project Acc. Ledger Entry COA";
        ProjAccJnlName2: Record "Project Account Jnl. Batch COA";
        ProjAccJnlLine: Record "Project Account Jnl. Line COA";
        ProjAccJnlLine2: Record "Project Account Jnl. Line COA";
        ProjectAccSetup: Record "Project Account Setup COA";
        Resource: Record Resource;
        SourceCodeSetup: Record "Source Code Setup COA";
        UnitOfMeasureCOA: Record "Unit of Measure COA";
        AutomaticCAPosting: Codeunit "Automatic CA Posting COA";
        RefUnitPostingSetupExists: Boolean;
        SystCreatedEntry: Boolean;
        Window: Dialog;
        LastData: Integer;
        NoOfData: Integer;
        Pointer: Integer;
        Pointer2: Integer;
        Text1105000000: Label 'Check Performance Entries       #1###### @2@@@@@@@@@@@@@ \';
        Text1105000001: Label 'Transfer Performance Entries    #3###### \';
        Text1105000002: Label 'Post Lines                      #4###### @5@@@@@@@@@@@@@';
        Text1105000006: Label '%1 Journal';
        SourceType: Option " ",Resource,"Machine Centers","Work Centers",,,,,,,,,,"Performance Type","Job Ledger Entry";

    internal procedure ActJournal(var ProjAccJnlLine3: Record "Project Account Jnl. Line COA")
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
            ProjAccJnlTemplate2.Init();
            ProjAccJnlTemplate2.Type := 0;
            ProjAccJnlTemplate2.Name := Format(ProjAccJnlTemplate2.Type, MaxStrLen(ProjAccJnlTemplate2.Name));
            ProjAccJnlTemplate2.Description := StrSubstNo(Text1105000006, ProjAccJnlTemplate2.Type);
            ProjAccJnlTemplate2.Validate(Type);
            ProjAccJnlTemplate2.Insert();
            Commit();
        end;
        SystCreatedEntry := true;
    end;

    local procedure InsertProjJournalLine(var SourceType: Option " ",Resource,"Machine Centers","Work Centers",,,,,,,,,,"Performance Type","Job Ledger Entry")
    var
        WorkTypeCOA: Record "Work Type COA";
    begin
        ProjAccJnlLine.Init();
        ProjAccJnlLine."Line No." := LastData + 10000;
        ProjAccJnlLine."Journal Template Name" := ProjAccJnlTemplate2.Name;
        if not SystCreatedEntry then begin
            ProjAccJnlLine."Journal Batch Name" := ProjAccJnlLine2."Journal Batch Name";
            ProjAccJnlLine."Reason Code" := ProjAccJnlName2."Reason Code";
        end;
        ProjAccJnlLine."Posting Type" := ProjAccJnlLine."Posting Type"::"Reference Unit";

        ProjAccJnlLine."Performance Source Type" := SourceType;
        ProjAccJnlLine."Entry No. Performance Source" := "Job Ledger Entry"."Entry No.";
        ProjAccJnlLine."Posting Date" := "Job Ledger Entry"."Posting Date";
        ProjAccJnlLine."Shortcut Dimension 2 Code" := "Job Ledger Entry"."Global Dimension 2 Code";
        ProjAccJnlLine.Quantity := "Job Ledger Entry".Quantity;
        // Find the Project Account No.
        if "Job Ledger Entry"."Work Type Code" <> '' then begin
            WorkTypeCOA.Get("Job Ledger Entry"."Work Type Code");
            ProjAccJnlLine."Project Account No." := WorkTypeCOA."Project Account No.";
            ProjAccJnlLine.Validate("Project Account No.");
        end;
        if (ProjAccJnlLine."Project Account No." = '') then begin
            ProjAccJnlLine."Project Account No." := ProjectAccSetup."Project Account No.";
            ProjAccJnlLine.Validate("Project Account No.");
        end;

        // find the Reference Unit for Posting
        if ("Job Ledger Entry"."Unit of Measure Code" <> '') then begin
            if UnitOfMeasureCOA.Get("Job Ledger Entry"."Unit of Measure Code") then begin
                if (UnitOfMeasureCOA."Reference Unit Code" <> '') then
                    ProjAccJnlLine."Reference Unit Code" := UnitOfMeasureCOA."Reference Unit Code";
            end else
                if Resource.Get("Job Ledger Entry"."No.") then
                    if (Resource."Base Unit of Measure" <> '') then
                        if UnitOfMeasureCOA.Get(Resource."Base Unit of Measure") then
                            if (UnitOfMeasureCOA."Reference Unit Code" <> '') then
                                ProjAccJnlLine."Reference Unit Code" := UnitOfMeasureCOA."Reference Unit Code";
            ProjAccJnlLine.Validate("Reference Unit Code");
        end else begin
            if Resource.Get("Job Ledger Entry"."No.") then
                if (Resource."Base Unit of Measure" <> '') then
                    if UnitOfMeasureCOA.Get(Resource."Base Unit of Measure") then
                        if (UnitOfMeasureCOA."Reference Unit Code" <> '') then
                            ProjAccJnlLine."Reference Unit Code" := UnitOfMeasureCOA."Reference Unit Code";
            ProjAccJnlLine.Validate("Reference Unit Code");
        end;
        if (ProjAccJnlLine."Reference Unit Code" = '') then begin
            if (ProjectAccSetup."Reference Unit Code" <> '') then
                ProjAccJnlLine."Reference Unit Code" := ProjectAccSetup."Reference Unit Code";
            ProjAccJnlLine.Validate("Reference Unit Code");
        end;

        ProjAccJnlLine."Source Code" := SourceCodeSetup."Trans. Perform. to Proj. Acc.";
        ProjAccJnlLine."Document No." := "Job Ledger Entry"."Document No.";
        ProjAccJnlLine."Gen. Bus. Posting Group" := "Job Ledger Entry"."Gen. Bus. Posting Group";
        ProjAccJnlLine."Gen. Prod. Posting Group" := "Job Ledger Entry"."Gen. Prod. Posting Group";
        ProjAccJnlLine.Description := "Job Ledger Entry".Description;
        ProjAccJnlLine."Dimension Set ID" := "Job Ledger Entry"."Dimension Set ID";
        if "Job Ledger Entry"."No." <> '' then begin
            Resource.Get("Job Ledger Entry"."No.");
            ProjAccJnlLine.Validate("Shortcut Dimension 1 Code", Resource."Global Dimension 1 Code");
        end;

        AutomaticCAPosting.CreateDimProjAcc(ProjAccJnlLine, SourceCodeSetup."Trans. Perform. to Proj. Acc.");

        RefUnitPostingSetupExists := InsertPerformanceRefUnitPostSetup();

        if not RefUnitPostingSetupExists then
            InsertPerformanceSourceValues();

        ProjAccJnlLine."User ID" := UserId;
        ProjAccJnlLine."Document Date" := Today;
        ProjAccJnlLine."Operational Amount Var" := Round(ProjAccJnlLine."Operational Amount Var");
        ProjAccJnlLine."Tax Amount Var" := Round(ProjAccJnlLine."Tax Amount Var");
        ProjAccJnlLine."Operational Amount" := Round(ProjAccJnlLine."Operational Amount");
        ProjAccJnlLine."Tax Amount" := Round(ProjAccJnlLine."Tax Amount");
        ProjAccJnlLine."Operational Amount Fix" := Round(ProjAccJnlLine."Operational Amount Fix");
        ProjAccJnlLine."Tax Amount Fix" := Round(ProjAccJnlLine."Tax Amount Fix");
        if (ProjAccJnlLine."Operational Amount" + ProjAccJnlLine."Tax Amount" <> 0) then begin
            ProjAccJnlLine.Insert();
            LastData := ProjAccJnlLine."Line No.";
        end;
    end;

    local procedure InsertPerformanceSourceValues()
    begin
        if (CostRatePerfSource."Ref. Unit Type" <> CostRatePerfSource."Ref. Unit Type"::"Reference Unit") or
            (CostRatePerfSource."Reference Unit Code" <> ProjAccJnlLine."Reference Unit Code") or
            (CostRatePerfSource.Type <> CostRatePerfSource.Type::"Work Type") or
            (CostRatePerfSource.Code <> "Job Ledger Entry"."No.")
        then
            if not CostRatePerfSource.GetCostRatePerformanceSource(
              ProjAccJnlLine."Posting Date",
              CostRatePerfSource."Ref. Unit Type"::"Reference Unit",
              ProjAccJnlLine."Reference Unit Code",
              CostRatePerfSource.Type::"Work Type",
              "Job Ledger Entry"."Work Type Code",
              "Job Ledger Entry"."No.",
              ProjAccJnlLine."Shortcut Dimension 1 Code",
              CostRatePerfSource)
            then
                exit;

        ProjAccJnlLine.Validate("Cost Rate Fix", 0);
        ProjAccJnlLine.Validate("Cost Rate Var", 0);

        if CostRatePerfSource."Project Account Direct Cost" <> CostRatePerfSource."Project Account Overhead Cost" then begin
            // use direct cost values for first line and insert that line
            if CostRatePerfSource."Project Account Direct Cost" <> '' then begin
                ProjAccJnlLine."Project Account No." := CostRatePerfSource."Project Account Direct Cost";
                ProjAccJnlLine.Validate("Project Account No.");
            end;
            case CostRatePerfSource."Cost Type Direct Cost" of
                CostRatePerfSource."Cost Type Direct Cost"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", "Job Ledger Entry"."Direct Unit Cost (LCY)");
                CostRatePerfSource."Cost Type Direct Cost"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", "Job Ledger Entry"."Direct Unit Cost (LCY)");
                CostRatePerfSource."Cost Type Direct Cost"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round("Job Ledger Entry"."Direct Unit Cost (LCY)" * CostRatePerfSource."Fix % Direct Cost" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var", "Job Ledger Entry"."Direct Unit Cost (LCY)" - ProjAccJnlLine."Cost Rate Fix");
                    end;
            end;

            ProjAccJnlLine."User ID" := UserId;
            ProjAccJnlLine."Document Date" := Today;
            ProjAccJnlLine."Operational Amount Var" := Round(ProjAccJnlLine."Operational Amount Var");
            ProjAccJnlLine."Tax Amount Var" := Round(ProjAccJnlLine."Tax Amount Var");
            ProjAccJnlLine."Operational Amount" := Round(ProjAccJnlLine."Operational Amount");
            ProjAccJnlLine."Tax Amount" := Round(ProjAccJnlLine."Tax Amount");
            ProjAccJnlLine."Operational Amount Fix" := Round(ProjAccJnlLine."Operational Amount Fix");
            ProjAccJnlLine."Tax Amount Fix" := Round(ProjAccJnlLine."Tax Amount Fix");
            ProjAccJnlLine.Insert();
            LastData := ProjAccJnlLine."Line No.";

            // Change to overhead cost values for second line
            ProjAccJnlLine."Line No." := LastData + 10000;
            ProjAccJnlLine."Second Split Line Perf. Source" := true;

            if CostRatePerfSource."Project Account Overhead Cost" <> '' then begin
                ProjAccJnlLine."Project Account No." := CostRatePerfSource."Project Account Overhead Cost";
                ProjAccJnlLine.Validate("Project Account No.");
            end;

            ProjAccJnlLine.Quantity := 1;
            ProjAccJnlLine.Validate("Cost Rate Fix", 0);
            ProjAccJnlLine.Validate("Cost Rate Var", 0);


            case CostRatePerfSource."Cost Type Overhead Cost" of
                CostRatePerfSource."Cost Type Direct Cost"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", JobLedgerEntryAdd."Overhead Level 1 (LCY)");
                CostRatePerfSource."Cost Type Overhead Cost"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", JobLedgerEntryAdd."Overhead Level 1 (LCY)");
                CostRatePerfSource."Cost Type Overhead Cost"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round((JobLedgerEntryAdd."Overhead Level 1 (LCY)") * CostRatePerfSource."Fix % Direct Cost" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var", JobLedgerEntryAdd."Overhead Level 1 (LCY)" - ProjAccJnlLine."Cost Rate Fix");
                    end;
            end;
        end else begin
            // Use unit cost values
            if CostRatePerfSource."Project Account Direct Cost" <> '' then begin
                ProjAccJnlLine."Project Account No." := CostRatePerfSource."Project Account Direct Cost";
                ProjAccJnlLine.Validate("Project Account No.");
            end;
            case CostRatePerfSource."Cost Type Direct Cost" of
                CostRatePerfSource."Cost Type Direct Cost"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", "Job Ledger Entry"."Unit Cost (LCY)");
                CostRatePerfSource."Cost Type Direct Cost"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", "Job Ledger Entry"."Unit Cost (LCY)");
                CostRatePerfSource."Cost Type Direct Cost"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round("Job Ledger Entry"."Unit Cost (LCY)" * CostRatePerfSource."Fix % Direct Cost" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var", "Job Ledger Entry"."Unit Cost (LCY)" - ProjAccJnlLine."Cost Rate Fix");
                    end;
            end;
        end;
    end;

    local procedure _KVSf_()
    begin
    end;

    local procedure InsertPerformanceRefUnitPostSetup(): Boolean
    begin
        if not RefUnitPostingSetup.GetRefUnitPostingSetup(
            ProjAccJnlLine."Reference Unit Code",
            ProjAccJnlLine."Posting Date",
            "Job Ledger Entry"."Resource Group No.",
            ProjAccJnlLine."Shortcut Dimension 1 Code",
            ProjAccJnlLine."Shortcut Dimension 2 Code",
            RefUnitPostingSetup)
        then
            exit(false);

        ProjAccJnlLine.Validate("Cost Rate Fix", 0);
        ProjAccJnlLine.Validate("Cost Rate Var", 0);

        if RefUnitPostingSetup."Proj. Acc. Direct Cost" <> RefUnitPostingSetup."Proj. Acc. Overhead Cost" then begin
            // use direct cost values for first line and insert that line
            if RefUnitPostingSetup."Proj. Acc. Direct Cost" <> '' then begin
                ProjAccJnlLine."Project Account No." := RefUnitPostingSetup."Proj. Acc. Direct Cost";
                ProjAccJnlLine.Validate("Project Account No.");
            end;
            case RefUnitPostingSetup."Cost Type Direct Cost" of
                RefUnitPostingSetup."Cost Type Direct Cost"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", "Job Ledger Entry"."Direct Unit Cost (LCY)" - RefUnitPostingSetup."Car Share");
                RefUnitPostingSetup."Cost Type Direct Cost"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", "Job Ledger Entry"."Direct Unit Cost (LCY)" - RefUnitPostingSetup."Car Share");
                RefUnitPostingSetup."Cost Type Direct Cost"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round(("Job Ledger Entry"."Direct Unit Cost (LCY)" - RefUnitPostingSetup."Car Share") * RefUnitPostingSetup."Fix % Direct Cost" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var", "Job Ledger Entry"."Direct Unit Cost (LCY)" - RefUnitPostingSetup."Car Share" - ProjAccJnlLine."Cost Rate Fix");
                    end;
            end;

            ProjAccJnlLine."User ID" := UserId;
            ProjAccJnlLine."Document Date" := Today;
            ProjAccJnlLine."Operational Amount Var" := Round(ProjAccJnlLine."Operational Amount Var");
            ProjAccJnlLine."Tax Amount Var" := Round(ProjAccJnlLine."Tax Amount Var");
            ProjAccJnlLine."Operational Amount" := Round(ProjAccJnlLine."Operational Amount");
            ProjAccJnlLine."Tax Amount" := Round(ProjAccJnlLine."Tax Amount");
            ProjAccJnlLine."Operational Amount Fix" := Round(ProjAccJnlLine."Operational Amount Fix");
            ProjAccJnlLine."Tax Amount Fix" := Round(ProjAccJnlLine."Tax Amount Fix");
            if (ProjAccJnlLine."Operational Amount" + ProjAccJnlLine."Tax Amount" <> 0) then begin
                ProjAccJnlLine.Insert();
                LastData := ProjAccJnlLine."Line No.";
            end;

            // Change to overhead cost values for second line
            ProjAccJnlLine."Line No." := LastData + 10000;
            ProjAccJnlLine."Second Split Line Perf. Source" := true;

            if RefUnitPostingSetup."Proj. Acc. Overhead Cost" <> '' then begin
                ProjAccJnlLine."Project Account No." := RefUnitPostingSetup."Proj. Acc. Overhead Cost";
                ProjAccJnlLine.Validate("Project Account No.");
            end;

            // Start KVS001.job
            ProjAccJnlLine.Quantity := 1;
            // Stop KVS001.job
            ProjAccJnlLine.Validate("Cost Rate Fix", 0);
            ProjAccJnlLine.Validate("Cost Rate Var", 0);

            case RefUnitPostingSetup."Cost Type Overhead Cost" of
                RefUnitPostingSetup."Cost Type Overhead Cost"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", JobLedgerEntryAdd."Overhead Level 1 (LCY)");
                RefUnitPostingSetup."Cost Type Overhead Cost"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", JobLedgerEntryAdd."Overhead Level 1 (LCY)");
                RefUnitPostingSetup."Cost Type Overhead Cost"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round((JobLedgerEntryAdd."Overhead Level 1 (LCY)") * RefUnitPostingSetup."Fix % Overhead Cost" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var", JobLedgerEntryAdd."Overhead Level 1 (LCY)" - ProjAccJnlLine."Cost Rate Fix");
                    end;
            end;
        end else begin
            // Use unit cost values
            if RefUnitPostingSetup."Proj. Acc. Direct Cost" <> '' then begin
                ProjAccJnlLine."Project Account No." := RefUnitPostingSetup."Proj. Acc. Direct Cost";
                ProjAccJnlLine.Validate("Project Account No.");
            end;
            case RefUnitPostingSetup."Cost Type Direct Cost" of
                RefUnitPostingSetup."Cost Type Direct Cost"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", "Job Ledger Entry"."Unit Cost (LCY)" - RefUnitPostingSetup."Car Share");
                RefUnitPostingSetup."Cost Type Direct Cost"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", "Job Ledger Entry"."Unit Cost (LCY)" - RefUnitPostingSetup."Car Share");
                RefUnitPostingSetup."Cost Type Direct Cost"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round(("Job Ledger Entry"."Unit Cost (LCY)" - RefUnitPostingSetup."Car Share") * RefUnitPostingSetup."Fix % Direct Cost" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var", "Job Ledger Entry"."Unit Cost (LCY)" - RefUnitPostingSetup."Car Share" - ProjAccJnlLine."Cost Rate Fix");
                    end;
            end;
        end;
        ProjAccJnlLine."User ID" := UserId;
        ProjAccJnlLine."Document Date" := Today;
        ProjAccJnlLine."Operational Amount Var" := Round(ProjAccJnlLine."Operational Amount Var");
        ProjAccJnlLine."Tax Amount Var" := Round(ProjAccJnlLine."Tax Amount Var");
        ProjAccJnlLine."Operational Amount" := Round(ProjAccJnlLine."Operational Amount");
        ProjAccJnlLine."Tax Amount" := Round(ProjAccJnlLine."Tax Amount");
        ProjAccJnlLine."Operational Amount Fix" := Round(ProjAccJnlLine."Operational Amount Fix");
        ProjAccJnlLine."Tax Amount Fix" := Round(ProjAccJnlLine."Tax Amount Fix");
        if (ProjAccJnlLine."Operational Amount" + ProjAccJnlLine."Tax Amount" <> 0) and (RefUnitPostingSetup."Car Share" <> 0) then begin
            ProjAccJnlLine.Insert();
            LastData := ProjAccJnlLine."Line No.";
        end;

        // Change to car share values for third line
        if (RefUnitPostingSetup."Car Share" <> 0) then begin
            ProjAccJnlLine."Line No." := LastData + 10000;
            ProjAccJnlLine."Second Split Line Perf. Source" := true;

            if RefUnitPostingSetup."Proj. Acc. Car Share" <> '' then begin
                ProjAccJnlLine."Project Account No." := RefUnitPostingSetup."Proj. Acc. Car Share";
                ProjAccJnlLine.Validate("Project Account No.");
            end;

            // Start KVS001.job
            ProjAccJnlLine.Quantity := "Job Ledger Entry".Quantity;
            // Stop KVS001.job
            ProjAccJnlLine.Validate("Cost Rate Fix", 0);
            ProjAccJnlLine.Validate("Cost Rate Var", 0);

            case RefUnitPostingSetup."Cost Type Car Share" of
                RefUnitPostingSetup."Cost Type Car Share"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", RefUnitPostingSetup."Car Share");
                RefUnitPostingSetup."Cost Type Car Share"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", RefUnitPostingSetup."Car Share");
                RefUnitPostingSetup."Cost Type Car Share"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round(
                          RefUnitPostingSetup."Car Share" * RefUnitPostingSetup."Fix % Car Share" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var",
                          RefUnitPostingSetup."Car Share" - ProjAccJnlLine."Cost Rate Fix");
                    end;
            end;
        end;

        exit(true);
    end;
}
