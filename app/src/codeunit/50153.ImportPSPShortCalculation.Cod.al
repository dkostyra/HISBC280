codeunit 50153 ImportPSPShortCalculation
{
    var
        f: Dialog;
        Imp: Record "HISK-NAV Import PSP";
        ImpSheet: Page "K-NAV PSP Import Sheet";
        Job: Record Job;
        PSPHeader: Record KVSPSAJobPSPHeader;
        WorkPackage: Record "KVSPSAWork Package";
        PSPLine: Record KVSPSAJobPSPLine;
        DoImport: Boolean;
        NextPSPLineNo: Integer;
        NextVersionNo: Code[20];
        CurrAPCode: Text[50];
        CurrH1: Integer;
        CurrH2: Integer;
        NextPSPPosNo: Integer;
        NewAPCode: Text[50];
        NewH1: Integer;
        NewH2: Integer;
        InsertNewPSPLine: Boolean;
        NewLineNo: Integer;
        NewPosNo: Code[20];
        NewIndentation: Integer;
        CurrErl: Code[20];
        Subtotals: Codeunit "KVSPSAGeneral Functions PSA";
        NextBudgetEntryLineNo: Integer;
        ConfOverwrite: Label 'Do you want to overwrite the existing supplement lines for supplement %1?';

    trigger OnRun()
    var

    begin
        DoImport := false;
        SortImport;
        COMMIT;
        ImpSheet.LOOKUPMODE(true);
        if ImpSheet.RUNMODAL = ACTION::LookupOK then
            DoImport := true;

        if not DoImport then begin
            Imp.DELETEALL;
            Error('Abbruch durch Benutzer');
        end;
        f.OPEN('PSP wird verarbeitet #####1');
        SortImport;

        NextPSPLineNo := 10000;
        Imp.RESET;
        Imp.SETCURRENTKEY(IntSortH1, IntSortH2);
        Imp.SETFILTER(Arbeitspaketcode, '<>%1&<>%2', '', '~');
        Imp.SETFILTER(DecSort, '<100');
        Imp.SETFILTER(IntSortH1, '>0');
        Imp.FINDFIRST;
        Job.GET(Imp.Projektnummer);
        Job.CALCFIELDS("KVSPSAActive Version No.");
        NextVersionNo := Job."KVSPSAActive Version No.";
        PSPHeader.SETRANGE("Job No.", Imp.Projektnummer);
        PSPHeader.SETRANGE("Job Budget Name", 'PROJEKT');
        if not PSPHeader.FINDLAST then
            Error('No PSP-Header found for Job %1', Job."No.");
        CheckNachtrag(Imp, PSPHeader);

        if Imp.FINDSET then begin
            CurrAPCode := Imp."Hierarchy1 Description";
            CurrH1 := Imp.IntSortH1;
            CurrH2 := Imp.IntSortH2;
            NextPSPPosNo := 1;
            repeat
                GetPositionForPSPLine(Imp, PSPHeader);
                f.UPDATE(1, STRSUBSTNO('%1.%2', CurrH1, CurrH2));
                if not WorkPackage.GET(Imp.Arbeitspaketcode) then
                    Message('Arbeitspaket %1 nicht gefunden', Imp.Arbeitspaketcode);
                NewAPCode := Imp."Hierarchy1 Description";
                NewH1 := Imp.IntSortH1;
                NewH2 := Imp.IntSortH2;
                CurrH1 := NewH1;
                CurrH2 := NewH2;
                if InsertNewPSPLine then
                    InsertPSPLine(Imp.Projektnummer, Imp.Arbeitspaketcode);
                InsertBudgetLine;
                PSPLine.CALCFIELDS(
                    "Total Cost (Budget LCY)", "Total Price (Budget LCY)", "Budget Line Disc. Amount (LCY)",
                    "Total Price Budget (ICY)", "Budget Line Disc. Amount (ICY)");
                PSPLine.BudgetIntoPSPLine(
                    PSPLine."Total Cost (Budget LCY)", PSPLine."Total Price (Budget LCY)", PSPLine."Budget Line Disc. Amount (LCY)",
                    PSPLine."Total Price Budget (ICY)", PSPLine."Budget Line Disc. Amount (ICY)");
            until Imp.NEXT = 0;

            f.CLOSE;

            COMMIT;
            Subtotals.EvaluatePSPLine(PSPHeader, true);
            PSPHeader.CalculatePrecursor;
            Job."KVSPSAActive Version No." := NextVersionNo;
            Job.MODIFY;
            COMMIT;
        end;
        Imp.RESET;
        Imp.DELETEALL;
    end;

    local procedure PSPLineExists(Projektnummer: Code[10]; Arbeitspaketcode: Code[20]): Boolean
    begin
        PSPLine.SETRANGE("Job No.", Projektnummer);
        PSPLine.SETRANGE(Type, PSPLine.Type::"Work Package");
        PSPLine.SETRANGE("No.", Arbeitspaketcode);
        PSPLine.SETRANGE("Version No.", NextVersionNo);
        exit(PSPLine.FINDFIRST);
    end;

    local procedure InsertPSPLine(Projektnummer: Code[10]; Arbeitspaketcode: Code[20])
    begin
        PSPLine.SETRANGE("Job No.", Projektnummer);
        PSPLine.SETRANGE("Job Budget Name", 'PROJEKT');
        PSPLine.SETRANGE("Version No.", NextVersionNo);
        PSPLine.SETRANGE("No.", Arbeitspaketcode);
        if PSPLine.FINDFIRST then
            exit;

        PSPLine.RESET;
        PSPLine.INIT;
        PSPLine.VALIDATE("Job No.", Projektnummer);
        PSPLine."Job Budget Name" := 'PROJEKT';
        PSPLine."Version No." := NextVersionNo;
        PSPLine."Line No." := NewLineNo;

        PSPLine.Type := PSPLine.Type::"Work Package";
        PSPLine.VALIDATE("No.", Imp.Arbeitspaketcode);
        PSPLine."Position No." := NewPosNo;
        PSPLine."Description 2" := COPYSTR(Imp.Beschreibung, 1, MAXSTRLEN(PSPLine."Description 2"));
        PSPLine.Description := WorkPackage.Description;
        PSPLine."Starting Date" := WORKDATE;
        PSPLine."HISSupplement Number" := Imp.Nachtragsnummer;
        IF WorkPackage.BudgetCalculation THEN
            PSPLine.VALIDATE("Budget calculation", TRUE);
        PSPLine.VALIDATE("HISDiffer. Budget Calculation", WorkPackage."HISDiffer. Budget Calculation");
        IF Job.Status = Job.Status::Quote THEN
            PSPLine.VALIDATE("Job Status", PSPLine."Job Status"::Quote);
        IF Job.Status = Job.Status::Open THEN
            PSPLine.VALIDATE("Job Status", PSPLine."Job Status"::Open);
        IF PSPLine."Unit of Measure Code" = 'STD' THEN
            PSPLine.VALIDATE(Quantity, ROUND(PSPLine.Quantity, 1));
        PSPLine.Indentation := NewIndentation;
        PSPLine.INSERT(TRUE);
        PSPLine.FillSumLinesForPage;
        NextBudgetEntryLineNo := 10000;
        NextPSPPosNo += 1;
    end;

    local procedure InsertBudgetLine()
    var
        BudgetLine: Record "KVSPSA Job Budget Line";
        BudgetEntry: Record "KVSPSA Job Budget Entry";
        ResGrp: Record "Resource Group";
        ResCost: Record "Resource Cost";
        NextBudgetEntryNo: Integer;
        NextBudgetEntryLineNo: Integer;
    begin
        if STRPOS(PSPLine."No.", 'ERLÖSE') <> 0 then begin
            BudgetLine.RESET;
            BudgetLine.SETRANGE("Job No.", Imp.Projektnummer);
            BudgetLine.SETRANGE("Job Budget Name", PSPLine."Job Budget Name");
            BudgetLine.SETRANGE("Version No.", PSPHeader."Version No.");
            BudgetLine.SETRANGE("PSP Line No.", PSPLine."Line No.");
            BudgetLine.SETRANGE("Work Package Code", PSPLine."No.");
            BudgetLine.SETRANGE(Type, Imp.Budgetart);
            BudgetLine.SETRANGE("No.", Imp.Budgetzeile);
            if (Imp.Nachtragsnummer <> '0') and (Imp.Nachtragsnummer <> '') then
                BudgetLine.SETRANGE("HISSupplement Number", Imp.Nachtragsnummer);
            if not BudgetLine.FINDFIRST then begin
                BudgetLine.INIT;
                BudgetLine.VALIDATE("Job No.", Imp.Projektnummer);
                BudgetLine."Job Budget Name" := PSPLine."Job Budget Name";
                BudgetLine."Version No." := PSPHeader."Version No.";
                BudgetLine."PSP Line No." := PSPLine."Line No.";
                BudgetLine.VALIDATE(Type, Imp.Budgetart);
                BudgetLine.VALIDATE("No.", Imp.Budgetzeile);
                BudgetLine."Line No." := GetNextBudgetLineNo;
                if (Imp.Nachtragsnummer <> '0') AND (Imp.Nachtragsnummer <> '') THEN
                    BudgetLine."HISSupplement Number" := Imp.Nachtragsnummer;
                BudgetLine.INSERT(TRUE);
                BudgetLine.VALIDATE("Work Package Code", PSPLine."No.");
                //NextBudgetLineNo += 10000;
                IF Imp.Startdatum = 0D THEN
                    BudgetLine."Starting Date" := WORKDATE
                ELSE
                    BudgetLine."Starting Date" := Imp.Startdatum;

                BudgetLine.Description := COPYSTR(Imp.Beschreibung, 1, MAXSTRLEN(BudgetLine.Description));
                BudgetLine.VALIDATE("HISBudget Calculation", WorkPackage."HISDiffer. Budget Calculation");
                BudgetLine.MODIFY;

            END;
            // TODO PSP Line Function
            //PSPLine.SetForceCalcUnitPriceFCY(TRUE);
            PSPLine.VALIDATE("Unit Price (LCY)", PSPLine."Unit Price (LCY)" + Imp."Verkaufsbetrag adjust");
            PSPLine.VALIDATE(Quantity, 1);
            PSPLine.MODIFY;

        END ELSE BEGIN
            // Budget Line for <> Erlöse
            BudgetLine.INIT;
            BudgetLine."Job No." := Imp.Projektnummer;
            BudgetLine."Job Budget Name" := PSPLine."Job Budget Name";
            BudgetLine."Version No." := PSPHeader."Version No.";
            BudgetLine."PSP Line No." := PSPLine."Line No.";
            BudgetLine.VALIDATE(Type, Imp.Budgetart);
            // TODO BudgetLine Function
            //BudgetLine.SetCurrentFieldNo(BudgetLine.FIELDNO("No."));
            BudgetLine.VALIDATE("No.", Imp.Budgetzeile);
            BudgetLine."Line No." := GetNextBudgetLineNo;
            BudgetLine."HISSupplement Number" := Imp.Nachtragsnummer;
            BudgetLine.INSERT(TRUE);
            BudgetLine.VALIDATE("Work Package Code", PSPLine."No.");
            IF Imp.Startdatum = 0D THEN
                BudgetLine."Starting Date" := WORKDATE
            ELSE
                BudgetLine."Starting Date" := Imp.Startdatum;


            BudgetLine.Description := COPYSTR(Imp.Beschreibung, 1, MAXSTRLEN(BudgetLine.Description));
            BudgetLine.VALIDATE("HISBudget Calculation", WorkPackage."HISDiffer. Budget Calculation");

            BudgetLine.VALIDATE("Job No.");
            BudgetLine.VALIDATE("Unit Cost (LCY)", ROUND(Imp.Einstandspreis, 0.01));
            BudgetLine.MODIFY;

        END;

        IF STRPOS(PSPLine."No.", 'ERLÖSE') = 0 THEN BEGIN
            BudgetEntry.RESET;
            BudgetEntry.FINDLAST;
            NextBudgetEntryNo := BudgetEntry."Entry No." + 1;
            BudgetEntry.INIT;
            BudgetEntry."Entry No." := NextBudgetEntryNo;
            NextBudgetEntryLineNo += 10000;

            BudgetEntry."Job No." := BudgetLine."Job No.";
            BudgetEntry.VALIDATE("Work Package Code", BudgetLine."Work Package Code");
            BudgetEntry.Type := BudgetLine.Type;
            BudgetEntry."No." := BudgetLine."No.";
            BudgetEntry."Job Budget Name" := BudgetLine."Job Budget Name";
            BudgetEntry."Version No." := BudgetLine."Version No.";
            BudgetEntry."PSP Line No." := PSPLine."Line No.";
            BudgetEntry."Line No." := BudgetLine."Line No.";
            BudgetEntry.INSERT(TRUE);
            BudgetEntry.VALIDATE("Job No.");



            BudgetEntry.VALIDATE(Quantity, Imp.Menge);
            IF PSPLine."Unit of Measure Code" = 'STD' THEN
                BudgetEntry.VALIDATE(Quantity, ROUND(BudgetEntry.Quantity, 1));
            BudgetEntry.VALIDATE("Total Cost (LCY)", ROUND(Imp.Einstandspreis, 0.01));
            BudgetEntry.MODIFY(TRUE);
            BudgetLine.VALIDATE("Unit Cost (LCY)", ROUND(Imp.Einstandspreis, 0.01));
            IF (BudgetLine.Type = BudgetLine.Type::"Group (Resource)") AND (Imp."Std_Nr." = 0) THEN BEGIN
                IF ResGrp.GET(BudgetLine."No.") THEN BEGIN
                    ResCost.SETRANGE(Type, ResCost.Type::"Group(Resource)");
                    ResCost.SETRANGE(Code, ResGrp."No.");
                    IF ResCost.FINDLAST THEN BEGIN
                        BudgetEntry.VALIDATE("Total Cost (LCY)", ResCost."Direct Unit Cost");
                        BudgetEntry.MODIFY;
                        BudgetLine.VALIDATE("Direct Unit Cost (LCY)", ResCost."Direct Unit Cost");
                        BudgetLine.MODIFY(TRUE);
                    END;
                END;
            END;
        END;



    end;

    LOCAL procedure GetBudgetLineType(): Integer
    var
        ResourceGroup: record "Resource Group";
        BudgetLine: Record "KVSPSA Job Budget Line";
        Resource: Record Resource;
        Item: Record Item;
    begin
        IF ResourceGroup.GET(Imp.Budgetzeile) THEN
            EXIT(BudgetLine.Type::"Group (Resource)");
        IF Resource.GET(Imp.Budgetzeile) THEN
            EXIT(BudgetLine.Type::Resource);
        IF Item.GET(Imp.Budgetzeile) THEN
            EXIT(BudgetLine.Type::Item);
        EXIT(BudgetLine.Type::"G/L Account");
    end;

    LOCAL procedure GetHierarchy(pWP: Code[20]; VAR pH1: Code[20]; VAR pH1Name: Text[50]; VAR pH2: Code[20]; VAR pH2Name: Text[50])
    begin
        IF pWP = '' THEN
            EXIT;

        WorkPackage.GET(pWP);
        IF WorkPackage."HISHierarchy 1" <> '' THEN BEGIN
            IF STRPOS(WorkPackage."HISHierarchy 1", ' ') <> 0 THEN BEGIN
                pH1 := COPYSTR(WorkPackage."HISHierarchy 1", 1, STRPOS(WorkPackage."HISHierarchy 1", ' ') - 1);
                pH1Name := COPYSTR(WorkPackage."HISHierarchy 1", STRPOS(WorkPackage."HISHierarchy 1", ' ') + 1);
            END;
            IF STRPOS(WorkPackage."HISHierarchy 2", ' ') <> 0 THEN BEGIN
                pH2 := COPYSTR(WorkPackage."HISHierarchy 2", 1, STRPOS(WorkPackage."HISHierarchy 2", ' ') - 1);
                pH2Name := COPYSTR(WorkPackage."HISHierarchy 2", STRPOS(WorkPackage."HISHierarchy 2", ' ') + 1);
            END;
        END;
    end;

    LOCAL procedure SortImport()
    var
        CurrParentSort: Code[20];
        CurrSort: Code[20];
    begin
        Imp.SETCURRENTKEY(Arbeitspaketcode, Budgetzeile);
        Imp.SETFILTER(Arbeitspaketcode, '<>%1&<>%2', '', '~');

        IF Imp.FINDSET(TRUE) THEN
            REPEAT
                IF NOT EVALUATE(Imp.DecSort, Imp."LV-Nr.") THEN
                    Imp.DecSort := 1000;
                IF WorkPackage.GET(Imp.Arbeitspaketcode) THEN BEGIN
                    IF WorkPackage."HISHierarchy 1" <> '' THEN BEGIN
                        IF STRPOS(WorkPackage."HISHierarchy 1", ' ') <> 0 THEN BEGIN
                            Imp."Hierarchy1 Description" := COPYSTR(WorkPackage."HISHierarchy 1", STRPOS(WorkPackage."HISHierarchy 1", ' ') + 1);
                            Imp."Parent Sorting" := COPYSTR(WorkPackage."HISHierarchy 1", 1, STRPOS(WorkPackage."HISHierarchy 1", ' ') - 1);
                            EVALUATE(Imp.IntSortH1, Imp."Parent Sorting");
                            IF CurrParentSort <> Imp."Parent Sorting" THEN
                                CurrSort := '';
                            CurrParentSort := Imp."Parent Sorting";
                        END;

                        IF STRPOS(WorkPackage."HISHierarchy 2", ' ') <> 0 THEN BEGIN
                            Imp.Sorting := COPYSTR(WorkPackage."HISHierarchy 2", 1, STRPOS(WorkPackage."HISHierarchy 2", ' ') - 1);
                            Imp."Hierarchy2 Description" := COPYSTR(WorkPackage."HISHierarchy 2", STRPOS(WorkPackage."HISHierarchy 2", ' ') + 1);
                            EVALUATE(Imp.IntSortH2, GetSubH2(Imp.Sorting));
                        END ELSE BEGIN
                            IF CurrSort = '' THEN BEGIN
                                Imp.Sorting := '1';
                            END ELSE BEGIN
                                Imp.Sorting := INCSTR(CurrSort);
                            END;
                        END;
                        CurrSort := Imp.Sorting;
                        Imp.MODIFY;
                    END;
                END;
            UNTIL Imp.NEXT = 0;
    end;


    LOCAL procedure GetNextBudgetLineNo(): Integer
    var
        MyBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        MyBudgetLine.RESET;
        MyBudgetLine.SETRANGE("Job No.", Imp.Projektnummer);
        MyBudgetLine.SETRANGE("Job Budget Name", PSPLine."Job Budget Name");
        MyBudgetLine.SETRANGE("Version No.", PSPHeader."Version No.");
        MyBudgetLine.SETRANGE("PSP Line No.", PSPLine."Line No.");
        IF MyBudgetLine.FINDLAST THEN
            EXIT(MyBudgetLine."Line No." + 10000)
        ELSE
            EXIT(10000);
    end;

    LOCAL procedure GetSubH2(H2: Code[10]): Code[10]
    begin
        EXIT(COPYSTR(H2, STRLEN(H2), 1));
    end;

    LOCAL procedure GetPositionForPSPLine(VAR pImp: Record "HISK-NAV Import PSP"; pPSPHeader: Record "KVSPSAJobPSPHeader")
    var
        InsertNewPSPLine: Boolean;
        lPSPLine: Record KVSPSAJobPSPLine;
        CurrErl: Code[20];
        NewLineNo: Integer;
        NewPosNo: Code[20];
        NewIndentation: Integer;
        lPosFilter: Text[100];
    begin
        InsertNewPSPLine := TRUE;
        IF STRPOS(pImp.Arbeitspaketcode, 'ERLÖSE') <> 0 THEN BEGIN
            lPSPLine.SETRANGE("Job No.", pImp.Projektnummer);
            lPSPLine.SETRANGE("Version No.", pPSPHeader."Version No.");
            lPSPLine.SETRANGE(Type, PSPLine.Type::"Work Package");
            lPSPLine.SETFILTER("No.", 'ERLÖSE*');
            IF lPSPLine.FINDLAST THEN BEGIN
                IF CurrErl = '' THEN BEGIN
                    IF lPSPLine."No." = 'ERLÖSE' THEN
                        pImp.Arbeitspaketcode := 'ERLÖSE 01'
                    ELSE
                        pImp.Arbeitspaketcode := INCSTR(lPSPLine."No.");
                    CurrErl := pImp.Arbeitspaketcode;
                    NewLineNo := lPSPLine."Line No." + 10;
                    NewPosNo := INCSTR(lPSPLine."Position No.");
                    NewIndentation := lPSPLine.Indentation;
                    InsertNewPSPLine := TRUE;
                END ELSE BEGIN
                    pImp.Arbeitspaketcode := CurrErl;
                    PSPLine := lPSPLine;
                    InsertNewPSPLine := FALSE;
                END;
            END;
        END ELSE BEGIN
            IF pImp.IntSortH2 = 0 THEN
                lPosFilter := STRSUBSTNO('%1.*', pImp.IntSortH1)
            ELSE
                lPosFilter := STRSUBSTNO('%1.%2.*', pImp.IntSortH1, pImp.IntSortH2);
            lPSPLine.SETRANGE("Job No.", pImp.Projektnummer);
            lPSPLine.SETRANGE("Version No.", pPSPHeader."Version No.");
            lPSPLine.SETRANGE(Type, PSPLine.Type::"Work Package");
            lPSPLine.SETFILTER("Position No.", lPosFilter);
            IF lPSPLine.FINDLAST THEN BEGIN
                NewLineNo := lPSPLine."Line No." + 10;
                NewPosNo := INCSTR(lPSPLine."Position No.");
                NewIndentation := lPSPLine.Indentation;
            END ELSE BEGIN
                lPSPLine.SETRANGE("No.");
                IF lPSPLine.FINDLAST THEN BEGIN
                    NewLineNo := lPSPLine."Line No." + 10;
                    NewPosNo := INCSTR(lPSPLine."Position No.");
                    NewIndentation := lPSPLine.Indentation;
                END ELSE
                    MESSAGE('No Line within Position %1 found', lPosFilter);
            END;
        END;
    end;

    LOCAL procedure CheckNachtrag(VAR pImp: Record "HISK-NAV Import PSP"; pPSPHeader: Record "KVSPSAJobPSPHeader")
    var
        lPSPLine: Record KVSPSAJobPSPLine;
        ConfOverwrite: Label 'Supplement Number %1 is already present. Do you want to overwrite existing PSP Lines? Otherwise, new PSP Lines or Budget Lines will be added.';
    begin
        lPSPLine.SETRANGE("Job No.", pImp.Projektnummer);
        lPSPLine.SETRANGE("Version No.", pPSPHeader."Version No.");
        lPSPLine.SETRANGE(Type, PSPLine.Type::"Work Package");
        lPSPLine.SETRANGE("HISSupplement Number", Imp.Nachtragsnummer);
        IF lPSPLine.FINDSET THEN
            IF CONFIRM(ConfOverwrite, TRUE, Imp.Nachtragsnummer) THEN
                lPSPLine.DELETEALL(TRUE);
    end;
}
