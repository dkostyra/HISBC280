codeunit 50057 "HISImport PSP with Budget"
{
    trigger OnRun()
    var
        CancelLabel: Label 'Canceled by User';
        ConfirmLabel: Label 'Do you want to keep the data?';
        ConfirmImportLabel: label 'Do you want to import the data?';
    begin
        if Imp.IsEmpty then
            exit;
        DoImport := false;
        SortImport();
        Commit();
        ImpSheet.LookupMode(true);
        if ImpSheet.RunModal() = Action::LookupOK then
            DoImport := true;
        if not Confirm(ConfirmImportLabel) then
            DoImport := false;

        if not DoImport then
            if Confirm(ConfirmLabel, true) then begin
                Imp.Reset();
                Imp.ModifyAll("Old Import", true);
                Error('');
            end else begin
                Imp.Reset();
                Imp.DeleteAll();
                Message(CancelLabel);
                exit;
            end;
        f.Open(PspProcessingLbl);
        SortImport();
        Commit();
        NextPSPLineNo := 10000;
        Imp.Reset();
        Imp.SetCurrentKey(IntSortH1, IntSortH2, IntSortH3, DecSort);
        Imp.SetFilter(Arbeitspaketcode, '<>%1&<>%2', '', '~');
        Imp.SetFilter(DecSort, '<100');
        Imp.SetFilter(IntSortH1, '>0');

        if Imp.FindSet() then begin
            Job.Get(Imp.Projektnummer);
            PSPHeader.SetRange("Job No.", Imp.Projektnummer);
            PSPHeader.SetRange("Job Budget Name", 'PROJEKT');
            if PSPHeader.FindLast() then
                NextVersionNo := IncStr(PSPHeader."Version No.")
            else
                NextVersionNo := '1';
            PSPHeader.Init();
            PSPHeader."Job No." := Imp.Projektnummer;
            PSPHeader."Job Budget Name" := 'PROJEKT';
            PSPHeader."Version No." := NextVersionNo;
            PSPHeader.Insert(true);
            if not IsJobQuote(Job) then begin
                PSPHeader.Validate(Active, true);
                PSPHeader.Modify();
            end;
            CurrAPCode := Imp."Hierarchy1 Description";
            CurrLevel := 0;
            CurrH1 := Imp.IntSortH1;
            CurrH2 := Imp.IntSortH2;
            //NextPSPPosNo := 1;
            if CurrH1 <> 0 then
                InsertPSPSumBegin(1);
            if CurrH2 <> 0 then
                InsertPSPSumBegin(2);

            repeat
                f.Update(1, StrSubstNo('%1..%2', CurrH1, CurrH2));
                if not WorkPackage.Get(Imp.Arbeitspaketcode) then
                    Message(WorkPackageNotFoundLbl, Imp.Arbeitspaketcode);
                NewAPCode := Imp."Hierarchy1 Description";
                NewH1 := Imp.IntSortH1;
                NewH2 := Imp.IntSortH2;
                if (NewH1 <> CurrH1) and (NewH2 <> CurrH2) then begin
                    InsertPSPSumEnd(CurrLevel);
                    if CurrLevel > 0 then
                        InsertPSPSumEnd(CurrLevel);
                    InsertPSPSumBegin(1);
                    if NewH2 <> 0 then
                        InsertPSPSumBegin(2);
                end;
                if (NewH1 = CurrH1) and (NewH2 <> CurrH2) then begin
                    InsertPSPSumEnd(2);
                    InsertPSPSumBegin(2);
                end;
                if (NewH1 <> CurrH1) and (NewH2 = CurrH2) then begin
                    InsertPSPSumEnd(CurrLevel);
                    if CurrLevel > 0 then
                        InsertPSPSumEnd(CurrLevel);
                    InsertPSPSumBegin(1);
                    if NewH2 <> 0 then
                        InsertPSPSumBegin(2);
                end;
                CurrH1 := NewH1;
                CurrH2 := NewH2;
                if not PSPLineExists(Imp.Projektnummer, Imp.Arbeitspaketcode) then
                    InsertPSPLine(Imp.Projektnummer);
                InsertBudgetLine();
                PSPLine.CalcFields(
                  "Total Cost (Budget LCY)", "Total Price (Budget LCY)", "Budget Line Disc. Amount (LCY)",
                  "Total Price Budget (ICY)", "Budget Line Disc. Amount (ICY)");
                PSPLine.BudgetIntoPSPLine(
                  PSPLine."Total Cost (Budget LCY)", PSPLine."Total Price (Budget LCY)", PSPLine."Budget Line Disc. Amount (LCY)",
                  PSPLine."Total Price Budget (ICY)", PSPLine."Budget Line Disc. Amount (ICY)");
            until Imp.Next() = 0;
            if CurrLevel = 2 then
                InsertPSPSumEnd(CurrLevel);
            InsertPSPSumEnd(CurrLevel);
            f.Close();
            Commit();
            Numbering.FillTotallingAndPositionNumberingForPSPHeader(PSPHeader, true);
            PSPHeader.KVSPSACalculatePrecursor();
            Job.Get(PSPHeader."Job No.");
            if not IsJobQuote(Job) then begin
                Job."KVSPSAActive Job Budget Name" := PSPHeader."Job Budget Name";
                Job."KVSPSAActive Version No." := NextVersionNo;
            end else begin
                Job.HISDB1 := Imp.DBII;
                Job.HISDB2 := Imp.Projektergebnis;
                Imp.CALCSUMS("Verkaufsbetrag adjust");
                Job."HISQuote Value (LCY)" := Imp."Verkaufsbetrag adjust";
            end;
            Job.Modify();
            Commit();
        end;
        Imp.Reset();
        Imp.DeleteAll();
    end;

    var
        Imp: Record "HISK-NAV Import PSP";
        Job: Record Job;
        PSPHeader: Record KVSPSAJobPSPHeader;
        PSPLine: Record KVSPSAJobPSPLine;
        WorkPackage: Record "KVSPSAWork Package";
        Numbering: Codeunit KVSPSATotallingPosNumberingMgt;
        ImpSheet: Page HISKNAVPSPImportSheet;
        DoImport: Boolean;
        NextVersionNo: Code[20];
        f: Dialog;
        CurrH1: Integer;
        CurrH2: Integer;
        CurrLevel: Integer;
        NewH1: Integer;
        NewH2: Integer;
        NextBudgetEntryNo: Integer;
        NextPSPLineNo: Integer;
        //NextPSPPosNo: Integer;
        PspProcessingLbl: Label 'Creating PSP #####1';
        WorkPackageNotFoundLbl: Label 'Workpackage %1 not found';
        CurrAPCode: Text[50];
        NewAPCode: Text[50];
        DescrEndSum1: Text[100];
        DescrEndSum2: Text[100];

    local procedure IsJobQuote(Job: Record Job): Boolean
    begin
        exit(CopyStr(Job."No.", 1, 1) = '1');
    end;

    local procedure GetNextBudgetLineNo(): Integer
    var
        MyBudgetLine: Record "KVSPSA Job Budget Line";

    begin
        MyBudgetLine.Reset();
        MyBudgetLine.SetRange("Job No.", Imp.Projektnummer);
        MyBudgetLine.SetRange("Job Budget Name", PSPLine."Job Budget Name");
        MyBudgetLine.SetRange("Version No.", PSPHeader."Version No.");
        MyBudgetLine.SetRange("PSP Line No.", PSPLine."Line No.");
        if MyBudgetLine.FindLast() then
            exit(MyBudgetLine."Line No." + 10000)
        else
            exit(10000);
    end;

    local procedure InsertBudgetLine()
    var
        KVSPSAJobBudgetEntry: Record "KVSPSA Job Budget Entry";
        KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
        PriceListLine: Record "Price List Line";
        ResourceGroup: Record "Resource Group";
    begin

        if PSPLine."No." = 'ERLÖSE' then begin
            // Budget Line for Erlöse
            KVSPSAJobBudgetLine.Reset();
            KVSPSAJobBudgetLine.SetRange("Job No.", Imp.Projektnummer);
            KVSPSAJobBudgetLine.SetRange("Job Budget Name", PSPLine."Job Budget Name");
            KVSPSAJobBudgetLine.SetRange("Version No.", PSPHeader."Version No.");
            KVSPSAJobBudgetLine.SetRange("PSP Line No.", PSPLine."Line No.");
            KVSPSAJobBudgetLine.SetRange("Work Package Code", PSPLine."No.");
            KVSPSAJobBudgetLine.SetRange(Type, Imp.Budgetart);
            KVSPSAJobBudgetLine.SetRange("No.", Imp.Budgetzeile);
            if (Imp.Nachtragsnummer <> '0') and (Imp.Nachtragsnummer <> '') then
                KVSPSAJobBudgetLine.SetRange("HISSupplement Number", Imp.Nachtragsnummer);
            if not KVSPSAJobBudgetLine.FindFirst() then begin
                KVSPSAJobBudgetLine.Init();
                KVSPSAJobBudgetLine.Validate("Job No.", Imp.Projektnummer);
                KVSPSAJobBudgetLine."Job Budget Name" := PSPLine."Job Budget Name";
                KVSPSAJobBudgetLine."Version No." := PSPHeader."Version No.";
                KVSPSAJobBudgetLine."PSP Line No." := PSPLine."Line No.";
                KVSPSAJobBudgetLine.Validate(Type, Imp.Budgetart);
                KVSPSAJobBudgetLine.Validate("No.", Imp.Budgetzeile);
                KVSPSAJobBudgetLine."Line No." := GetNextBudgetLineNo();
                if (Imp.Nachtragsnummer <> '0') and (Imp.Nachtragsnummer <> '') then
                    KVSPSAJobBudgetLine."HISSupplement Number" := Imp.Nachtragsnummer;
                KVSPSAJobBudgetLine.Insert(true);
                KVSPSAJobBudgetLine.Validate("Work Package Code", PSPLine."No.");
                if Imp.Startdatum = 0D then
                    KVSPSAJobBudgetLine."Starting Date" := WorkDate()
                else
                    KVSPSAJobBudgetLine."Starting Date" := Imp.Startdatum;
                KVSPSAJobBudgetLine.Description := CopyStr(Imp.Beschreibung, 1, MaxStrLen(KVSPSAJobBudgetLine.Description));
                KVSPSAJobBudgetLine.Validate("HISBudget Calculation", WorkPackage."HISDiffer. Budget Calculation");
                KVSPSAJobBudgetLine.Modify();
            end;
            //PSPLine.SetForceCalcUnitPriceFCY(true);
            PSPLine.Validate(Quantity, 1);
            PSPLine.Validate("Unit Price (LCY)", PSPLine."Unit Price (LCY)" + Imp."Verkaufsbetrag adjust");
            PSPLine.Modify();

        end else begin
            // Budget Line for <> Erlöse
            KVSPSAJobBudgetLine.Init();
            KVSPSAJobBudgetLine."Job No." := Imp.Projektnummer;
            KVSPSAJobBudgetLine."Job Budget Name" := PSPLine."Job Budget Name";
            KVSPSAJobBudgetLine."Version No." := PSPHeader."Version No.";
            KVSPSAJobBudgetLine."PSP Line No." := PSPLine."Line No.";
            KVSPSAJobBudgetLine.Validate(Type, Imp.Budgetart);
            KVSPSAJobBudgetLine.HISSetCurrentFieldNo(KVSPSAJobBudgetLine.FieldNo("No."));
            KVSPSAJobBudgetLine.Validate("No.", Imp.Budgetzeile);
            KVSPSAJobBudgetLine."Line No." := GetNextBudgetLineNo();
            KVSPSAJobBudgetLine.Insert(true);
            KVSPSAJobBudgetLine.Validate("Work Package Code", PSPLine."No.");
            if Imp.Startdatum = 0D then
                KVSPSAJobBudgetLine."Starting Date" := WorkDate()
            else
                KVSPSAJobBudgetLine."Starting Date" := Imp.Startdatum;

            KVSPSAJobBudgetLine.Description := CopyStr(Imp.Beschreibung, 1, MaxStrLen(KVSPSAJobBudgetLine.Description));
            KVSPSAJobBudgetLine.Validate("HISBudget Calculation", WorkPackage."HISDiffer. Budget Calculation");

            KVSPSAJobBudgetLine.Validate("Job No.");
            KVSPSAJobBudgetLine.Validate("Unit Cost (LCY)", Round(Imp.Einstandspreis, 0.01));
            KVSPSAJobBudgetLine.Modify();
        end;

        if PSPLine."No." <> 'ERLÖSE' then begin
            KVSPSAJobBudgetEntry.Reset();
            KVSPSAJobBudgetEntry.FindLast();
            NextBudgetEntryNo := KVSPSAJobBudgetEntry."Entry No." + 1;
            KVSPSAJobBudgetEntry.Init();
            KVSPSAJobBudgetEntry."Entry No." := NextBudgetEntryNo;

            KVSPSAJobBudgetEntry."Job No." := KVSPSAJobBudgetLine."Job No.";
            KVSPSAJobBudgetEntry.Validate("Work Package Code", KVSPSAJobBudgetLine."Work Package Code");
            KVSPSAJobBudgetEntry.Type := KVSPSAJobBudgetLine.Type;
            KVSPSAJobBudgetEntry."No." := KVSPSAJobBudgetLine."No.";
            KVSPSAJobBudgetEntry."Job Budget Name" := KVSPSAJobBudgetLine."Job Budget Name";
            KVSPSAJobBudgetEntry."Version No." := KVSPSAJobBudgetLine."Version No.";
            KVSPSAJobBudgetEntry."PSP Line No." := PSPLine."Line No.";
            KVSPSAJobBudgetEntry."Line No." := KVSPSAJobBudgetLine."Line No.";
            KVSPSAJobBudgetEntry.Insert(true);
            KVSPSAJobBudgetEntry.Validate("Job No.");
            KVSPSAJobBudgetEntry.Validate(Quantity, Imp.Menge);
            KVSPSAJobBudgetEntry.Validate("Total Cost (LCY)", Round(Imp.Einstandsbetrag, 0.01));

            if PSPLine."Unit of Measure Code" = 'STD' then
                KVSPSAJobBudgetEntry.Validate(Quantity, Round(KVSPSAJobBudgetEntry.Quantity, 1));
            //if Imp.Einstandsbetrag <> 0 then
            //    KVSPSAJobBudgetEntry.Validate("Total Cost (LCY)", Round(Imp.Einstandsbetrag / Imp.Menge, 0.01));
            KVSPSAJobBudgetEntry.Modify(true);
            if Imp.Einstandsbetrag <> 0 then
                KVSPSAJobBudgetLine.Validate("Direct Unit Cost (LCY)", Round((Imp.Einstandsbetrag / Imp.Menge), 0.01));
            KVSPSAJobBudgetLine.Modify(true);
            if (KVSPSAJobBudgetLine.Type = KVSPSAJobBudgetLine.Type::"Group (Resource)") then
                if ResourceGroup.Get(KVSPSAJobBudgetLine."No.") then begin
                    PriceListLine.SetRange("Asset Type", Enum::"Price Asset Type"::"Resource Group");
                    PriceListLine.SetRange("Asset No.", ResourceGroup."No.");
                    PriceListLine.SetFilter("Starting Date", '<=%1|%2', KVSPSAJobBudgetLine."Starting Date", 0D);
                    PriceListLine.SetFilter("Ending Date", '>=%1|%2', KVSPSAJobBudgetLine."Starting Date", 0D);

                    if PriceListLine.FindLast() then begin
                        KVSPSAJobBudgetEntry.Validate("Total Cost (LCY)", PriceListLine."Direct Unit Cost");
                        KVSPSAJobBudgetEntry.Modify();
                        KVSPSAJobBudgetLine.Validate("Direct Unit Cost (LCY)", PriceListLine."Direct Unit Cost");
                        KVSPSAJobBudgetLine.Modify(true);
                        KVSPSAJobBudgetLine.UpdateDirectUnitCost(0); // Test
                        KVSPSAJobBudgetLine.UpdateUnitCost();        // Test
                    end;
                end;
        end;
    end;

    local procedure CheckBudgetLine(var MyImp: Record "HISK-NAV Import PSP");
    var
        GLAccount: Record "G/L Account";
        Resource: Record Resource;
        ResourceGrp: Record "Resource Group";
        Item: Record Item;
        AskDeletion: Boolean;
    begin
        if MyImp.FindSet(true) then
            repeat
                Case MyImp.Budgetart of
                    MyImp.Budgetart::"G/L Account":
                        if not GLAccount.Get(MyImp.Budgetzeile) then
                            AskDeletion := true;
                    MyImp.Budgetart::"Group (Resource)":
                        if not ResourceGrp.Get(MyImp.Budgetzeile) then
                            AskDeletion := true;
                    MyImp.Budgetart::"Resource":
                        if not Resource.Get(MyImp.Budgetzeile) then
                            if not ResourceGrp.Get(MyImp.Budgetzeile) then
                                AskDeletion := true
                            else begin
                                MyImp.Budgetart := MyImp.Budgetart::"Group (Resource)";
                                MyImp.Modify();
                            end;

                    MyImp.Budgetart::Item:
                        if not Item.Get(MyImp.Budgetzeile) then
                            AskDeletion := true;
                End;
                if AskDeletion then
                    if Confirm('Code for Budget Line %1 %2 does not exist. Do you want to delete it?', true, MyImp.Budgetart, MyImp.Budgetzeile) then
                        MyImp.Mark(true);
                AskDeletion := false;
            until MyImp.Next() = 0;
        MyImp.MarkedOnly(true);
        MyImp.DeleteAll();
        MyImp.MarkedOnly(false);
    end;

    local procedure InsertPSPLine(Projektnummer: Code[20])
    begin
        PSPLine.Init();
        PSPLine.Validate("Job No.", Projektnummer);
        PSPLine."Job Budget Name" := 'PROJEKT';
        PSPLine."Version No." := NextVersionNo;
        PSPLine."Line No." := NextPSPLineNo;
        NextPSPLineNo += 10000;
        PSPLine.Type := PSPLine.Type::"Work Package";
        PSPLine.Validate("No.", Imp.Arbeitspaketcode);
        /*
        if WorkPackage."HISHierarchy 2" <> '' then
            // PSPLine."Position No." := Imp.Sorting + '.' + Format(NextPSPPosNo)
            PSPLine."Position No." := StrSubstNo('%1.%2.%3', Imp."Parent Sorting", Imp.Sorting, NextPSPPosNo)
        else
            PSPLine."Position No." := Imp."Parent Sorting" + '.' + Format(NextPSPPosNo);
        */
        PSPLine."Position No." := Imp."Position No.";
        PSPLine."Description 2" := CopyStr(Imp.Beschreibung, 1, MaxStrLen(PSPLine."Description 2"));
        PSPLine.Description := WorkPackage.Description;
        PSPLine."Starting Date" := Job."Starting Date";
        if PSPLine."Starting Date" = 0D then
            PSPLine."Starting Date" := WorkDate();
        if WorkPackage.BudgetCalculation = true then
            PSPLine.Validate("Budget calculation", true);
        PSPLine.Validate("HISDiffer. Budget Calculation", WorkPackage."HISDiffer. Budget Calculation");

        if Job.Status = Enum::"Job Status"::Quote then
            PSPLine.Validate(PSPStatus, PSPLine.PSPStatus::Quote);
        if Job.Status = Job.Status::Open then
            PSPLine.Validate(PSPStatus, PSPLine.PSPStatus::Open);
        if PSPLine."Unit of Measure Code" = 'STD' then
            PSPLine.Validate(Quantity, Round(PSPLine.Quantity, 1));
        PSPLine.Indentation := CurrLevel + 1;
        PSPLine.Insert(true);
        //NextPSPPosNo += 1;
    end;

    local procedure InsertPSPSumBegin(pLevel: Integer)
    begin
        CurrLevel += 1;
        PSPLine.Init();
        PSPLine.Validate("Job No.", Imp.Projektnummer);
        PSPLine."Job Budget Name" := 'PROJEKT';
        PSPLine."Version No." := NextVersionNo;
        PSPLine."Line No." := NextPSPLineNo;
        NextPSPLineNo += 10000;
        PSPLine.Type := PSPLine.Type::"Begin-Total";
        if pLevel = 1 then begin
            PSPLine."Position No." := Imp."Parent Sorting";
            PSPLine.Description := Imp."Hierarchy1 Description";
            DescrEndSum1 := PSPLine.Description;
        end else begin
            PSPLine."Position No." := Imp.Sorting;
            PSPLine.Description := CopyStr(Imp."Hierarchy2 Description", 1, MaxStrLen(PSPLine.Description));
            DescrEndSum2 := PSPLine.Description;
        end;
        PSPLine.Indentation := pLevel;

        //if job.Status in [Job.Status::Open, Job.Status::Quote] then
        //    PSPLine.Validate("Job Status", Job.Status);
        if Job.Status = Enum::"Job Status"::Quote then
            PSPLine.Validate(PSPStatus, PSPLine.PSPStatus::Quote);
        if Job.Status = Job.Status::Open then
            PSPLine.Validate(PSPStatus, PSPLine.PSPStatus::Open);

        PSPLine.Insert(true);
        //NextPSPPosNo := 1;
    end;

    local procedure InsertPSPSumEnd(pLevel: Integer)
    begin
        CurrLevel -= 1;

        PSPLine.Init();
        PSPLine.Validate("Job No.", Imp.Projektnummer);
        PSPLine."Job Budget Name" := 'PROJEKT';
        PSPLine."Version No." := NextVersionNo;
        PSPLine."Line No." := NextPSPLineNo;
        NextPSPLineNo += 10000;
        PSPLine.Type := PSPLine.Type::"End-Total";
        if pLevel = 1 then
            PSPLine.Description := CopyStr('Summe ' + DescrEndSum1, 1, 100)
        else
            PSPLine.Description := CopyStr('Summe ' + DescrEndSum2, 1, 100);
        PSPLine.Indentation := pLevel;
        /*
        if Job.Status = Job.Status::Quote then
            PSPLine.Validate("Job Status", PSPLine."Job Status"::Quote);
        if Job.Status = Job.Status::Open then
            PSPLine.Validate("Job Status", PSPLine."Job Status"::Open);
         */
        if Job.Status = Enum::"Job Status"::Quote then
            PSPLine.Validate(PSPStatus, PSPLine.PSPStatus::Quote);
        if Job.Status = Job.Status::Open then
            PSPLine.Validate(PSPStatus, PSPLine.PSPStatus::Open);
        PSPLine.Insert(true);
    end;

    local procedure PSPLineExists(JobNo: Code[20]; WorkPackageCode: Code[20]): Boolean
    begin
        PSPLine.SetRange("Job No.", JobNo);
        PSPLine.SetRange(Type, PSPLine.Type::"Work Package");
        PSPLine.SetRange("No.", WorkPackageCode);
        PSPLine.SetRange("Version No.", NextVersionNo);
        exit(PSPLine.FindFirst());
    end;

    local procedure SortImport()
    var
        WorkPackageLoc: Record "KVSPSAWork Package";
        //CurrParentSort: Code[10];
        //CurrSort: Code[10];
        CurrWorkPackage: Code[20];
        PosStr: Code[20];
        PosPos: Integer;
        OldH1: Integer;
        OldH2: Integer;
    begin
        // Delete unwanted Lines
        Imp.SetRange(Menge, 0);
        Imp.SetRange(Einstandsbetrag, 0);
        Imp.SetFilter(Arbeitspaketcode, '<>ERLÖSE*');
        Imp.DeleteAll();

        // Get Information from Work Packages
        Imp.Reset();
        Imp.SetCurrentKey(IntSortH1, IntSortH2, Arbeitspaketcode);
        Imp.SetFilter(Arbeitspaketcode, '<>%1&<>%2', '', '~');
        CheckBudgetLine(Imp);
        Imp.Reset();
        Imp.SetCurrentKey(Arbeitspaketcode, Budgetzeile);
        Imp.SetFilter(Arbeitspaketcode, '<>%1&<>%2', '', '~');

        if Imp.FindSet(true) then
            repeat
                if not Evaluate(Imp.DecSort, Imp."LV-Nr.") then
                    Imp.DecSort := 1000;
                if not WorkPackageLoc.Get(Imp.Arbeitspaketcode) then
                    Imp."Parent Sorting" := 'WP MISS'
                else
                    if StrPos(WorkPackageLoc."HISHierarchy 1", ' ') <> 0 then begin
#pragma warning disable AA0139
                        Imp."Hierarchy1 Description" := CopyStr(WorkPackageLoc."HISHierarchy 1", StrPos(WorkPackageLoc."HISHierarchy 1", ' ') + 1);
                        Imp."Parent Sorting" := CopyStr(WorkPackageLoc."HISHierarchy 1", 1, StrPos(WorkPackageLoc."HISHierarchy 1", ' ') - 1);
#pragma warning restore
                        Evaluate(Imp.IntSortH1, Imp."Parent Sorting");

                        if StrPos(WorkPackageLoc."HISHierarchy 2", ' ') <> 0 then begin
#pragma warning disable AA0139
                            Imp.Sorting := CopyStr(WorkPackageLoc."HISHierarchy 2", 1, StrPos(WorkPackageLoc."HISHierarchy 2", ' ') - 1);
                            Imp."Hierarchy2 Description" := CopyStr(WorkPackageLoc."HISHierarchy 2", StrPos(WorkPackageLoc."HISHierarchy 2", ' ') + 1);
#pragma warning restore
                            Imp.Indentation := 2;
                            Evaluate(Imp.IntSortH2, GetSubH2(Imp.Sorting));
                        end else begin
                            Imp.Indentation := 1;
                            Imp.IntSortH2 := 0;
                        end;
                    end;

                Imp.Modify();
            until Imp.Next() = 0;
        // Set Position Number
        Imp.Reset();
        Imp.SetCurrentKey(IntSortH1, IntSortH2, Arbeitspaketcode);
        Imp.SetFilter(Arbeitspaketcode, '<>%1&<>%2', '', '~');
        Imp.SetFilter(DecSort, '<100');
        Imp.SetFilter(IntSortH1, '>0');
        Imp.FindFirst();
        CurrWorkPackage := Imp.Arbeitspaketcode;
        OldH1 := Imp.IntSortH1;
        OldH2 := Imp.IntSortH2;
        PosPos := 1;
        if imp.FindSet(true) then
            repeat
                // 1. Arbeitspaket ändert sich, sonst nichts : Pos +1
                // 2. Hierarchie 1 ändert sich, Pos auf 1
                // 3. Hierarchie 2 ändert sich, Pos +1
                if (CurrWorkPackage <> Imp.Arbeitspaketcode)
                or (OldH1 <> Imp.IntSortH1)
                or (OldH2 <> Imp.IntSortH2) then
                    if (OldH1 = Imp.IntSortH1) and (OldH2 = Imp.IntSortH2) then
                        PosPos += 1
                    else
                        PosPos := 1;


                OldH1 := Imp.IntSortH1;
                OldH2 := Imp.IntSortH2;

                CurrWorkPackage := Imp.Arbeitspaketcode;
                PosStr := StrSubstNo('%1.', Imp.IntSortH1);
                if Imp.IntSortH2 <> 0 then
                    PosStr := StrSubstNo('%1%2.', PosStr, Imp.IntSortH2);

                PosStr := StrSubstNo('%1%2', PosStr, PosPos);
                Imp.IntSortH3 := PosPos;
                Imp."Position No." := CopyStr(PosStr, 1, MaxStrLen(Imp."Position No."));
                Imp.Modify();
            until Imp.Next() = 0;


        // Old
        /*
        Imp.Reset();
        Imp.SetCurrentKey(Arbeitspaketcode, Budgetzeile);
        Imp.SetFilter(Arbeitspaketcode, '<>%1&<>%2', '', '~');
        CurrParentSort := '';
        CurrWorkPackage := '';
        if Imp.FindSet(true) then
            repeat
                if not Evaluate(Imp.DecSort, Imp."LV-Nr.") then
                    Imp.DecSort := 1000;
                if WorkPackageLoc.Get(Imp.Arbeitspaketcode) then
                    if WorkPackageLoc."HISHierarchy 1" <> '' then begin
#pragma warning disable AA0139
                        if CurrWorkPackage <> WorkPackageLoc.Code then
                            PosPos += 1
                        else
                            PosPos += 1;
                        if StrPos(WorkPackageLoc."HISHierarchy 1", ' ') <> 0 then begin
                            Imp."Hierarchy1 Description" := CopyStr(WorkPackageLoc."HISHierarchy 1", StrPos(WorkPackageLoc."HISHierarchy 1", ' ') + 1);
                            Imp."Parent Sorting" := CopyStr(WorkPackageLoc."HISHierarchy 1", 1, StrPos(WorkPackageLoc."HISHierarchy 1", ' ') - 1);
                            Evaluate(Imp.IntSortH1, Imp."Parent Sorting");
                            if CurrParentSort <> Imp."Parent Sorting" then
                                CurrSort := '';
                            CurrParentSort := Imp."Parent Sorting";

                            if StrPos(WorkPackageLoc."HISHierarchy 2", ' ') <> 0 then begin
                                Imp.Sorting := CopyStr(WorkPackageLoc."HISHierarchy 2", 1, StrPos(WorkPackageLoc."HISHierarchy 2", ' ') - 1);
                                Imp."Hierarchy2 Description" := CopyStr(WorkPackageLoc."HISHierarchy 2", StrPos(WorkPackageLoc."HISHierarchy 2", ' ') + 1);
                                Imp.Indentation := 2;
                                Imp."Position No." := StrSubstNo('%1.%2.%3', Imp."Parent Sorting", Imp.Sorting, PosPos);
                                Evaluate(Imp.IntSortH2, GetSubH2(Imp.Sorting));
                            end else begin
                                Imp."Position No." := Imp."Parent Sorting" + '.' + Format(PosPos);
                                Imp.Indentation := 1;
                                Imp.IntSortH2 := 0;
                            end;
                        end;
#pragma warning restore
                        if CurrSort = '' then
                            Imp.Sorting := '1'
                        else
                            Imp.Sorting := IncStr(CurrSort);
                        CurrSort := Imp.Sorting;

                    end;
                CurrWorkPackage := Imp.Arbeitspaketcode;
                Imp.Modify();
            until Imp.Next() = 0;
            */
    end;

    local procedure GetSubH2(H2: Code[10]): Code[10]
    begin
        exit(CopyStr(H2, StrLen(H2), 1))
    end;
}
