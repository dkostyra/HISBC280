codeunit 50153 ImportPSPShortCalculation
{
    var
        Imp: Record "HISK-NAV Import PSP";
        Job: Record Job;
        PSPHeader: Record KVSPSAJobPSPHeader;
        PSPLine: Record KVSPSAJobPSPLine;
        WorkPackage: Record "KVSPSAWork Package";
        KVSPSATotallingPosNumberingMgt: Codeunit KVSPSATotallingPosNumberingMgt;
        ImpSheet: Page "K-NAV PSP Import Sheet";
        DoImport: Boolean;
        InsertNewPSPLine: Boolean;
        NewPosNo: Code[20];
        NextVersionNo: Code[20];
        f: Dialog;
        CurrH1: Integer;
        CurrH2: Integer;
        NewH1: Integer;
        NewH2: Integer;
        NewIndentation: Integer;
        NewLineNo: Integer;
        CurrAPCode: Text[50];
        NewAPCode: Text[50];

    trigger OnRun()
    var

    begin
        DoImport := false;
        SortImport();
        Commit();
        ImpSheet.LookupMode(true);
        if ImpSheet.RunModal() = Action::LookupOK then
            DoImport := true;

        if not DoImport then begin
            Imp.DeleteAll();
            Error('Abbruch durch Benutzer');
        end;
        f.Open('PSP wird verarbeitet #####1');
        SortImport();

        Imp.Reset();
        Imp.SetCurrentKey(IntSortH1, IntSortH2);
        Imp.SetFilter(Arbeitspaketcode, '<>%1&<>%2', '', '~');
        Imp.SetFilter(DecSort, '<100');
        Imp.SetFilter(IntSortH1, '>0');
        Imp.FindFirst();
        Job.Get(Imp.Projektnummer);
        Job.CalcFields("KVSPSAActive Version No.");
        NextVersionNo := Job."KVSPSAActive Version No.";
        PSPHeader.SetRange("Job No.", Imp.Projektnummer);
        PSPHeader.SetRange("Job Budget Name", 'PROJEKT');
        if not PSPHeader.FindLast() then
            Error('No PSP-Header found for Job %1', Job."No.");
        CheckNachtrag(Imp, PSPHeader);

        if Imp.FindSet() then begin
            CurrAPCode := Imp."Hierarchy1 Description";
            CurrH1 := Imp.IntSortH1;
            CurrH2 := Imp.IntSortH2;
            repeat
                GetPositionForPSPLine(Imp, PSPHeader);
                f.Update(1, StrSubstNo('%1.%2', CurrH1, CurrH2));
                if not WorkPackage.Get(Imp.Arbeitspaketcode) then
                    Message('Arbeitspaket %1 nicht gefunden', Imp.Arbeitspaketcode);
                NewAPCode := Imp."Hierarchy1 Description";
                NewH1 := Imp.IntSortH1;
                NewH2 := Imp.IntSortH2;
                CurrH1 := NewH1;
                CurrH2 := NewH2;
                if InsertNewPSPLine then
                    InsertPSPLine(Imp.Projektnummer, Imp.Arbeitspaketcode);
                InsertBudgetLine();
                PSPLine.CalcFields(
                    "Total Cost (Budget LCY)", "Total Price (Budget LCY)", "Budget Line Disc. Amount (LCY)",
                    "Total Price Budget (ICY)", "Budget Line Disc. Amount (ICY)");
                PSPLine.BudgetIntoPSPLine(
                    PSPLine."Total Cost (Budget LCY)", PSPLine."Total Price (Budget LCY)", PSPLine."Budget Line Disc. Amount (LCY)",
                    PSPLine."Total Price Budget (ICY)", PSPLine."Budget Line Disc. Amount (ICY)");
            until Imp.Next() = 0;

            f.Close();

            Commit();
            KVSPSATotallingPosNumberingMgt.FillTotallingAndPositionNumberingForPSPHeader(PSPHeader, true);
            PSPHeader.CalculatePrecursor();
            Job."KVSPSAActive Version No." := NextVersionNo;
            Job.Modify();
            Commit();
        end;
        Imp.Reset();
        Imp.DeleteAll();
    end;



    local procedure InsertPSPLine(Projektnummer: Code[20]; Arbeitspaketcode: Code[20])
    begin
        PSPLine.SetRange("Job No.", Projektnummer);
        PSPLine.SetRange("Job Budget Name", 'PROJEKT');
        PSPLine.SetRange("Version No.", NextVersionNo);
        PSPLine.SetRange("No.", Arbeitspaketcode);
        if PSPLine.FindFirst() then
            exit;

        PSPLine.Reset();
        PSPLine.Init();
        PSPLine.Validate("Job No.", Projektnummer);
        PSPLine."Job Budget Name" := 'PROJEKT';
        PSPLine."Version No." := NextVersionNo;
        PSPLine."Line No." := NewLineNo;

        PSPLine.Type := PSPLine.Type::"Work Package";
        PSPLine.Validate("No.", Imp.Arbeitspaketcode);
        PSPLine."Position No." := NewPosNo;
        PSPLine."Description 2" := CopyStr(Imp.Beschreibung, 1, MaxStrLen(PSPLine."Description 2"));
        PSPLine.Description := WorkPackage.Description;
        PSPLine."Starting Date" := WorkDate();
        PSPLine."HISSupplement Number" := Imp.Nachtragsnummer;
        if WorkPackage.BudgetCalculation then
            PSPLine.Validate("Budget calculation", true);
        PSPLine.Validate("HISDiffer. Budget Calculation", WorkPackage."HISDiffer. Budget Calculation");
        if Job.Status = Job.Status::Quote then
            PSPLine.Validate("Job Status", PSPLine."Job Status"::Quote);
        if Job.Status = Job.Status::Open then
            PSPLine.Validate("Job Status", PSPLine."Job Status"::Open);
        if PSPLine."Unit of Measure Code" = 'STD' then
            PSPLine.Validate(Quantity, Round(PSPLine.Quantity, 1));
        PSPLine.Indentation := NewIndentation;
        PSPLine.Insert(true);
        PSPLine.FillSumLinesForPage();
    end;

    local procedure InsertBudgetLine()
    var
        BudgetEntry: Record "KVSPSA Job Budget Entry";
        BudgetLine: Record "KVSPSA Job Budget Line";
        ResGrp: Record "Resource Group";
        NextBudgetEntryNo: Integer;
        NewPrice: Decimal;
    begin
        if StrPos(PSPLine."No.", 'ERLÖSE') <> 0 then begin
            BudgetLine.Reset();
            BudgetLine.SetRange("Job No.", Imp.Projektnummer);
            BudgetLine.SetRange("Job Budget Name", PSPLine."Job Budget Name");
            BudgetLine.SetRange("Version No.", PSPHeader."Version No.");
            BudgetLine.SetRange("PSP Line No.", PSPLine."Line No.");
            BudgetLine.SetRange("Work Package Code", PSPLine."No.");
            BudgetLine.SetRange(Type, Imp.Budgetart);
            BudgetLine.SetRange("No.", Imp.Budgetzeile);
            if (Imp.Nachtragsnummer <> '0') and (Imp.Nachtragsnummer <> '') then
                BudgetLine.SetRange("HISSupplement Number", Imp.Nachtragsnummer);
            if not BudgetLine.FindFirst() then begin
                BudgetLine.Init();
                BudgetLine.Validate("Job No.", Imp.Projektnummer);
                BudgetLine."Job Budget Name" := PSPLine."Job Budget Name";
                BudgetLine."Version No." := PSPHeader."Version No.";
                BudgetLine."PSP Line No." := PSPLine."Line No.";
                BudgetLine.Validate(Type, Imp.Budgetart);
                BudgetLine.Validate("No.", Imp.Budgetzeile);
                BudgetLine."Line No." := GetNextBudgetLineNo();
                if (Imp.Nachtragsnummer <> '0') and (Imp.Nachtragsnummer <> '') then
                    BudgetLine."HISSupplement Number" := Imp.Nachtragsnummer;
                BudgetLine.Insert(true);
                BudgetLine.Validate("Work Package Code", PSPLine."No.");
                //NextBudgetLineNo += 10000;
                if Imp.Startdatum = 0D then
                    BudgetLine."Starting Date" := WorkDate()
                else
                    BudgetLine."Starting Date" := Imp.Startdatum;

                BudgetLine.Description := CopyStr(Imp.Beschreibung, 1, MaxStrLen(BudgetLine.Description));
                BudgetLine.Validate("HISBudget Calculation", WorkPackage."HISDiffer. Budget Calculation");
                BudgetLine.Modify();
            end;
            PSPLine.Validate("Unit Price (LCY)", PSPLine."Unit Price (LCY)" + Imp."Verkaufsbetrag adjust");
            PSPLine.UpdateSalesPriceFCY();
            PSPLine.Validate("Unit Price (LCY)");
            PSPLine.Validate(Quantity, 1);
            PSPLine.Modify();

        end else begin
            // Budget Line for <> Erlöse
            BudgetLine.Init();
            BudgetLine."Job No." := Imp.Projektnummer;
            BudgetLine."Job Budget Name" := PSPLine."Job Budget Name";
            BudgetLine."Version No." := PSPHeader."Version No.";
            BudgetLine."PSP Line No." := PSPLine."Line No.";
            BudgetLine.Validate(Type, Imp.Budgetart);
            BudgetLine.HISSetCurrentFieldNo(BudgetLine.FIELDNO("No."));
            BudgetLine.Validate("No.", Imp.Budgetzeile);
            BudgetLine."Line No." := GetNextBudgetLineNo();
            BudgetLine."HISSupplement Number" := Imp.Nachtragsnummer;
            BudgetLine.Insert(true);
            BudgetLine.Validate("Work Package Code", PSPLine."No.");
            if Imp.Startdatum = 0D then
                BudgetLine."Starting Date" := WorkDate()
            else
                BudgetLine."Starting Date" := Imp.Startdatum;

            BudgetLine.Description := CopyStr(Imp.Beschreibung, 1, MaxStrLen(BudgetLine.Description));
            BudgetLine.Validate("HISBudget Calculation", WorkPackage."HISDiffer. Budget Calculation");

            BudgetLine.Validate("Job No.");
            BudgetLine.Validate("Unit Cost (LCY)", Round(Imp.Einstandspreis, 0.01));
            BudgetLine.Modify();
        end;

        if StrPos(PSPLine."No.", 'ERLÖSE') = 0 then begin
            BudgetEntry.Reset();
            BudgetEntry.FindLast();
            NextBudgetEntryNo := BudgetEntry."Entry No." + 1;
            BudgetEntry.Init();
            BudgetEntry."Entry No." := NextBudgetEntryNo;


            BudgetEntry."Job No." := BudgetLine."Job No.";
            BudgetEntry.Validate("Work Package Code", BudgetLine."Work Package Code");
            BudgetEntry.Type := BudgetLine.Type;
            BudgetEntry."No." := BudgetLine."No.";
            BudgetEntry."Job Budget Name" := BudgetLine."Job Budget Name";
            BudgetEntry."Version No." := BudgetLine."Version No.";
            BudgetEntry."PSP Line No." := PSPLine."Line No.";
            BudgetEntry."Line No." := BudgetLine."Line No.";
            BudgetEntry.Insert(true);
            BudgetEntry.Validate("Job No.");

            BudgetEntry.Validate(Quantity, Imp.Menge);
            if PSPLine."Unit of Measure Code" = 'STD' then
                BudgetEntry.Validate(Quantity, Round(BudgetEntry.Quantity, 1));
            BudgetEntry.Validate("Total Cost (LCY)", Round(Imp.Einstandspreis, 0.01));
            BudgetEntry.Modify(true);
            BudgetLine.Validate("Unit Cost (LCY)", Round(Imp.Einstandspreis, 0.01));
            if (BudgetLine.Type <> BudgetLine.Type::"Group (Resource)") or
                (Imp."Std_Nr." <> 0)
            then
                exit;

            if not ResGrp.Get(BudgetLine."No.") then
                exit;

            if GetLastDirectUnitCost(ResGrp."No.", newPrice) then begin
                BudgetEntry.Validate("Total Cost (LCY)", newPrice);
                BudgetEntry.Modify();
                BudgetLine.Validate("Direct Unit Cost (LCY)", newPrice);
                BudgetLine.Modify(true);
            end;
        end;
    end;

    local procedure GetLastDirectUnitCost(ResGrNo: code[20]; var newPrice: Decimal): Boolean
    var
        PriceList: Record "Price List Line";
    begin
        PriceList.SETRANGE("Source Type", Enum::"Price Source Type"::"All Vendors");
        PriceList.SetRange("Asset Type", Enum::"Price Asset Type"::"Resource Group");
        PriceList.SetRange("Asset No.", ResGrNo);
        PriceList.SetRange(Status, Enum::"Price Status"::Active);

        if not PriceList.FindLast() then
            exit(false);
        newPrice := PriceList."Direct Unit Cost";
        exit(true);
    end;

    local procedure SortImport()
    var
        CurrParentSort: Code[20];
        CurrSort: Code[20];
    begin
        CurrParentSort := '';
        Imp.SetCurrentKey(Arbeitspaketcode, Budgetzeile);
        Imp.SetFilter(Arbeitspaketcode, '<>%1&<>%2', '', '~');

        if Imp.FindSet(true) then
            repeat
                if not Evaluate(Imp.DecSort, Imp."LV-Nr.") then
                    Imp.DecSort := 1000;
                if WorkPackage.Get(Imp.Arbeitspaketcode) then
                    if WorkPackage."HISHierarchy 1" <> '' then begin
                        if StrPos(WorkPackage."HISHierarchy 1", ' ') <> 0 then begin
#pragma warning disable AA0139
                            Imp."Hierarchy1 Description" := CopyStr(WorkPackage."HISHierarchy 1", StrPos(WorkPackage."HISHierarchy 1", ' ') + 1);
                            Imp."Parent Sorting" := CopyStr(WorkPackage."HISHierarchy 1", 1, StrPos(WorkPackage."HISHierarchy 1", ' ') - 1);
#pragma warning restore
                            Evaluate(Imp.IntSortH1, Imp."Parent Sorting");
                            if CurrParentSort <> Imp."Parent Sorting" then
                                CurrSort := '';
                            CurrParentSort := Imp."Parent Sorting";
                        end;

                        if StrPos(WorkPackage."HISHierarchy 2", ' ') <> 0 then begin
#pragma warning disable AA0139
                            Imp.Sorting := CopyStr(WorkPackage."HISHierarchy 2", 1, StrPos(WorkPackage."HISHierarchy 2", ' ') - 1);
                            Imp."Hierarchy2 Description" := CopyStr(WorkPackage."HISHierarchy 2", StrPos(WorkPackage."HISHierarchy 2", ' ') + 1);
#pragma warning restore
                            Evaluate(Imp.IntSortH2, GetSubH2(Imp.Sorting));
                        end else
                            if CurrSort = '' then
                                Imp.Sorting := '1'
                            else
#pragma warning disable AA0139
                                Imp.Sorting := IncStr(CurrSort);
#pragma warning restore
                        CurrSort := Imp.Sorting;
                        Imp.Modify();
                    end;
            until Imp.Next() = 0;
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

    local procedure GetSubH2(H2: Code[10]): Code[10]
    begin
        exit(CopyStr(H2, StrLen(H2), 1));
    end;

    local procedure GetPositionForPSPLine(var pImp: Record "HISK-NAV Import PSP"; pPSPHeader: Record KVSPSAJobPSPHeader)
    var
        lPSPLine: Record KVSPSAJobPSPLine;
        CurrErl: Code[20];
        lPosFilter: Text[100];
    begin
        CurrErl := '';
        if StrPos(pImp.Arbeitspaketcode, 'ERLÖSE') <> 0 then begin
            lPSPLine.SetRange("Job No.", pImp.Projektnummer);
            lPSPLine.SetRange("Version No.", pPSPHeader."Version No.");
            lPSPLine.SetRange(Type, PSPLine.Type::"Work Package");
            lPSPLine.SetFilter("No.", 'ERLÖSE*');
            if lPSPLine.FindLast() then
                if CurrErl = '' then begin
                    if lPSPLine."No." = 'ERLÖSE' then
                        pImp.Arbeitspaketcode := 'ERLÖSE 01'
                    else
                        pImp.Arbeitspaketcode := IncStr(lPSPLine."No.");
                    CurrErl := pImp.Arbeitspaketcode;
                    NewLineNo := lPSPLine."Line No." + 10;
                    NewPosNo := IncStr(lPSPLine."Position No.");
                    NewIndentation := lPSPLine.Indentation;
                end else begin
                    pImp.Arbeitspaketcode := CurrErl;
                    PSPLine := lPSPLine;
                end;
        end else begin
            if pImp.IntSortH2 = 0 then
                lPosFilter := StrSubstNo('%1.*', pImp.IntSortH1)
            else
                lPosFilter := StrSubstNo('%1.%2.*', pImp.IntSortH1, pImp.IntSortH2);
            lPSPLine.SetRange("Job No.", pImp.Projektnummer);
            lPSPLine.SetRange("Version No.", pPSPHeader."Version No.");
            lPSPLine.SetRange(Type, PSPLine.Type::"Work Package");
            lPSPLine.SetFilter("Position No.", lPosFilter);
            if lPSPLine.FindLast() then begin
                NewLineNo := lPSPLine."Line No." + 10;
                NewPosNo := IncStr(lPSPLine."Position No.");
                NewIndentation := lPSPLine.Indentation;
            end else begin
                lPSPLine.SetRange("No.");
                if lPSPLine.FindLast() then begin
                    NewLineNo := lPSPLine."Line No." + 10;
                    NewPosNo := IncStr(lPSPLine."Position No.");
                    NewIndentation := lPSPLine.Indentation;
                end else
                    Message('No Line within Position %1 found', lPosFilter);
            end;
        end;
    end;

    local procedure CheckNachtrag(var pImp: Record "HISK-NAV Import PSP"; pPSPHeader: Record KVSPSAJobPSPHeader)
    var
        lPSPLine: Record KVSPSAJobPSPLine;
        ConfOverwriteQst: Label 'Supplement Number %1 is already present. Do you want to overwrite existing PSP Lines? Otherwise, new PSP Lines or Budget Lines will be added.';
    begin
        lPSPLine.SetRange("Job No.", pImp.Projektnummer);
        lPSPLine.SetRange("Version No.", pPSPHeader."Version No.");
        lPSPLine.SetRange(Type, PSPLine.Type::"Work Package");
        lPSPLine.SetRange("HISSupplement Number", Imp.Nachtragsnummer);
        if lPSPLine.FindSet() then
            if Confirm(ConfOverwriteQst, true, Imp.Nachtragsnummer) then
                lPSPLine.DeleteAll(true);
    end;
}
