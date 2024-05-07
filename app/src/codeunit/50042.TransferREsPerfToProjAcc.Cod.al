codeunit 50042 HISTransferREsPerfToProjAcc
{
    Permissions = tabledata "HISRef. Unit Posting Setup" = r;

    // TODO New COA
    //[EventSubscriber(ObjectType::Report, 5000231, OnBeforeInsertProjAccJnlLine, '', false, false)]
    local procedure DoNotInsertLinesWithNoAmount(var ProjAccJnlLine: Record "Project Account Jnl. Line COA"; var SkipInsert: Boolean)
    begin
        SkipInsert := ProjAccJnlLine."Operational Amount" + ProjAccJnlLine."Tax Amount" = 0;
    end;

    local procedure InsertPerformanceRefUnitPostSetup(var ProjAccJnlLine: Record "Project Account Jnl. Line COA"; "Res. Ledger Entry": Record "Res. Ledger Entry"; var LastData: Integer): Boolean;
    var
        RefUnitPostingSetupLoc: Record "HISRef. Unit Posting Setup";
    begin
        if not RefUnitPostingSetupLoc.GetRefUnitPostingSetup(
            ProjAccJnlLine."Reference Unit Code",
            ProjAccJnlLine."Posting Date",
            "Res. Ledger Entry"."Resource Group No.",
            ProjAccJnlLine."Shortcut Dimension 1 Code",
            ProjAccJnlLine."Shortcut Dimension 2 Code",
            RefUnitPostingSetupLoc)
        then
            exit(false);

        ProjAccJnlLine.Validate("Cost Rate Fix", 0);
        ProjAccJnlLine.Validate("Cost Rate Var", 0);

        if RefUnitPostingSetupLoc."Proj. Acc. Direct Cost" <> RefUnitPostingSetupLoc."Proj. Acc. Overhead Cost" then begin
            // use direct cost values for first line and insert that line
            if RefUnitPostingSetupLoc."Proj. Acc. Direct Cost" <> '' then begin
                ProjAccJnlLine."Project Account No." := RefUnitPostingSetupLoc."Proj. Acc. Direct Cost";
                ProjAccJnlLine.Validate("Project Account No.");
            end;
            case RefUnitPostingSetupLoc."Cost Type Direct Cost" of
                RefUnitPostingSetupLoc."Cost Type Direct Cost"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", "Res. Ledger Entry"."Direct Unit Cost" - RefUnitPostingSetupLoc."Car Share");
                RefUnitPostingSetupLoc."Cost Type Direct Cost"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", "Res. Ledger Entry"."Direct Unit Cost" - RefUnitPostingSetupLoc."Car Share");
                RefUnitPostingSetupLoc."Cost Type Direct Cost"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round(("Res. Ledger Entry"."Direct Unit Cost" - RefUnitPostingSetupLoc."Car Share") * RefUnitPostingSetupLoc."Fix % Direct Cost" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var", "Res. Ledger Entry"."Direct Unit Cost" - RefUnitPostingSetupLoc."Car Share" - ProjAccJnlLine."Cost Rate Fix");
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

            if RefUnitPostingSetupLoc."Proj. Acc. Overhead Cost" <> '' then begin
                ProjAccJnlLine."Project Account No." := RefUnitPostingSetupLoc."Proj. Acc. Overhead Cost";
                ProjAccJnlLine.Validate("Project Account No.");
            end;

            ProjAccJnlLine.Validate("Cost Rate Fix", 0);
            ProjAccJnlLine.Validate("Cost Rate Var", 0);

            case RefUnitPostingSetupLoc."Cost Type Overhead Cost" of
                RefUnitPostingSetupLoc."Cost Type Overhead Cost"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", "Res. Ledger Entry"."Unit Cost" - "Res. Ledger Entry"."Direct Unit Cost");
                RefUnitPostingSetupLoc."Cost Type Overhead Cost"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", "Res. Ledger Entry"."Unit Cost" - "Res. Ledger Entry"."Direct Unit Cost");
                RefUnitPostingSetupLoc."Cost Type Overhead Cost"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round(
                          ("Res. Ledger Entry"."Unit Cost" - "Res. Ledger Entry"."Direct Unit Cost") * RefUnitPostingSetupLoc."Fix % Overhead Cost" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var",
                          "Res. Ledger Entry"."Unit Cost" - "Res. Ledger Entry"."Direct Unit Cost" - ProjAccJnlLine."Cost Rate Fix");
                    end;
            end;
        end else begin
            // Use unit cost values
            if RefUnitPostingSetupLoc."Proj. Acc. Direct Cost" <> '' then begin
                ProjAccJnlLine."Project Account No." := RefUnitPostingSetupLoc."Proj. Acc. Direct Cost";
                ProjAccJnlLine.Validate("Project Account No.");
            end;
            case RefUnitPostingSetupLoc."Cost Type Direct Cost" of
                RefUnitPostingSetupLoc."Cost Type Direct Cost"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", "Res. Ledger Entry"."Unit Cost" - RefUnitPostingSetupLoc."Car Share");
                RefUnitPostingSetupLoc."Cost Type Direct Cost"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", "Res. Ledger Entry"."Unit Cost" - RefUnitPostingSetupLoc."Car Share");
                RefUnitPostingSetupLoc."Cost Type Direct Cost"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round(("Res. Ledger Entry"."Unit Cost" - RefUnitPostingSetupLoc."Car Share") * RefUnitPostingSetupLoc."Fix % Direct Cost" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var", "Res. Ledger Entry"."Unit Cost" - RefUnitPostingSetupLoc."Car Share" - ProjAccJnlLine."Cost Rate Fix");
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
        if (ProjAccJnlLine."Operational Amount" + ProjAccJnlLine."Tax Amount" <> 0) and
           (RefUnitPostingSetupLoc."Car Share" <> 0)
        then begin
            ProjAccJnlLine.Insert();
            LastData := ProjAccJnlLine."Line No.";
        end;

        // Change to car share values for third line
        if RefUnitPostingSetupLoc."Car Share" <> 0 then begin
            ProjAccJnlLine."Line No." := LastData + 10000;
            ProjAccJnlLine."Second Split Line Perf. Source" := true;

            if RefUnitPostingSetupLoc."Proj. Acc. Car Share" <> '' then begin
                ProjAccJnlLine."Project Account No." := RefUnitPostingSetupLoc."Proj. Acc. Car Share";
                ProjAccJnlLine.Validate("Project Account No.");
            end;

            ProjAccJnlLine.Validate("Cost Rate Fix", 0);
            ProjAccJnlLine.Validate("Cost Rate Var", 0);

            case RefUnitPostingSetupLoc."Cost Type Car Share" of
                RefUnitPostingSetupLoc."Cost Type Car Share"::Fix:
                    ProjAccJnlLine.Validate("Cost Rate Fix", RefUnitPostingSetupLoc."Car Share");
                RefUnitPostingSetupLoc."Cost Type Car Share"::Variable:
                    ProjAccJnlLine.Validate("Cost Rate Var", RefUnitPostingSetupLoc."Car Share");
                RefUnitPostingSetupLoc."Cost Type Car Share"::"Mixed %":
                    begin
                        ProjAccJnlLine.Validate("Cost Rate Fix", Round(
                          RefUnitPostingSetupLoc."Car Share" * RefUnitPostingSetupLoc."Fix % Car Share" / 100));
                        ProjAccJnlLine.Validate("Cost Rate Var",
                          RefUnitPostingSetupLoc."Car Share" - ProjAccJnlLine."Cost Rate Fix");
                    end;
            end;
        end;

        exit(true);
    end;
    // TODO New COA
    // [EventSubscriber(ObjectType::Report, 5000231, OnBeforeInsertPerformanceSourceValuesCOA, '', false, false)]
    local procedure InsertProjAccJnlLineBasedOnRefUnitpostSetup(var ProjAccJnlLine: Record "Project Account Jnl. Line COA"; var "Res. Ledger Entry": Record "Res. Ledger Entry"; var LastData: Integer; var SkipInsert: Boolean)
    begin
        SkipInsert := InsertPerformanceRefUnitPostSetup(ProjAccJnlLine, "Res. Ledger Entry", LastData);
    end;
}