codeunit 50057 "HISImport PSP with Budget"
{
    trigger OnRun()
    begin

        SortImport();
        NextPSPLineNo := 10000;
        //NextBudgetLineNo := 10000;
        Imp.Reset();
        Imp.SetCurrentKey("Parent Sorting", Sorting);
        Imp.SetFilter(Arbeitspaketcode, '<>%1&<>%2', '', '~');
        //Imp.SETFILTER("LV-Nr.",'..%1','99');
        Imp.SetFilter(DecSort, '<100');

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
            CurrH1 := Imp."Parent Sorting";
            CurrH2 := Imp.Sorting;
            NextPSPPosNo := 1;
            InsertPSPSumBegin(1);
            InsertPSPSumBegin(2);
            repeat
                if not WorkPackage.Get(Imp.Arbeitspaketcode) then
                    Message('Arbeitspaket %1 nicht gefunden', Imp.Arbeitspaketcode);
                NewAPCode := Imp."Hierarchy1 Description";
                NewH1 := Imp."Parent Sorting";
                NewH2 := Imp.Sorting;
                if (NewH1 <> CurrH1) and
                    (NewH1 <> '') then begin
                    InsertPSPSumEnd(1);
                    CurrAPCode := Imp."Hierarchy1 Description";
                    CurrH1 := Imp."Parent Sorting";
                    CurrH2 := Imp.Sorting;
                    InsertPSPSumBegin(1);
                    if WorkPackage."HISHierarchy 2" <> '' then
                        InsertPSPSumBegin(2);
                    NextPSPPosNo := 1;
                end else
                    if (NewH2 <> CurrH2) and
                        (NewH2 <> '') then begin
                        if CurrLevel = 2 then
                            InsertPSPSumEnd(2);
                        CurrAPCode := Imp."Hierarchy2 Description";
                        CurrH2 := Imp.Sorting;
                        if WorkPackage."HISHierarchy 2" <> '' then begin
                            InsertPSPSumBegin(2);
                            NextPSPPosNo := 1;
                        end;
                    end;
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
            if CurrLevel = 2 then
                InsertPSPSumEnd(2);
            InsertPSPSumEnd(1);

            Job."KVSPSAActive Version No." := NextVersionNo;
            Job.Modify();
            Commit();
        end;

        Imp.DeleteAll();
        //PSPHeader.RenumberPSPLines;
    end;

    var
        Imp: Record "HISK-NAV Import PSP";
        Job: Record Job;
        PSPHeader: Record KVSPSAJobPSPHeader;
        PSPLine: Record KVSPSAJobPSPLine;
        WorkPackage: Record "KVSPSAWork Package";
        DifferBudget: Boolean;
        CurrH1: Code[10];
        CurrH2: Code[10];
        NewH1: Code[10];
        NewH2: Code[10];
        NextVersionNo: Code[10];
        CurrLevel: Integer;
        NextBudgetEntryLineNo: Integer;
        NextBudgetEntryNo: Integer;
        NextPSPLineNo: Integer;
        NextPSPPosNo: Integer;
        CurrAPCode: Text[50];
        DescrEndSum1: Text[50];
        DescrEndSum2: Text[50];
        NewAPCode: Text[50];

    local procedure PSPLineExists(Projektnummer: Code[10]; Arbeitspaketcode: Code[20]): Boolean
    begin
        PSPLine.SetRange("Job No.", Projektnummer);
        PSPLine.SetRange(Type, PSPLine.Type::"Work Package");
        PSPLine.SetRange("No.", Arbeitspaketcode);
        PSPLine.SetRange("Version No.", NextVersionNo);
        exit(PSPLine.FindFirst());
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
        //GetHierarchy(PSPLine."No.",DummyCode,DummyText,PSPLine."Position No.",PSPLine.Description);
        if WorkPackage."HISHierarchy 2" <> '' then
            PSPLine."Position No." := Imp.Sorting + '.' + Format(NextPSPPosNo)
        else
            PSPLine."Position No." := Imp."Parent Sorting" + '.' + Format(NextPSPPosNo);
        PSPLine."Description 2" := CopyStr(Imp.Beschreibung, 1, MaxStrLen(PSPLine."Description 2"));
        PSPLine.Description := WorkPackage.Description;
        PSPLine."Starting Date" := Job."Starting Date";
        if PSPLine."Starting Date" = 0D then
            PSPLine."Starting Date" := WorkDate();
        if WorkPackage.BudgetCalculation = WorkPackage.BudgetCalculation then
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
        //NextBudgetLineNo := 10000;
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
            PSPLine."Description 2" := WorkPackage.Description;
            PSPLine.Description := Imp."Hierarchy1 Description";
            DescrEndSum1 := PSPLine.Description;
        end else begin
            PSPLine."Position No." := Imp.Sorting;
            PSPLine."Description 2" := WorkPackage.Description;
            PSPLine.Description := CopyStr(Imp."Hierarchy2 Description", 1, MaxStrLen(PSPLine.Description));
            DescrEndSum2 := PSPLine.Description;
        end;
        PSPLine.Indentation := pType;
        PSPLine.Insert(true);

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
            //PSPLine."Position No." := Imp."Parent Sorting";
            PSPLine.Description := DescrEndSum1
        else
            //PSPLine."Position No." := Imp.Sorting;
            PSPLine.Description := DescrEndSum2;
        PSPLine.Indentation := pType;
        PSPLine.Insert(true);
    end;

    local procedure InsertBudgetLine()
    var
        KVSPSAJobBudgetEntry: Record "KVSPSA Job Budget Entry";
        KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
#pragma warning disable AL0432
        ResourceCost: Record "Resource Cost"; // TODO NewPriceLogic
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
            //BudgetLine.SETRANGE(Type,GetBudgetLineType);
            KVSPSAJobBudgetLine.SetRange(Type, Imp.Budgetart);
            KVSPSAJobBudgetLine.SetRange("No.", Imp.Budgetzeile);
            if not KVSPSAJobBudgetLine.FindFirst() then begin
                KVSPSAJobBudgetLine.Init();
                KVSPSAJobBudgetLine.Validate("Job No.", Imp.Projektnummer);
                KVSPSAJobBudgetLine."Job Budget Name" := PSPLine."Job Budget Name";
                KVSPSAJobBudgetLine."Version No." := PSPHeader."Version No.";
                KVSPSAJobBudgetLine."PSP Line No." := PSPLine."Line No.";
                KVSPSAJobBudgetLine.Validate(Type, Imp.Budgetart);
                KVSPSAJobBudgetLine.Validate("No.", Imp.Budgetzeile);
                KVSPSAJobBudgetLine."Line No." := GetNextBudgetLineNo();
                KVSPSAJobBudgetLine.Insert(true);
                KVSPSAJobBudgetLine.Validate("Work Package Code", PSPLine."No.");
                //NextBudgetLineNo += 10000;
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
            //BudgetLine.SetCurrentFieldNo(BudgetLine.FieldNo("No."));
            KVSPSAJobBudgetLine.Validate("No.", Imp.Budgetzeile);
            KVSPSAJobBudgetLine."Line No." := GetNextBudgetLineNo();
            KVSPSAJobBudgetLine.Insert(true);
            KVSPSAJobBudgetLine.Validate("Work Package Code", PSPLine."No.");
            //NextBudgetLineNo += 10000;
            if Imp.Startdatum = 0D then
                KVSPSAJobBudgetLine."Starting Date" := WorkDate()
            else
                KVSPSAJobBudgetLine."Starting Date" := Imp.Startdatum;

            //BudgetEntry."No." := Imp.Budgetzeile;
            KVSPSAJobBudgetLine.Description := CopyStr(Imp.Beschreibung, 1, MaxStrLen(KVSPSAJobBudgetLine.Description));
            KVSPSAJobBudgetLine.Validate("HISBudget Calculation", WorkPackage."HISDiffer. Budget Calculation");

            KVSPSAJobBudgetLine.Validate("Job No.");
            KVSPSAJobBudgetLine.Modify();
        end;
        //
        IF PSPLine."No." = 'ERLÖSE' THEN BEGIN
            // Budget Entry for Erlöse
            KVSPSAJobBudgetEntry.SETRANGE("Job No.", KVSPSAJobBudgetLine."Job No.");
            KVSPSAJobBudgetEntry.SETRANGE("Work Package Code", KVSPSAJobBudgetLine."Work Package Code");
            KVSPSAJobBudgetEntry.SETRANGE(Type, KVSPSAJobBudgetLine.Type);
            KVSPSAJobBudgetEntry.SETRANGE("No.", KVSPSAJobBudgetLine."No.");
            KVSPSAJobBudgetEntry.SETRANGE("Job Budget Name", KVSPSAJobBudgetLine."Job Budget Name");
            KVSPSAJobBudgetEntry.SETRANGE("Version No.", KVSPSAJobBudgetLine."Version No.");
            KVSPSAJobBudgetEntry.SETRANGE("PSP Line No.", PSPLine."Line No.");
            KVSPSAJobBudgetEntry.SETRANGE("Line No.", KVSPSAJobBudgetLine."Line No.");
            IF KVSPSAJobBudgetEntry.FINDFIRST THEN BEGIN
                KVSPSAJobBudgetEntry.VALIDATE("Total Price (LCY)", KVSPSAJobBudgetEntry."Total Price (LCY)" + Imp."Verkaufsbetrag adjust");
                KVSPSAJobBudgetEntry.VALIDATE(Quantity, 1);
                KVSPSAJobBudgetEntry.MODIFY(TRUE);

                KVSPSAJobBudgetLine.VALIDATE("Unit Price (LCY)", KVSPSAJobBudgetLine."Unit Price (LCY)" + Imp."Verkaufsbetrag adjust");
                KVSPSAJobBudgetLine.VALIDATE(Quantity, 1);
                KVSPSAJobBudgetLine.MODIFY(TRUE);
            END ELSE BEGIN
                KVSPSAJobBudgetEntry.RESET;
                KVSPSAJobBudgetEntry.FINDLAST;
                NextBudgetEntryNo := KVSPSAJobBudgetEntry."Entry No." + 1;
                KVSPSAJobBudgetEntry.INIT;
                KVSPSAJobBudgetEntry."Entry No." := NextBudgetEntryNo;
                NextBudgetEntryLineNo += 10000;
                KVSPSAJobBudgetEntry."Job No." := KVSPSAJobBudgetLine."Job No.";
                KVSPSAJobBudgetEntry.VALIDATE("Work Package Code", KVSPSAJobBudgetLine."Work Package Code");
                KVSPSAJobBudgetEntry.Type := KVSPSAJobBudgetLine.Type;
                KVSPSAJobBudgetEntry."No." := KVSPSAJobBudgetLine."No.";
                KVSPSAJobBudgetEntry."Job Budget Name" := KVSPSAJobBudgetLine."Job Budget Name";
                KVSPSAJobBudgetEntry."Version No." := KVSPSAJobBudgetLine."Version No.";
                KVSPSAJobBudgetEntry."PSP Line No." := PSPLine."Line No.";
                KVSPSAJobBudgetEntry."Line No." := KVSPSAJobBudgetLine."Line No.";
                KVSPSAJobBudgetEntry."Sales Budget" := TRUE;
                KVSPSAJobBudgetEntry.INSERT(TRUE);
                KVSPSAJobBudgetEntry.VALIDATE("Job No.");
                KVSPSAJobBudgetEntry.VALIDATE("Total Price (LCY)", Imp."Verkaufsbetrag adjust");
                KVSPSAJobBudgetEntry.VALIDATE(Quantity, 1);
                KVSPSAJobBudgetEntry.MODIFY(TRUE);
                KVSPSAJobBudgetLine.VALIDATE("Unit Price (LCY)", KVSPSAJobBudgetLine."Unit Price (LCY)" + Imp."Verkaufsbetrag adjust");
                KVSPSAJobBudgetLine.VALIDATE(Quantity, 1);
                KVSPSAJobBudgetLine.MODIFY(TRUE);
            END;
        END ELSE BEGIN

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
                KVSPSAJobBudgetEntry.Validate("Total Cost (LCY)", Imp.Einstandspreis);

                KVSPSAJobBudgetEntry.Validate(Quantity, Imp.Menge);
                if PSPLine."Unit of Measure Code" = 'STD' then
                    KVSPSAJobBudgetEntry.Validate(Quantity, Round(KVSPSAJobBudgetEntry.Quantity, 1));
                KVSPSAJobBudgetEntry.Modify(true);
                KVSPSAJobBudgetLine.Validate("Direct Unit Cost (LCY)", Imp.Einstandspreis);
                KVSPSAJobBudgetLine.Modify(true);
                if KVSPSAJobBudgetLine.Type = KVSPSAJobBudgetLine.Type::"Group (Resource)" then
                    if ResourceGroup.Get(KVSPSAJobBudgetLine."No.") then begin
                        ResourceCost.SetRange(Type, ResourceCost.Type::"Group(Resource)");
                        ResourceCost.SetRange(Code, ResourceGroup."No.");
                        if ResourceCost.FindLast() then begin
                            KVSPSAJobBudgetEntry.Validate("Total Cost (LCY)", ResourceCost."Direct Unit Cost");
                            KVSPSAJobBudgetLine.Modify();
                            KVSPSAJobBudgetLine.Validate("Direct Unit Cost (LCY)", ResourceCost."Direct Unit Cost");
                            KVSPSAJobBudgetLine.Modify(true);
                        end;
                    end;
            end;

            //Sum("PSA Job Budget Entry".Quantity WHERE (Job No.=FIELD(Job No.),Job Budget Name=FIELD(Job Budget Name),Version No.=FIELD(Version No.),PSP Line No.=FIELD(PSP Line No.),Line No.=FIELD(Line No.),Date=FIELD(Date Filter),Sales Budget=CONST(No)))
        end;
    end;

    local procedure GetBudgetLineType(): Enum KVSPSAJobBudgetLineType //Integer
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

    local procedure SortImport()
    var
        WorkPackage: Record "KVSPSAWork Package";
        CurrParentSort: Code[10];
        CurrSort: Code[10];
    begin
        Imp.SetCurrentKey(Arbeitspaketcode, Budgetzeile);
        Imp.SetFilter(Arbeitspaketcode, '<>%1&<>%2', '', '~');
        //Imp.SETFILTER("LV-Nr.",'..%1','99');
        if Imp.FindSet(true) then
            repeat
                if not Evaluate(Imp.DecSort, Imp."LV-Nr.") then
                    Imp.DecSort := 1000;
                //IF Imp.DecSort <> 0 THEN BEGIN
                if WorkPackage.Get(Imp.Arbeitspaketcode) then
                    if WorkPackage."HISHierarchy 1" <> '' then begin
                        if StrPos(WorkPackage."HISHierarchy 1", ' ') <> 0 then begin
                            //pH1 := COPYSTR(WorkPackage."Hierarchy 1",1,STRPOS(WorkPackage."Hierarchy 1",' ') -1);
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
            //END ELSE BEGIN
            //  Imp.Sorting := '-1';
            //  Imp.MODIFY;
            //END;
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
}
