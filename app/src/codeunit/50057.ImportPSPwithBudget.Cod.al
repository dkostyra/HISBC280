codeunit 50057 "HISImport PSP with Budget"
{
    trigger OnRun()
    begin
        DoImport := false;
        SortImport();
        Commit();
        ImpSheet.LookupMode(true);
        IF ImpSheet.RunModal() = Action::LookupOK then
            DoImport := true;

        IF NOT DoImport THEN begin
            Imp.DeleteAll();
            Commit();
            Error(ErrCancelLabel);
        end;
        f.Open(PspProcessingLabel);
        SortImport();
        NextPSPLineNo := 10000;
        Imp.Reset();
        Imp.SetCurrentKey(IntSortH1, IntSortH2);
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
            PSPHeader.Validate(Active, true);
            PSPHeader.Modify();
            CurrAPCode := Imp."Hierarchy1 Description";
            CurrH1 := Imp.IntSortH1;
            CurrH2 := Imp.IntSortH2;
            NextPSPPosNo := 1;
            if CurrH1 <> 0 then
                InsertPSPSumBegin(1);
            if CurrH2 <> 0 then
                InsertPSPSumBegin(2);

            repeat
                f.Update(1, StrSubstNo('%1..%2', CurrH1, CurrH2));
                if not WorkPackage.Get(Imp.Arbeitspaketcode) then
                    Message(WorkPackageNotFoundLabel, Imp.Arbeitspaketcode);
                NewAPCode := Imp."Hierarchy1 Description";
                NewH1 := Imp.IntSortH1;
                NewH2 := Imp.IntSortH2;
                IF (NewH1 <> CurrH1) AND (NewH2 <> CurrH2) THEN BEGIN
                    InsertPSPSumEnd(CurrLevel);
                    IF CurrLevel > 0 THEN
                        InsertPSPSumEnd(CurrLevel);
                    InsertPSPSumBegin(1);
                    IF NewH2 <> 0 THEN
                        InsertPSPSumBegin(2);
                END ELSE
                    IF (NewH1 = CurrH1) AND (NewH2 <> CurrH2) THEN BEGIN
                        InsertPSPSumEnd(2);
                        InsertPSPSumBegin(2);
                    END ELSE
                        IF (NewH1 <> CurrH1) AND (NewH2 = CurrH2) THEN BEGIN
                            InsertPSPSumEnd(CurrLevel);
                            IF CurrLevel > 0 THEN
                                InsertPSPSumEnd(CurrLevel);
                            InsertPSPSumBegin(1);
                            IF NewH2 <> 0 THEN
                                InsertPSPSumBegin(2);
                        END;
                CurrH1 := NewH1;
                CurrH2 := NewH2;
                if not PSPLineExists(Imp.Projektnummer, Imp.Arbeitspaketcode) then
                    InsertPSPLine(Imp.Projektnummer, Imp.Arbeitspaketcode);
                InsertBudgetLine();
                PSPLine.CalcFields(
                  "Total Cost (Budget LCY)", "Total Price (Budget LCY)", "Budget Line Disc. Amount (LCY)",
                  "Total Price Budget (ICY)", "Budget Line Disc. Amount (ICY)");
                PSPLine.BudgetIntoPSPLine(
                  PSPLine."Total Cost (Budget LCY)", PSPLine."Total Price (Budget LCY)", PSPLine."Budget Line Disc. Amount (LCY)",
                  PSPLine."Total Price Budget (ICY)", PSPLine."Budget Line Disc. Amount (ICY)");
            until Imp.Next() = 0;
            if CurrH2 <> 0 then
                InsertPSPSumEnd(2);
            InsertPSPSumEnd(1);
            f.Close();
            Commit();
            Numbering.FillTotallingAndPositionNumberingForPSPHeader(PSPHeader, true);
            PSPHeader.KVSPSACalculatePrecursor();
            Job."KVSPSAActive Version No." := NextVersionNo;
            Job.Modify();
            Commit();
        end;
        Imp.Reset;
        Imp.DeleteAll();
    end;

    var
        Imp: Record "HISK-NAV Import PSP";
        Job: Record Job;
        PSPHeader: Record KVSPSAJobPSPHeader;
        PSPLine: Record KVSPSAJobPSPLine;
        WorkPackage: Record "KVSPSAWork Package";
        DifferBudget: Boolean;
        CurrH1: Integer;
        CurrH2: Integer;
        NewH1: Integer;
        NewH2: Integer;
        NextVersionNo: Code[20];
        CurrLevel: Integer;
        NextBudgetEntryLineNo: Integer;
        NextBudgetEntryNo: Integer;
        NextPSPLineNo: Integer;
        NextPSPPosNo: Integer;
        CurrAPCode: Text[50];
        DescrEndSum1: Text[50];
        DescrEndSum2: Text[50];
        NewAPCode: Text[50];
        DoImport: Boolean;
        ImpSheet: Page "K-NAV PSP Import Sheet";
        ErrCancelLabel: Label 'Import cancelled by user';
        PspProcessingLabel: Label 'Creating PSP #####1';
        WorkPackageNotFoundLabel: Label 'Workpackage %1 not found';
        f: Dialog;
        subtotals: Codeunit "KVSPSAGeneral Functions PSA";
        Numbering: Codeunit KVSPSATotallingPosNumberingMgt;


    local procedure GetBudgetLineType(): Enum KVSPSAJobBudgetLineType
    var
        Item: Record Item;
        BudgetLine: Record "KVSPSA Job Budget Line";
        Resource: Record Resource;
        ResourceGroup: Record "Resource Group";
    begin
        if ResourceGroup.Get(Imp.Budgetzeile) then
            exit(BudgetLine.Type::"Group (Resource)");
        if Resource.Get(Imp.Budgetzeile) then
            exit(BudgetLine.Type::Resource);
        if Item.Get(Imp.Budgetzeile) then
            exit(BudgetLine.Type::Item);
        exit(BudgetLine.Type::"G/L Account");
    end;

    local procedure GetHierarchy(pWP: Code[20]; var pH1: Code[20]; var pH1Name: Text[50]; var pH2: Code[20]; var pH2Name: Text[50])
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        if pWP = '' then
            exit;

        WorkPackage.Get(pWP);
        if WorkPackage."HISHierarchy 1" <> '' then begin
            if StrPos(WorkPackage."HISHierarchy 1", ' ') <> 0 then begin
                pH1 := CopyStr(WorkPackage."HISHierarchy 1", 1, StrPos(WorkPackage."HISHierarchy 1", ' ') - 1);
                pH1Name := CopyStr(WorkPackage."HISHierarchy 1", StrPos(WorkPackage."HISHierarchy 1", ' ') + 1);
            end;
            if StrPos(WorkPackage."HISHierarchy 2", ' ') <> 0 then begin
                pH2 := CopyStr(WorkPackage."HISHierarchy 2", 1, StrPos(WorkPackage."HISHierarchy 2", ' ') - 1);
                pH2Name := CopyStr(WorkPackage."HISHierarchy 2", StrPos(WorkPackage."HISHierarchy 2", ' ') + 1);
            end;
        end;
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
#pragma warning disable AL0432 
        ResourceCost: Record "Resource Cost"; // NewPriceLogic
#pragma warning restore AL0432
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
            IF (Imp.Nachtragsnummer <> '0') AND (Imp.Nachtragsnummer <> '') THEN
                KVSPSAJobBudgetLine.SETRANGE("HISSupplement Number", Imp.Nachtragsnummer);
            if not KVSPSAJobBudgetLine.FindFirst() then begin
                KVSPSAJobBudgetLine.Init();
                KVSPSAJobBudgetLine.Validate("Job No.", Imp.Projektnummer);
                KVSPSAJobBudgetLine."Job Budget Name" := PSPLine."Job Budget Name";
                KVSPSAJobBudgetLine."Version No." := PSPHeader."Version No.";
                KVSPSAJobBudgetLine."PSP Line No." := PSPLine."Line No.";
                KVSPSAJobBudgetLine.Validate(Type, Imp.Budgetart);
                KVSPSAJobBudgetLine.Validate("No.", Imp.Budgetzeile);
                KVSPSAJobBudgetLine."Line No." := GetNextBudgetLineNo();
                IF (Imp.Nachtragsnummer <> '0') AND (Imp.Nachtragsnummer <> '') THEN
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
            PSPLine.Validate("Unit Price (LCY)", PSPLine."Unit Price (LCY)" + Imp."Verkaufsbetrag adjust");
            PSPLine.Validate(Quantity, 1);
            PSPLine.Modify();

        end else begin
            // Budget Line for <> Erlöse
            KVSPSAJobBudgetLine.Init();
            KVSPSAJobBudgetLine."Job No." := Imp.Projektnummer;
            KVSPSAJobBudgetLine."Job Budget Name" := PSPLine."Job Budget Name";
            KVSPSAJobBudgetLine."Version No." := PSPHeader."Version No.";
            KVSPSAJobBudgetLine."PSP Line No." := PSPLine."Line No.";
            KVSPSAJobBudgetLine.Validate(Type, Imp.Budgetart);
            //KVSPSAJobBudgetLine.SetCurrentFieldNo(BudgetLine.FieldNo("No."));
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
        //


        if PSPLine."No." <> 'ERLÖSE' then begin
            KVSPSAJobBudgetEntry.Reset();
            KVSPSAJobBudgetEntry.FindLast();
            NextBudgetEntryNo := KVSPSAJobBudgetEntry."Entry No." + 1;
            KVSPSAJobBudgetEntry.Init();
            KVSPSAJobBudgetEntry."Entry No." := NextBudgetEntryNo;
            NextBudgetEntryLineNo += 10000;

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
            KVSPSAJobBudgetEntry.Validate("Total Cost (LCY)", ROUND(Imp.Einstandspreis, 0.01));

            KVSPSAJobBudgetEntry.Validate(Quantity, Imp.Menge);
            if PSPLine."Unit of Measure Code" = 'STD' then
                KVSPSAJobBudgetEntry.Validate(Quantity, Round(KVSPSAJobBudgetEntry.Quantity, 1));
            KVSPSAJobBudgetEntry.Validate("Total Cost (LCY)", Round(Imp.Einstandspreis, 0.01));
            KVSPSAJobBudgetEntry.Modify(true);
            KVSPSAJobBudgetLine.Validate("Unit Cost (LCY)", Round(Imp.Einstandspreis));
            //KVSPSAJobBudgetLine.Modify(true);
            if (KVSPSAJobBudgetLine.Type = KVSPSAJobBudgetLine.Type::"Group (Resource)") and
               (Imp."Std_Nr." = 0) then begin
                if ResourceGroup.Get(KVSPSAJobBudgetLine."No.") then begin
                    ResourceCost.SetRange(Type, ResourceCost.Type::"Group(Resource)");
                    ResourceCost.SetRange(Code, ResourceGroup."No.");
                    if ResourceCost.FindLast() then begin
                        KVSPSAJobBudgetEntry.Validate("Total Cost (LCY)", ResourceCost."Direct Unit Cost");
                        KVSPSAJobBudgetEntry.Modify;
                        KVSPSAJobBudgetLine.Validate("Direct Unit Cost (LCY)", ResourceCost."Direct Unit Cost");
                        KVSPSAJobBudgetLine.Modify(true);
                    end;
                end;
            end;
        end;
    end;

    local procedure InsertPSPLine(Projektnummer: Code[10]; Arbeitspaketcode: Code[20])
    begin
        PSPLine.Init();
        PSPLine.Validate("Job No.", Projektnummer);
        PSPLine."Job Budget Name" := 'PROJEKT';
        PSPLine."Version No." := NextVersionNo;
        PSPLine."Line No." := NextPSPLineNo;
        NextPSPLineNo += 10000;
        PSPLine.Type := PSPLine.Type::"Work Package";
        PSPLine.Validate("No.", Imp.Arbeitspaketcode);
        if WorkPackage."HISHierarchy 2" <> '' then
            PSPLine."Position No." := Imp.Sorting + '.' + Format(NextPSPPosNo)
        else
            PSPLine."Position No." := Imp."Parent Sorting" + '.' + Format(NextPSPPosNo);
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
        NextBudgetEntryLineNo := 10000;
        NextPSPPosNo += 1;
    end;

    local procedure InsertPSPSumBegin(pType: Integer)
    begin
        CurrLevel := pType;
        PSPLine.Init();
        PSPLine.Validate("Job No.", Imp.Projektnummer);
        PSPLine."Job Budget Name" := 'PROJEKT';
        PSPLine."Version No." := NextVersionNo;
        PSPLine."Line No." := NextPSPLineNo;
        NextPSPLineNo += 10000;
        PSPLine.Type := PSPLine.Type::"Begin-Total";
        if pType = 1 then begin
            PSPLine."Position No." := Imp."Parent Sorting";
            PSPLine.Description := Imp."Hierarchy1 Description";
            DescrEndSum1 := PSPLine.Description;
        end else begin
            PSPLine."Position No." := Imp.Sorting;
            PSPLine.Description := CopyStr(Imp."Hierarchy2 Description", 1, MaxStrLen(PSPLine.Description));
            DescrEndSum2 := PSPLine.Description;
        end;
        PSPLine.Indentation := pType;
        if Job.Status = job.status::Quote then
            PSPLine.validate("Job Status", pspline."Job Status"::Quote);
        if job.Status = job.STatus::Open then
            PSPLine.Validate("Job Status", PSPLine."Job Status"::Open);
        PSPLine.Insert(true);
        NextPSPPosNo := 1;

        DifferBudget := false;
        if (StrPos(PSPLine.Description, 'AT-FT') <> 0) or
          (StrPos(PSPLine.Description, 'AT-RBG') <> 0) then
            if pType = 2 then
                DifferBudget := true;
    end;

    local procedure InsertPSPSumEnd(pType: Integer)
    begin
        PSPLine.Init();
        PSPLine.Validate("Job No.", Imp.Projektnummer);
        PSPLine."Job Budget Name" := 'PROJEKT';
        PSPLine."Version No." := NextVersionNo;
        PSPLine."Line No." := NextPSPLineNo;
        NextPSPLineNo += 10000;
        PSPLine.Type := PSPLine.Type::"End-Total";
        if pType = 1 then
            PSPLine.Description := 'Summe ' + DescrEndSum1
        else
            PSPLine.Description := 'Summe ' + DescrEndSum2;
        PSPLine.Indentation := pType;
        if Job.Status = job.status::Quote then
            PSPLine.validate("Job Status", pspline."Job Status"::Quote);
        if job.Status = job.STatus::Open then
            PSPLine.Validate("Job Status", PSPLine."Job Status"::Open);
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
        WorkPackage: Record "KVSPSAWork Package";
        CurrParentSort: Code[10];
        CurrSort: Code[10];
    begin
        Imp.SetCurrentKey(Arbeitspaketcode, Budgetzeile);
        Imp.SetFilter(Arbeitspaketcode, '<>%1&<>%2', '', '~');
        if Imp.FindSet(true) then
            repeat
                if not Evaluate(Imp.DecSort, Imp."LV-Nr.") then
                    Imp.DecSort := 1000;
                if WorkPackage.Get(Imp.Arbeitspaketcode) then
                    if WorkPackage."HISHierarchy 1" <> '' then begin
                        if StrPos(WorkPackage."HISHierarchy 1", ' ') <> 0 then begin
                            Imp."Hierarchy1 Description" := CopyStr(WorkPackage."HISHierarchy 1", StrPos(WorkPackage."HISHierarchy 1", ' ') + 1);
                            Imp."Parent Sorting" := CopyStr(WorkPackage."HISHierarchy 1", 1, StrPos(WorkPackage."HISHierarchy 1", ' ') - 1);
                            if CurrParentSort <> Imp."Parent Sorting" then
                                CurrSort := '';
                            CurrParentSort := Imp."Parent Sorting";
                        end;

                        if StrPos(WorkPackage."HISHierarchy 2", ' ') <> 0 then begin
                            Imp.Sorting := CopyStr(WorkPackage."HISHierarchy 2", 1, StrPos(WorkPackage."HISHierarchy 2", ' ') - 1);
                            Imp."Hierarchy2 Description" := CopyStr(WorkPackage."HISHierarchy 2", StrPos(WorkPackage."HISHierarchy 2", ' ') + 1);
                        end else
                            if CurrSort = '' then
                                Imp.Sorting := '1'
                            else
                                Imp.Sorting := IncStr(CurrSort);
                        CurrSort := Imp.Sorting;
                        Imp.Modify();
                    end;
            until Imp.Next() = 0;
    end;
}
