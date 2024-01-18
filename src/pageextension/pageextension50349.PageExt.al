pageextension 50349 HISpageextension50349 extends "Vacante1/T"
{

    //Unsupported feature: Property Modification (Name) on ""Vacante1/T"(Page 5056278)".

    Caption = 'User Card Vol.2';

    //Unsupported feature: Property Insertion (InsertAllowed) on ""Vacante1/T"(Page 5056278)".


    //Unsupported feature: Property Insertion (SourceTable) on ""Vacante1/T"(Page 5056278)".


    //Unsupported feature: Property Insertion (PageType) on ""Vacante1/T"(Page 5056278)".

    layout
    {
        addfirst(content)
        {
            group(HISGeneral)
            {
                Caption = 'General';
            }
            field("HISUser No."; "User No.")
            {
                ApplicationArea = All;
                Caption = 'User No.';
                Editable = false;
            }
            field("HISLine No."; "Line No.")
            {
                ApplicationArea = All;
                Caption = 'Line No.';
                Editable = false;
            }
            group("HISTime Processing variable positioning")
            {
                Caption = 'Time Processing variable positioning';
            }
            field("HISTP/Variable Pos. Active (1-57)"; "TP/Variable Pos. Active (1-57)")
            {
                ApplicationArea = All;
            }
            field("HISTP/Output FDC-Entries Inactive"; "TP/Output FDC-Entries Inactive")
            {
                ApplicationArea = All;
            }
            field("HISTP/Coming Orig. VarPos"; "TP/Coming Orig. VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Coming Orig. VarPos" < 0) or ("TP/Coming Orig. VarPos" >= 56) then
                        Error(TgError010);

                    if ("TP/Coming Orig. VarPos" = 0) then begin
                        "TP/Coming Act. VarPos" := 0;
                        "TP/Coming Targ. VarPos" := 0;
                    end;

                    if ("TP/Coming Orig. VarPos" > 0) and ("TP/Coming Orig. VarPos" <= 55) then begin
                        "TP/Coming Act. VarPos" := "TP/Coming Orig. VarPos" + 1;
                        "TP/Coming Targ. VarPos" := "TP/Coming Orig. VarPos" + 2;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Coming Orig. VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Coming Targ. VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Coming Targ. VarPos" <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Coming Orig. VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Coming Act. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Coming Act. VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Coming Targ. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Coming Targ. VarPos" = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" = "TP/Break Orig. VarPos") or ("TP/Coming Orig. VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Coming Act. VarPos" = "TP/Break Orig. VarPos") or ("TP/Coming Act. VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Coming Targ. VarPos" = "TP/Break Orig. VarPos") or ("TP/Coming Targ. VarPos" = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" = "TP/Break Act. VarPos") or ("TP/Coming Orig. VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Coming Act. VarPos" = "TP/Break Act. VarPos") or ("TP/Coming Act. VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Coming Targ. VarPos" = "TP/Break Act. VarPos") or ("TP/Coming Targ. VarPos" = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" = "TP/Department Orig. VarPos") or ("TP/Coming Orig. VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Coming Act. VarPos" = "TP/Department Orig. VarPos") or ("TP/Coming Act. VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Coming Targ. VarPos" = "TP/Department Orig. VarPos") or ("TP/Coming Targ. VarPos" = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" = "TP/Info Orig. VarPos") or ("TP/Coming Orig. VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Coming Act. VarPos" = "TP/Info Orig. VarPos") or ("TP/Coming Act. VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Coming Targ. VarPos" = "TP/Info Orig. VarPos") or ("TP/Coming Targ. VarPos" = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" = "TP/Access Orig. VarPos") or ("TP/Coming Orig. VarPos" = "TP/Access Orig. VarPos")) or
                               (("TP/Coming Act. VarPos" = "TP/Access Orig. VarPos") or ("TP/Coming Act. VarPos" = "TP/Access Orig. VarPos")) or
                               (("TP/Coming Targ. VarPos" = "TP/Access Orig. VarPos") or ("TP/Coming Targ. VarPos" = "TP/Access Orig. VarPos")) then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) or
                           ("TP/Order Beg. Orig. PAR VarPos" <> 0) or ("TP/Order End Orig. PAR VarPos" <> 0) or
                           ("TP/Order Beg. Orig. COL VarPos" <> 0) or ("TP/Order End Orig. COL VarPos" <> 0) or
                           ("TP/Quantity Header VarPos" <> 0) then
                            CheckFDCVarLen(LiMaxFDCPos);
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Coming Orig. VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Coming Targ. VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Coming Targ. VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Coming Orig. VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Coming Targ. VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Coming Targ. VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Coming Orig. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Coming Targ. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Coming Targ. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Coming Orig. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Coming Targ. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Coming Targ. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Coming Orig. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Coming Targ. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Coming Targ. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" >= "TP/Quantity Header VarPos") and ("TP/Coming Orig. VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Coming Targ. VarPos" >= "TP/Quantity Header VarPos") and ("TP/Coming Targ. VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Coming Orig. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Coming Targ. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Coming Targ. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Coming Orig. VarPos" >= "TP/Split Dept Parallel VarPos") or ("TP/Coming Orig. VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Coming Targ. VarPos" >= "TP/Split Dept Parallel VarPos") or ("TP/Coming Targ. VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Coming Act. VarPos"; "TP/Coming Act. VarPos")
            {
                ApplicationArea = All;
            }
            field("HISTP/Coming Targ. VarPos"; "TP/Coming Targ. VarPos")
            {
                ApplicationArea = All;
            }
            field("HISTP/Leaving Orig. VarPos"; "TP/Leaving Orig. VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Leaving Orig. VarPos" < 0) or ("TP/Leaving Orig. VarPos" >= 56) then
                        Error(TgError010);

                    if ("TP/Leaving Orig. VarPos" = 0) then begin
                        "TP/Leaving Act. VarPos" := 0;
                        "TP/Leaving Targ. VarPos" := 0;
                    end;

                    if ("TP/Leaving Orig. VarPos" > 0) and ("TP/Leaving Orig. VarPos" <= 55) then begin
                        "TP/Leaving Act. VarPos" := "TP/Leaving Orig. VarPos" + 1;
                        "TP/Leaving Targ. VarPos" := "TP/Leaving Orig. VarPos" + 2;
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Leaving Orig. VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Leaving Targ. VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Leaving Targ. VarPos" <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Leaving Orig. VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Leaving Act. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Leaving Act. VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Leaving Targ. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Leaving Targ. VarPos" = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" = "TP/Break Orig. VarPos") or ("TP/Leaving Orig. VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Leaving Act. VarPos" = "TP/Break Orig. VarPos") or ("TP/Leaving Act. VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Leaving Targ. VarPos" = "TP/Break Orig. VarPos") or ("TP/Leaving Targ. VarPos" = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" = "TP/Break Act. VarPos") or ("TP/Leaving Orig. VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Leaving Act. VarPos" = "TP/Break Act. VarPos") or ("TP/Leaving Act. VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Leaving Targ. VarPos" = "TP/Break Act. VarPos") or ("TP/Leaving Targ. VarPos" = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" = "TP/Department Orig. VarPos") or ("TP/Leaving Orig. VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Leaving Act. VarPos" = "TP/Department Orig. VarPos") or ("TP/Leaving Act. VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Leaving Targ. VarPos" = "TP/Department Orig. VarPos") or ("TP/Leaving Targ. VarPos" = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" = "TP/Info Orig. VarPos") or ("TP/Leaving Orig. VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Leaving Act. VarPos" = "TP/Info Orig. VarPos") or ("TP/Leaving Act. VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Leaving Targ. VarPos" = "TP/Info Orig. VarPos") or ("TP/Leaving Targ. VarPos" = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" = "TP/Access Orig. VarPos") or ("TP/Leaving Orig. VarPos" = "TP/Access Orig. VarPos")) or
                               (("TP/Leaving Act. VarPos" = "TP/Access Orig. VarPos") or ("TP/Leaving Act. VarPos" = "TP/Access Orig. VarPos")) or
                               (("TP/Leaving Targ. VarPos" = "TP/Access Orig. VarPos") or ("TP/Leaving Targ. VarPos" = "TP/Access Orig. VarPos")) then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) or
                           ("TP/Order Beg. Orig. PAR VarPos" <> 0) or ("TP/Order End Orig. PAR VarPos" <> 0) or
                           ("TP/Order Beg. Orig. COL VarPos" <> 0) or ("TP/Order End Orig. COL VarPos" <> 0) or
                           ("TP/Quantity Header VarPos" <> 0) then
                            CheckFDCVarLen(LiMaxFDCPos);
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Leaving Orig. VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Leaving Targ. VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Leaving Targ. VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Leaving Orig. VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Leaving Targ. VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Leaving Targ. VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Leaving Orig. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Leaving Targ. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Leaving Targ. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Leaving Orig. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Leaving Targ. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Leaving Targ. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Leaving Orig. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Leaving Targ. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Leaving Targ. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Leaving Orig. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Leaving Targ. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Leaving Targ. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Leaving Orig. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Leaving Targ. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Leaving Targ. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Leaving Orig. VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Leaving Orig. VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Leaving Targ. VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Leaving Targ. VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Leaving Act. VarPos"; "TP/Leaving Act. VarPos")
            {
                ApplicationArea = All;
            }
            field("HISTP/Leaving Targ. VarPos"; "TP/Leaving Targ. VarPos")
            {
                ApplicationArea = All;
            }
            field("HISTP/Errand Orig. VarPos"; "TP/Errand Orig. VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Errand Orig. VarPos" < 0) or ("TP/Errand Orig. VarPos" >= 57) then
                        Error(TgError010);

                    if ("TP/Errand Orig. VarPos" > 0) and ("TP/Errand Orig. VarPos" <= 56) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Errand Orig. VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Errand Orig. VarPos" + 1 >= "TP/Coming Orig. VarPos") and ("TP/Errand Orig. VarPos" + 1 <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Errand Orig. VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Errand Orig. VarPos" + 1 >= "TP/Leaving Orig. VarPos") and ("TP/Errand Orig. VarPos" + 1 <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" = "TP/Break Orig. VarPos") or ("TP/Errand Orig. VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Errand Orig. VarPos" + 1 = "TP/Break Orig. VarPos") or ("TP/Errand Orig. VarPos" + 1 = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" = "TP/Break Act. VarPos") or ("TP/Errand Orig. VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Errand Orig. VarPos" + 1 = "TP/Break Act. VarPos") or ("TP/Errand Orig. VarPos" + 1 = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" = "TP/Department Orig. VarPos") or ("TP/Errand Orig. VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Errand Orig. VarPos" + 1 = "TP/Department Orig. VarPos") or ("TP/Errand Orig. VarPos" + 1 = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" = "TP/Info Orig. VarPos") or ("TP/Errand Orig. VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Errand Orig. VarPos" + 1 = "TP/Info Orig. VarPos") or ("TP/Errand Orig. VarPos" + 1 = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Errand Orig. VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Errand Orig. VarPos" + 1 = "TP/Access Orig. VarPos") then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) or
                           ("TP/Order Beg. Orig. PAR VarPos" <> 0) or ("TP/Order End Orig. PAR VarPos" <> 0) or
                           ("TP/Order Beg. Orig. COL VarPos" <> 0) or ("TP/Order End Orig. COL VarPos" <> 0) or
                           ("TP/Quantity Header VarPos" <> 0) then
                            CheckFDCVarLen(LiMaxFDCPos);
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Errand Orig. VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Errand Orig. VarPos" + 1 >= "TP/Order Beg.Orig. VarPos") and ("TP/Errand Orig. VarPos" + 1 <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Errand Orig. VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Errand Orig. VarPos" + 1 >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Errand Orig. VarPos" + 1 <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Errand Orig. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Errand Orig. VarPos" + 1 >= "TP/Order End Orig. PAR VarPos") and ("TP/Errand Orig. VarPos" + 1 <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Errand Orig. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Errand Orig. VarPos" + 1 >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Errand Orig. VarPos" + 1 <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Errand Orig. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Errand Orig. VarPos" + 1 >= "TP/Order End Orig. COL VarPos") and ("TP/Errand Orig. VarPos" + 1 <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" >= "TP/Quantity Header VarPos") and ("TP/Errand Orig. VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Errand Orig. VarPos" + 1 >= "TP/Quantity Header VarPos") and ("TP/Errand Orig. VarPos" + 1 <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Errand Orig. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Errand Orig. VarPos" + 1 >= "TP/Quantity AddInfo VarPos") and ("TP/Errand Orig. VarPos" + 1 <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Errand Orig. VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Errand Orig. VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Errand Orig. VarPos" + 1 >= "TP/Split Dept Parallel VarPos") and ("TP/Errand Orig. VarPos" + 1 <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Break Orig. VarPos"; "TP/Break Orig. VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Break Orig. VarPos" < 0) or ("TP/Break Orig. VarPos" >= 57) then
                        Error(TgError010);

                    if ("TP/Break Orig. VarPos" > 0) and ("TP/Break Orig. VarPos" <= 56) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Break Orig. VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Break Orig. VarPos" + 1 >= "TP/Coming Orig. VarPos") and ("TP/Break Orig. VarPos" + 1 <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Break Orig. VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Break Orig. VarPos" + 1 >= "TP/Leaving Orig. VarPos") and ("TP/Break Orig. VarPos" + 1 <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Break Orig. VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Break Orig. VarPos" + 1 = "TP/Errand Orig. VarPos") or ("TP/Break Orig. VarPos" + 1 = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" = "TP/Break Act. VarPos") or ("TP/Break Orig. VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Break Orig. VarPos" + 1 = "TP/Break Act. VarPos") or ("TP/Break Orig. VarPos" + 1 = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" = "TP/Department Orig. VarPos") or ("TP/Break Orig. VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Break Orig. VarPos" + 1 = "TP/Department Orig. VarPos") or ("TP/Break Orig. VarPos" + 1 = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" = "TP/Info Orig. VarPos") or ("TP/Break Orig. VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Break Orig. VarPos" + 1 = "TP/Info Orig. VarPos") or ("TP/Break Orig. VarPos" + 1 = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Break Orig. VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Break Orig. VarPos" + 1 = "TP/Access Orig. VarPos") then
                                if ("TP/Order Beg.Orig. VarPos" <> 0) or
                                   ("TP/Order Beg. Orig. PAR VarPos" <> 0) or ("TP/Order End Orig. PAR VarPos" <> 0) or
                                   ("TP/Order Beg. Orig. COL VarPos" <> 0) or ("TP/Order End Orig. COL VarPos" <> 0) or
                                   ("TP/Quantity Header VarPos" <> 0) then
                                    CheckFDCVarLen(LiMaxFDCPos);
                            Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Break Orig. VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Orig. VarPos" + 1 >= "TP/Order Beg.Orig. VarPos") and ("TP/Break Orig. VarPos" + 1 <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Break Orig. VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Orig. VarPos" + 1 >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Break Orig. VarPos" + 1 <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Break Orig. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Orig. VarPos" + 1 >= "TP/Order End Orig. PAR VarPos") and ("TP/Break Orig. VarPos" + 1 <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Break Orig. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Orig. VarPos" + 1 >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Break Orig. VarPos" + 1 <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Break Orig. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Orig. VarPos" + 1 >= "TP/Order End Orig. COL VarPos") and ("TP/Break Orig. VarPos" + 1 <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" >= "TP/Quantity Header VarPos") and ("TP/Break Orig. VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Orig. VarPos" + 1 >= "TP/Quantity Header VarPos") and ("TP/Break Orig. VarPos" + 1 <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Break Orig. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Break Orig. VarPos" + 1 >= "TP/Quantity AddInfo VarPos") and ("TP/Break Orig. VarPos" + 1 <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Break Orig. VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Break Orig. VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Break Orig. VarPos" + 1 >= "TP/Split Dept Parallel VarPos") and ("TP/Break Orig. VarPos" + 1 <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Break Act. VarPos"; "TP/Break Act. VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Break Act. VarPos" < 0) or ("TP/Break Act. VarPos" >= 57) then
                        Error(TgError010);

                    if ("TP/Break Act. VarPos" > 0) and ("TP/Break Act. VarPos" <= 56) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Break Act. VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Break Act. VarPos" + 1 >= "TP/Coming Orig. VarPos") and ("TP/Break Act. VarPos" + 1 <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Break Act. VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Break Act. VarPos" + 1 >= "TP/Leaving Orig. VarPos") and ("TP/Break Act. VarPos" + 1 <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Break Act. VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Break Act. VarPos" + 1 = "TP/Errand Orig. VarPos") or ("TP/Break Act. VarPos" + 1 = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" = "TP/Break Orig. VarPos") or ("TP/Break Act. VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Break Act. VarPos" + 1 = "TP/Break Orig. VarPos") or ("TP/Break Act. VarPos" + 1 = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" = "TP/Department Orig. VarPos") or ("TP/Break Act. VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Break Act. VarPos" + 1 = "TP/Department Orig. VarPos") or ("TP/Break Act. VarPos" + 1 = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" = "TP/Info Orig. VarPos") or ("TP/Break Act. VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Break Act. VarPos" + 1 = "TP/Info Orig. VarPos") or ("TP/Break Act. VarPos" + 1 = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Break Act. VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Break Act. VarPos" + 1 = "TP/Access Orig. VarPos") then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) or
                           ("TP/Order Beg. Orig. PAR VarPos" <> 0) or ("TP/Order End Orig. PAR VarPos" <> 0) or
                           ("TP/Order Beg. Orig. COL VarPos" <> 0) or ("TP/Order End Orig. COL VarPos" <> 0) or
                           ("TP/Quantity Header VarPos" <> 0) then
                            CheckFDCVarLen(LiMaxFDCPos);
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Break Act. VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Act. VarPos" + 1 >= "TP/Order Beg.Orig. VarPos") and ("TP/Break Act. VarPos" + 1 <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Break Act. VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Act. VarPos" + 1 >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Break Act. VarPos" + 1 <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Break Act. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Act. VarPos" + 1 >= "TP/Order End Orig. PAR VarPos") and ("TP/Break Act. VarPos" + 1 <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Break Act. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Act. VarPos" + 1 >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Break Act. VarPos" + 1 <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Break Act. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Act. VarPos" + 1 >= "TP/Order End Orig. COL VarPos") and ("TP/Break Act. VarPos" + 1 <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" >= "TP/Quantity Header VarPos") and ("TP/Break Act. VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Break Act. VarPos" + 1 >= "TP/Quantity Header VarPos") and ("TP/Break Act. VarPos" + 1 <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Break Act. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Break Act. VarPos" + 1 >= "TP/Quantity AddInfo VarPos") and ("TP/Break Act. VarPos" + 1 <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Break Act. VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Break Act. VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Break Act. VarPos" + 1 >= "TP/Split Dept Parallel VarPos") and ("TP/Break Act. VarPos" + 1 <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Department Orig. VarPos"; "TP/Department Orig. VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Department Orig. VarPos" < 0) or ("TP/Department Orig. VarPos" >= 57) then
                        Error(TgError010);

                    if ("TP/Department Orig. VarPos" > 0) and ("TP/Department Orig. VarPos" <= 56) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Department Orig. VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Department Orig. VarPos" + 1 >= "TP/Coming Orig. VarPos") and ("TP/Department Orig. VarPos" + 1 <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Department Orig. VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Department Orig. VarPos" + 1 >= "TP/Leaving Orig. VarPos") and ("TP/Department Orig. VarPos" + 1 <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Department Orig. VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Department Orig. VarPos" + 1 = "TP/Errand Orig. VarPos") or ("TP/Department Orig. VarPos" + 1 = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" = "TP/Break Orig. VarPos") or ("TP/Department Orig. VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Department Orig. VarPos" + 1 = "TP/Break Orig. VarPos") or ("TP/Department Orig. VarPos" + 1 = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" = "TP/Break Act. VarPos") or ("TP/Department Orig. VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Department Orig. VarPos" + 1 = "TP/Break Act. VarPos") or ("TP/Department Orig. VarPos" + 1 = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" = "TP/Info Orig. VarPos") or ("TP/Department Orig. VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Department Orig. VarPos" + 1 = "TP/Info Orig. VarPos") or ("TP/Department Orig. VarPos" + 1 = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Department Orig. VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Department Orig. VarPos" + 1 = "TP/Access Orig. VarPos") then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) or
                           ("TP/Order Beg. Orig. PAR VarPos" <> 0) or ("TP/Order End Orig. PAR VarPos" <> 0) or
                           ("TP/Order Beg. Orig. COL VarPos" <> 0) or ("TP/Order End Orig. COL VarPos" <> 0) or
                           ("TP/Quantity Header VarPos" <> 0) then
                            CheckFDCVarLen(LiMaxFDCPos);
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Department Orig. VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Department Orig. VarPos" + 1 >= "TP/Order Beg.Orig. VarPos") and ("TP/Department Orig. VarPos" + 1 <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Department Orig. VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Department Orig. VarPos" + 1 >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Department Orig. VarPos" + 1 <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Department Orig. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Department Orig. VarPos" + 1 >= "TP/Order End Orig. PAR VarPos") and ("TP/Department Orig. VarPos" + 1 <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Department Orig. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Department Orig. VarPos" + 1 >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Department Orig. VarPos" + 1 <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Department Orig. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Department Orig. VarPos" + 1 >= "TP/Order End Orig. COL VarPos") and ("TP/Department Orig. VarPos" + 1 <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" >= "TP/Quantity Header VarPos") and ("TP/Department Orig. VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Department Orig. VarPos" + 1 >= "TP/Quantity Header VarPos") and ("TP/Department Orig. VarPos" + 1 <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Department Orig. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Department Orig. VarPos" + 1 >= "TP/Quantity AddInfo VarPos") and ("TP/Department Orig. VarPos" + 1 <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Department Orig. VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Department Orig. VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Department Orig. VarPos" + 1 >= "TP/Split Dept Parallel VarPos") and ("TP/Department Orig. VarPos" + 1 <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Info Orig. VarPos"; "TP/Info Orig. VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Info Orig. VarPos" < 0) or ("TP/Coming Orig. VarPos" >= 56) then
                        Error(TgError010);

                    if ("TP/Info Orig. VarPos" > 0) and ("TP/Info Orig. VarPos" <= 55) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Info Orig. VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Info Orig. VarPos" + 2 >= "TP/Coming Orig. VarPos") and ("TP/Info Orig. VarPos" + 2 <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Info Orig. VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Info Orig. VarPos" + 2 >= "TP/Leaving Orig. VarPos") and ("TP/Info Orig. VarPos" + 2 <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Info Orig. VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Info Orig. VarPos" + 2 = "TP/Errand Orig. VarPos") or ("TP/Info Orig. VarPos" + 2 = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" = "TP/Break Orig. VarPos") or ("TP/Info Orig. VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Info Orig. VarPos" + 2 = "TP/Break Orig. VarPos") or ("TP/Info Orig. VarPos" + 2 = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" = "TP/Break Act. VarPos") or ("TP/Info Orig. VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Info Orig. VarPos" + 2 = "TP/Break Act. VarPos") or ("TP/Info Orig. VarPos" + 2 = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" = "TP/Department Orig. VarPos") or ("TP/Info Orig. VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Info Orig. VarPos" + 2 = "TP/Department Orig. VarPos") or ("TP/Info Orig. VarPos" + 2 = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Info Orig. VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Info Orig. VarPos" + 1 = "TP/Access Orig. VarPos") or
                               ("TP/Info Orig. VarPos" + 2 = "TP/Access Orig. VarPos") then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) or
                           ("TP/Order Beg. Orig. PAR VarPos" <> 0) or ("TP/Order End Orig. PAR VarPos" <> 0) or
                           ("TP/Order Beg. Orig. COL VarPos" <> 0) or ("TP/Order End Orig. COL VarPos" <> 0) or
                           ("TP/Quantity Header VarPos" <> 0) then
                            CheckFDCVarLen(LiMaxFDCPos);
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Info Orig. VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Info Orig. VarPos" + 2 >= "TP/Order Beg.Orig. VarPos") and ("TP/Info Orig. VarPos" + 2 <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Info Orig. VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Info Orig. VarPos" + 2 >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Info Orig. VarPos" + 2 <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Info Orig. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Info Orig. VarPos" + 2 >= "TP/Order End Orig. PAR VarPos") and ("TP/Info Orig. VarPos" + 2 <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Info Orig. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Info Orig. VarPos" + 2 >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Info Orig. VarPos" + 2 <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Info Orig. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Info Orig. VarPos" + 2 >= "TP/Order End Orig. COL VarPos") and ("TP/Info Orig. VarPos" + 2 <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" >= "TP/Quantity Header VarPos") and ("TP/Info Orig. VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Info Orig. VarPos" + 2 >= "TP/Quantity Header VarPos") and ("TP/Info Orig. VarPos" + 2 <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Info Orig. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Info Orig. VarPos" + 2 >= "TP/Quantity AddInfo VarPos") and ("TP/Info Orig. VarPos" + 2 <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Info Orig. VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Info Orig. VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Info Orig. VarPos" + 2 >= "TP/Split Dept Parallel VarPos") and ("TP/Info Orig. VarPos" + 2 <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Access Orig. VarPos"; "TP/Access Orig. VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Access Orig. VarPos" < 0) or ("TP/Access Orig. VarPos" >= 57) then
                        Error(TgError010);

                    if ("TP/Access Orig. VarPos" > 0) and ("TP/Access Orig. VarPos" <= 56) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Access Orig. VarPos" <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Access Orig. VarPos" <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Access Orig. VarPos" = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" = "TP/Break Orig. VarPos") or ("TP/Access Orig. VarPos" = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" = "TP/Break Act. VarPos") or ("TP/Access Orig. VarPos" = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" = "TP/Department Orig. VarPos") or ("TP/Access Orig. VarPos" = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" >= "TP/Info Orig. VarPos") and ("TP/Access Orig. VarPos" <= "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) or
                           ("TP/Order Beg. Orig. PAR VarPos" <> 0) or ("TP/Order End Orig. PAR VarPos" <> 0) or
                           ("TP/Order Beg. Orig. COL VarPos" <> 0) or ("TP/Order End Orig. COL VarPos" <> 0) or
                           ("TP/Quantity Header VarPos" <> 0) then
                            CheckFDCVarLen(LiMaxFDCPos);
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Access Orig. VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" + 1 >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Access Orig. VarPos" + 1 <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Access Orig. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Access Orig. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Access Orig. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" >= "TP/Quantity Header VarPos") and ("TP/Access Orig. VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Access Orig. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Access Orig. VarPos" = "TP/Split Dept Parallel VarPos") or ("TP/Access Orig. VarPos" = "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Order Beg.Orig. VarPos"; "TP/Order Beg.Orig. VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Order Beg.Orig. VarPos" <> 0) then
                        CheckFDCVarLen(LiMaxFDCPos);

                    if ("TP/Order Beg.Orig. VarPos" < 0) or ("TP/Order Beg.Orig. VarPos" >= (57 - LiMaxFDCPos)) then
                        Error(TgError010);

                    if ("TP/Order Beg.Orig. VarPos" > 0) and ("TP/Order Beg.Orig. VarPos" <= (57 - LiMaxFDCPos)) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Order Beg.Orig. VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos >= "TP/Coming Orig. VarPos") and ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                            if CheckFDCVarPos("TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos, 'COMING') then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Order Beg.Orig. VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos >= "TP/Leaving Orig. VarPos") and ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                            if CheckFDCVarPos("TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos, 'LEAVING') then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" = "TP/Errand Orig. VarPos") or ("TP/Order Beg.Orig. VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos") or ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos, 'ERRAND') then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" = "TP/Break Orig. VarPos") or ("TP/Order Beg.Orig. VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos") or ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos, 'BREAKORIG') then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" = "TP/Break Act. VarPos") or ("TP/Order Beg.Orig. VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos") or ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos, 'BREAKACT') then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" = "TP/Department Orig. VarPos") or ("TP/Order Beg.Orig. VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos") or ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos, 'DEPARTMENT') then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" = "TP/Info Orig. VarPos") or ("TP/Order Beg.Orig. VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos") or ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                            if CheckFDCVarPos("TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos, 'INFO') then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Order Beg.Orig. VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos = "TP/Access Orig. VarPos") then
                                Error(TgError018, "TP/Access Orig. VarPos");
                            if CheckFDCVarPos("TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos, 'ACCESS') then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Order Beg.Orig. VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Order Beg.Orig. VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos >= "TP/Order End Orig. PAR VarPos") and ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Order Beg.Orig. VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Order Beg.Orig. VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos >= "TP/Order End Orig. COL VarPos") and ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" >= "TP/Quantity Header VarPos") and ("TP/Order Beg.Orig. VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos >= "TP/Quantity Header VarPos") and ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Order Beg.Orig. VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos >= "TP/Quantity AddInfo VarPos") and ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                            if CheckFDCVarPos("TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos, 'ADDINFO') then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Order Beg.Orig. VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Order Beg.Orig. VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos >= "TP/Split Dept Parallel VarPos") and ("TP/Order Beg.Orig. VarPos" + LiMaxFDCPos <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos, 'SPLITDEPT') then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Order Beg. Orig. PAR VarPos"; "TP/Order Beg. Orig. PAR VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then
                        CheckFDCVarLen(LiMaxFDCPos);

                    if ("TP/Order Beg. Orig. PAR VarPos" < 0) or ("TP/Order Beg. Orig. PAR VarPos" >= (57 - LiMaxFDCPos)) then
                        Error(TgError010);

                    if ("TP/Order Beg. Orig. PAR VarPos" > 0) and ("TP/Order Beg. Orig. PAR VarPos" <= (57 - LiMaxFDCPos)) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Order Beg. Orig. PAR VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Coming Orig. VarPos") and ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                            if CheckFDCVarPos("TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos, 'COMING') then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Order Beg. Orig. PAR VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Leaving Orig. VarPos") and ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                            if CheckFDCVarPos("TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos, 'LEAVING') then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" = "TP/Errand Orig. VarPos") or ("TP/Order Beg. Orig. PAR VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos") or ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos, 'ERRAND') then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" = "TP/Break Orig. VarPos") or ("TP/Order Beg. Orig. PAR VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos") or ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos, 'BREAKORIG') then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" = "TP/Break Act. VarPos") or ("TP/Order Beg. Orig. PAR VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos") or ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos, 'BREAKACT') then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" = "TP/Department Orig. VarPos") or ("TP/Order Beg. Orig. PAR VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos") or ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos, 'DEPARTMENT') then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" = "TP/Info Orig. VarPos") or ("TP/Order Beg. Orig. PAR VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos") or ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                            if CheckFDCVarPos("TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos, 'INFO') then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Order Beg. Orig. PAR VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos = "TP/Access Orig. VarPos") then
                                Error(TgError018, "TP/Access Orig. VarPos");
                            if CheckFDCVarPos("TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos, 'ACCESS') then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Order Beg. Orig. PAR VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Order Beg.Orig. VarPos") and ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Order Beg. Orig. PAR VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Order End Orig. PAR VarPos") and ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Order Beg. Orig. PAR VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Order Beg. Orig. PAR VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Order End Orig. COL VarPos") and ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" >= "TP/Quantity Header VarPos") and ("TP/Order Beg. Orig. PAR VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Quantity Header VarPos") and ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Order Beg. Orig. PAR VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Quantity AddInfo VarPos") and ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                            if CheckFDCVarPos("TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos, 'ADDINFO') then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. PAR VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Order Beg. Orig. PAR VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Split Dept Parallel VarPos") and ("TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos, 'SPLITDEPT') then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Order End Orig. PAR VarPos"; "TP/Order End Orig. PAR VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if "TP/Order End Orig. PAR VarPos" <> 0 then
                        CheckFDCVarLen(LiMaxFDCPos);

                    if ("TP/Order End Orig. PAR VarPos" < 0) or ("TP/Order End Orig. PAR VarPos" >= (57 - LiMaxFDCPos)) then
                        Error(TgError010);

                    if ("TP/Order End Orig. PAR VarPos" > 0) and ("TP/Order End Orig. PAR VarPos" <= (57 - LiMaxFDCPos)) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Order End Orig. PAR VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Coming Orig. VarPos") and ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                            if CheckFDCVarPos("TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos, 'COMING') then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Order End Orig. PAR VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Leaving Orig. VarPos") and ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                            if CheckFDCVarPos("TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos, 'LEAVING') then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" = "TP/Errand Orig. VarPos") or ("TP/Order End Orig. PAR VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos") or ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos, 'ERRAND') then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" = "TP/Break Orig. VarPos") or ("TP/Order End Orig. PAR VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos") or ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos, 'BREAKORIG') then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" = "TP/Break Act. VarPos") or ("TP/Order End Orig. PAR VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos") or ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos, 'BREAKACT') then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" = "TP/Department Orig. VarPos") or ("TP/Order End Orig. PAR VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos") or ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos, 'DEPARTMENT') then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" = "TP/Info Orig. VarPos") or ("TP/Order End Orig. PAR VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos") or ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                            if CheckFDCVarPos("TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos, 'INFO') then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Order End Orig. PAR VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos = "TP/Access Orig. VarPos") then
                                Error(TgError018, "TP/Access Orig. VarPos");
                            if CheckFDCVarPos("TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos, 'ACCESS') then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Order End Orig. PAR VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Order Beg.Orig. VarPos") and ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Order End Orig. PAR VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Order End Orig. PAR VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Order End Orig. PAR VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Order End Orig. COL VarPos") and ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" >= "TP/Quantity Header VarPos") and ("TP/Order End Orig. PAR VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Quantity Header VarPos") and ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Order End Orig. PAR VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Quantity AddInfo VarPos") and ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                            if CheckFDCVarPos("TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos, 'ADDINFO') then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Order End Orig. PAR VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Order End Orig. PAR VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos >= "TP/Split Dept Parallel VarPos") and ("TP/Order End Orig. PAR VarPos" + LiMaxFDCPos <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                            if CheckFDCVarPos("TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos, 'SPLITDEPT') then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Order Beg. Orig. COL VarPos"; "TP/Order Beg. Orig. COL VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Order Beg. Orig. COL VarPos" <> 0) then
                        CheckFDCVarLen(LiMaxFDCPos);

                    if ("TP/Order Beg. Orig. COL VarPos" < 0) or ("TP/Order Beg. Orig. COL VarPos" >= (57 - LiMaxFDCPos)) then
                        Error(TgError010);

                    if ("TP/Order Beg. Orig. COL VarPos" > 0) and ("TP/Order Beg. Orig. COL VarPos" <= (57 - LiMaxFDCPos)) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Order Beg. Orig. COL VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos >= "TP/Coming Orig. VarPos") and ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                            if CheckFDCVarPos("TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos, 'COMING') then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Order Beg. Orig. COL VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos >= "TP/Leaving Orig. VarPos") and ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                            if CheckFDCVarPos("TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos, 'LEAVING') then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" = "TP/Errand Orig. VarPos") or ("TP/Order Beg. Orig. COL VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos") or ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos, 'ERRAND') then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" = "TP/Break Orig. VarPos") or ("TP/Order Beg. Orig. COL VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos") or ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos, 'BREAKORIG') then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" = "TP/Break Act. VarPos") or ("TP/Order Beg. Orig. COL VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos") or ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos, 'BREAKACT') then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" = "TP/Department Orig. VarPos") or ("TP/Order Beg. Orig. COL VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos") or ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos, 'DEPARTMENT') then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" = "TP/Info Orig. VarPos") or ("TP/Order Beg. Orig. COL VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos") or ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                            if CheckFDCVarPos("TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos, 'INFO') then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Order Beg. Orig. COL VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos = "TP/Access Orig. VarPos") then
                                Error(TgError018, "TP/Access Orig. VarPos");
                            if CheckFDCVarPos("TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos, 'ACCESS') then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Order Beg. Orig. COL VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos >= "TP/Order Beg.Orig. VarPos") and ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Order Beg. Orig. COL VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Order Beg. Orig. COL VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos >= "TP/Order End Orig. PAR VarPos") and ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Order Beg. Orig. COL VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos >= "TP/Order End Orig. COL VarPos") and ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" >= "TP/Quantity Header VarPos") and ("TP/Order Beg. Orig. COL VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos >= "TP/Quantity Header VarPos") and ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Order Beg. Orig. COL VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos >= "TP/Quantity AddInfo VarPos") and ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                            if CheckFDCVarPos("TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos, 'ADDINFO') then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Order Beg. Orig. COL VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Order Beg. Orig. COL VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos >= "TP/Split Dept Parallel VarPos") and ("TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                            if CheckFDCVarPos("TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos, 'SPLITDEPT') then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Order End Orig. COL VarPos"; "TP/Order End Orig. COL VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Order End Orig. COL VarPos" <> 0) then
                        CheckFDCVarLen(LiMaxFDCPos);

                    if ("TP/Order End Orig. COL VarPos" < 0) or ("TP/Order End Orig. COL VarPos" >= (57 - LiMaxFDCPos)) then
                        Error(TgError010);

                    if ("TP/Order End Orig. COL VarPos" > 0) and ("TP/Order End Orig. COL VarPos" <= (57 - LiMaxFDCPos)) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Order End Orig. COL VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos >= "TP/Coming Orig. VarPos") and ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                            if CheckFDCVarPos("TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos, 'COMING') then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Order End Orig. COL VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos >= "TP/Leaving Orig. VarPos") and ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                            if CheckFDCVarPos("TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos, 'LEAVING') then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" = "TP/Errand Orig. VarPos") or ("TP/Order End Orig. COL VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos") or ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos, 'ERRAND') then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" = "TP/Break Orig. VarPos") or ("TP/Order End Orig. COL VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos") or ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos, 'BREAKORIG') then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" = "TP/Break Act. VarPos") or ("TP/Order End Orig. COL VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos") or ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos, 'BREAKACT') then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" = "TP/Department Orig. VarPos") or ("TP/Order End Orig. COL VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos") or ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos, 'DEPARTMENT') then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" = "TP/Info Orig. VarPos") or ("TP/Order End Orig. COL VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos") or ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos, 'INFO') then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 1);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Order End Orig. COL VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos = "TP/Access Orig. VarPos") then
                                Error(TgError018, "TP/Access Orig. VarPos");
                            if CheckFDCVarPos("TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos, 'ACCESS') then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Order End Orig. COL VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos >= "TP/Order Beg.Orig. VarPos") and ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Order End Orig. COL VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Order End Orig. COL VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos >= "TP/Order End Orig. PAR VarPos") and ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Order End Orig. COL VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" >= "TP/Quantity Header VarPos") and ("TP/Order End Orig. COL VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos >= "TP/Quantity Header VarPos") and ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Order End Orig. COL VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos >= "TP/Quantity AddInfo VarPos") and ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                            if CheckFDCVarPos("TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos, 'ADDINFO') then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Order End Orig. COL VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Order End Orig. COL VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Order End Orig. COL VarPos" + LiMaxFDCPos >= "TP/Split Dept Parallel VarPos") and ("TP/Order End Orig. COL VarPos" + LiMaxFDCPos <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + LiMaxFDCPos);
                            if CheckFDCVarPos("TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos, 'SPLITDEPT') then
                                Error(TgError011, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + LiMaxFDCPos);
                        end;
                    end;
                end;
            }
            field("HISTP/Quantity Header VarPos"; "TP/Quantity Header VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Quantity Header VarPos" <> 0) then
                        CheckFDCVarLen(LiMaxFDCPos);

                    if ("TP/Quantity Header VarPos" < 0) or ("TP/Quantity Header VarPos" >= (57 - LiMaxFDCPos)) then
                        Error(TgError010);

                    if ("TP/Quantity Header VarPos" > 0) and ("TP/Quantity Header VarPos" <= (57 - LiMaxFDCPos)) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Quantity Header VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos >= "TP/Coming Orig. VarPos") and ("TP/Quantity Header VarPos" + LiMaxFDCPos <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                            if CheckFDCVarPos("TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos, 'COMING') then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Quantity Header VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos >= "TP/Leaving Orig. VarPos") and ("TP/Quantity Header VarPos" + LiMaxFDCPos <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                            if CheckFDCVarPos("TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos, 'LEAVING') then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" = "TP/Errand Orig. VarPos") or ("TP/Quantity Header VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos") or ("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos, 'ERRAND') then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" = "TP/Break Orig. VarPos") or ("TP/Quantity Header VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos") or ("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos, 'BREAKORIG') then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" = "TP/Break Act. VarPos") or ("TP/Quantity Header VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos") or ("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                            if CheckFDCVarPos("TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos, 'BREAKACT') then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" = "TP/Department Orig. VarPos") or ("TP/Quantity Header VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos") or ("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos, 'DEPARTMENT') then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" = "TP/Info Orig. VarPos") or ("TP/Quantity Header VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos") or ("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 1);
                            if CheckFDCVarPos("TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos, 'INFO') then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 1);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if ("TP/Quantity Header VarPos" = "TP/Access Orig. VarPos") or
                               ("TP/Quantity Header VarPos" + LiMaxFDCPos = "TP/Access Orig. VarPos") then
                                Error(TgError018, "TP/Access Orig. VarPos");
                            if CheckFDCVarPos("TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos, 'ACCESS') then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Quantity Header VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos >= "TP/Order Beg.Orig. VarPos") and ("TP/Quantity Header VarPos" + LiMaxFDCPos <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Quantity Header VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Quantity Header VarPos" + LiMaxFDCPos <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Quantity Header VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos >= "TP/Order End Orig. PAR VarPos") and ("TP/Quantity Header VarPos" + LiMaxFDCPos <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Quantity Header VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Quantity Header VarPos" + LiMaxFDCPos <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Quantity Header VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos >= "TP/Order End Orig. COL VarPos") and ("TP/Quantity Header VarPos" + LiMaxFDCPos <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Quantity Header VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos >= "TP/Quantity AddInfo VarPos") and ("TP/Quantity Header VarPos" + LiMaxFDCPos <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                            if CheckFDCVarPos("TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos, 'ADDINFO') then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Quantity Header VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Quantity Header VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Quantity Header VarPos" + LiMaxFDCPos >= "TP/Split Dept Parallel VarPos") and ("TP/Quantity Header VarPos" + LiMaxFDCPos <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                            if CheckFDCVarPos("TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos, 'SPLITDEPT') then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + 1);
                        end;
                    end;
                end;
            }
            field("HISTP/Quantity AddInfo VarPos"; "TP/Quantity AddInfo VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Quantity AddInfo VarPos" < 0) or ("TP/Quantity AddInfo VarPos" >= 53) then
                        Error(TgError010);

                    if ("TP/Quantity AddInfo VarPos" > 0) and ("TP/Quantity AddInfo VarPos" <= 52) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Quantity AddInfo VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Quantity AddInfo VarPos" + 6 >= "TP/Coming Orig. VarPos") and ("TP/Quantity AddInfo VarPos" + 6 <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Quantity AddInfo VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Quantity AddInfo VarPos" + 6 >= "TP/Leaving Orig. VarPos") and ("TP/Quantity AddInfo VarPos" + 6 <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" = "TP/Errand Orig. VarPos") or ("TP/Quantity AddInfo VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Quantity AddInfo VarPos" + 6 = "TP/Errand Orig. VarPos") or ("TP/Quantity AddInfo VarPos" + 6 = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" = "TP/Break Orig. VarPos") or ("TP/Quantity AddInfo VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Quantity AddInfo VarPos" + 6 = "TP/Break Orig. VarPos") or ("TP/Quantity AddInfo VarPos" + 6 = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" = "TP/Break Act. VarPos") or ("TP/Quantity AddInfo VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Quantity AddInfo VarPos" + 6 = "TP/Break Act. VarPos") or ("TP/Quantity AddInfo VarPos" + 6 = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" = "TP/Department Orig. VarPos") or ("TP/Quantity AddInfo VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Quantity AddInfo VarPos" + 6 = "TP/Department Orig. VarPos") or ("TP/Quantity AddInfo VarPos" + 6 = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" = "TP/Info Orig. VarPos") or ("TP/Quantity AddInfo VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Quantity AddInfo VarPos" + 6 = "TP/Info Orig. VarPos") or ("TP/Quantity AddInfo VarPos" + 6 = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 1);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" = "TP/Access Orig. VarPos") or ("TP/Quantity AddInfo VarPos" = "TP/Access Orig. VarPos")) or
                               (("TP/Quantity AddInfo VarPos" + 6 = "TP/Access Orig. VarPos") or ("TP/Quantity AddInfo VarPos" + 6 = "TP/Access Orig. VarPos")) then
                                Error(TgError018, "TP/Access Orig. VarPos");
                            if CheckFDCVarPos("TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6, 'ACCESS') then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) or
                           ("TP/Order Beg. Orig. PAR VarPos" <> 0) or ("TP/Order End Orig. PAR VarPos" <> 0) or
                           ("TP/Order Beg. Orig. COL VarPos" <> 0) or ("TP/Order End Orig. COL VarPos" <> 0) or
                           ("TP/Quantity Header VarPos" <> 0) then
                            CheckFDCVarLen(LiMaxFDCPos);
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Quantity AddInfo VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity AddInfo VarPos" + 6 >= "TP/Order Beg.Orig. VarPos") and ("TP/Quantity AddInfo VarPos" + 6 <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Quantity AddInfo VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity AddInfo VarPos" + 6 >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Quantity AddInfo VarPos" + 6 <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Quantity AddInfo VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity AddInfo VarPos" + 6 >= "TP/Order End Orig. PAR VarPos") and ("TP/Quantity AddInfo VarPos" + 6 <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Quantity AddInfo VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity AddInfo VarPos" + 6 >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Quantity AddInfo VarPos" + 6 <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Quantity AddInfo VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity AddInfo VarPos" + 6 >= "TP/Order End Orig. COL VarPos") and ("TP/Quantity AddInfo VarPos" + 6 <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" >= "TP/Quantity Header VarPos") and ("TP/Quantity AddInfo VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Quantity AddInfo VarPos" + 6 >= "TP/Quantity Header VarPos") and ("TP/Quantity AddInfo VarPos" + 6 <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Split Dept Parallel VarPos" <> 0) then begin
                            if (("TP/Quantity AddInfo VarPos" >= "TP/Split Dept Parallel VarPos") and ("TP/Quantity AddInfo VarPos" <= "TP/Split Dept Parallel VarPos" + 1)) or
                               (("TP/Quantity AddInfo VarPos" + 6 >= "TP/Split Dept Parallel VarPos") and ("TP/Quantity AddInfo VarPos" + 6 <= "TP/Split Dept Parallel VarPos" + 1)) then
                                Error(TgError026, "TP/Split Dept Parallel VarPos", "TP/Split Dept Parallel VarPos" + LiMaxFDCPos);
                        end;
                    end;
                end;
            }
            field("HISTP/Split Dept Parallel VarPos"; "TP/Split Dept Parallel VarPos")
            {
                ApplicationArea = All;

                trigger OnValidate()
                var
                    LiMaxFDCPos: Integer;
                begin
                    if ("TP/Split Dept Parallel VarPos" < 0) or ("TP/Split Dept Parallel VarPos" >= 57) then
                        Error(TgError010);

                    if ("TP/Split Dept Parallel VarPos" > 0) and ("TP/Split Dept Parallel VarPos" <= 56) then begin
                        if ("TP/Coming Orig. VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" >= "TP/Coming Orig. VarPos") and ("TP/Split Dept Parallel VarPos" <= "TP/Coming Targ. VarPos")) or
                               (("TP/Split Dept Parallel VarPos" + 1 >= "TP/Coming Orig. VarPos") and ("TP/Split Dept Parallel VarPos" + 1 <= "TP/Coming Targ. VarPos")) then
                                Error(TgError011, "TP/Coming Orig. VarPos", "TP/Coming Targ. VarPos");
                        end;
                        if ("TP/Leaving Orig. VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" >= "TP/Leaving Orig. VarPos") and ("TP/Split Dept Parallel VarPos" <= "TP/Leaving Targ. VarPos")) or
                               (("TP/Split Dept Parallel VarPos" + 1 >= "TP/Leaving Orig. VarPos") and ("TP/Split Dept Parallel VarPos" + 1 <= "TP/Leaving Targ. VarPos")) then
                                Error(TgError012, "TP/Leaving Orig. VarPos", "TP/Leaving Targ. VarPos");
                        end;
                        if ("TP/Errand Orig. VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" = "TP/Errand Orig. VarPos") or ("TP/Split Dept Parallel VarPos" = "TP/Errand Orig. VarPos" + 1)) or
                               (("TP/Split Dept Parallel VarPos" + 1 = "TP/Errand Orig. VarPos") or ("TP/Split Dept Parallel VarPos" + 1 = "TP/Errand Orig. VarPos" + 1)) then
                                Error(TgError013, "TP/Errand Orig. VarPos", "TP/Errand Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Orig. VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" = "TP/Break Orig. VarPos") or ("TP/Split Dept Parallel VarPos" = "TP/Break Orig. VarPos" + 1)) or
                               (("TP/Split Dept Parallel VarPos" + 1 = "TP/Break Orig. VarPos") or ("TP/Split Dept Parallel VarPos" + 1 = "TP/Break Orig. VarPos" + 1)) then
                                Error(TgError014, "TP/Break Orig. VarPos", "TP/Break Orig. VarPos" + 1);
                        end;
                        if ("TP/Break Act. VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" = "TP/Break Act. VarPos") or ("TP/Split Dept Parallel VarPos" = "TP/Break Act. VarPos" + 1)) or
                               (("TP/Split Dept Parallel VarPos" + 1 = "TP/Break Act. VarPos") or ("TP/Split Dept Parallel VarPos" + 1 = "TP/Break Act. VarPos" + 1)) then
                                Error(TgError015, "TP/Break Act. VarPos", "TP/Break Act. VarPos" + 1);
                        end;
                        if ("TP/Department Orig. VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" = "TP/Department Orig. VarPos") or ("TP/Split Dept Parallel VarPos" = "TP/Department Orig. VarPos" + 1)) or
                               (("TP/Split Dept Parallel VarPos" + 1 = "TP/Department Orig. VarPos") or ("TP/Split Dept Parallel VarPos" + 1 = "TP/Department Orig. VarPos" + 1)) then
                                Error(TgError016, "TP/Department Orig. VarPos", "TP/Department Orig. VarPos" + 1);
                        end;
                        if ("TP/Info Orig. VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" = "TP/Info Orig. VarPos") or ("TP/Split Dept Parallel VarPos" = "TP/Info Orig. VarPos" + 2)) or
                               (("TP/Split Dept Parallel VarPos" + 1 = "TP/Info Orig. VarPos") or ("TP/Split Dept Parallel VarPos" + 1 = "TP/Info Orig. VarPos" + 2)) then
                                Error(TgError017, "TP/Info Orig. VarPos", "TP/Info Orig. VarPos" + 2);
                        end;
                        if ("TP/Access Orig. VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" = "TP/Access Orig. VarPos") or ("TP/Split Dept Parallel VarPos" = "TP/Access Orig. VarPos")) or
                               (("TP/Split Dept Parallel VarPos" + 1 = "TP/Access Orig. VarPos") or ("TP/Split Dept Parallel VarPos" + 1 = "TP/Access Orig. VarPos")) then
                                Error(TgError018, "TP/Access Orig. VarPos");
                        end;
                        if ("TP/Order Beg.Orig. VarPos" <> 0) or
                           ("TP/Order Beg. Orig. PAR VarPos" <> 0) or ("TP/Order End Orig. PAR VarPos" <> 0) or
                           ("TP/Order Beg. Orig. COL VarPos" <> 0) or ("TP/Order End Orig. COL VarPos" <> 0) or
                           ("TP/Quantity Header VarPos" <> 0) then
                            CheckFDCVarLen(LiMaxFDCPos);
                        if ("TP/Order Beg.Orig. VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" >= "TP/Order Beg.Orig. VarPos") and ("TP/Split Dept Parallel VarPos" <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) or
                               (("TP/Split Dept Parallel VarPos" + 1 >= "TP/Order Beg.Orig. VarPos") and ("TP/Split Dept Parallel VarPos" + 1 <= "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos)) then
                                Error(TgError019, "TP/Order Beg.Orig. VarPos", "TP/Order Beg.Orig. VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Split Dept Parallel VarPos" <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Split Dept Parallel VarPos" + 1 >= "TP/Order Beg. Orig. PAR VarPos") and ("TP/Split Dept Parallel VarPos" + 1 <= "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError020, "TP/Order Beg. Orig. PAR VarPos", "TP/Order Beg. Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. PAR VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" >= "TP/Order End Orig. PAR VarPos") and ("TP/Split Dept Parallel VarPos" <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) or
                               (("TP/Split Dept Parallel VarPos" + 1 >= "TP/Order End Orig. PAR VarPos") and ("TP/Split Dept Parallel VarPos" + 1 <= "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos)) then
                                Error(TgError021, "TP/Order End Orig. PAR VarPos", "TP/Order End Orig. PAR VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order Beg. Orig. COL VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Split Dept Parallel VarPos" <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Split Dept Parallel VarPos" + 1 >= "TP/Order Beg. Orig. COL VarPos") and ("TP/Split Dept Parallel VarPos" + 1 <= "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError022, "TP/Order Beg. Orig. COL VarPos", "TP/Order Beg. Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Order End Orig. COL VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" >= "TP/Order End Orig. COL VarPos") and ("TP/Split Dept Parallel VarPos" <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) or
                               (("TP/Split Dept Parallel VarPos" + 1 >= "TP/Order End Orig. COL VarPos") and ("TP/Split Dept Parallel VarPos" + 1 <= "TP/Order End Orig. COL VarPos" + LiMaxFDCPos)) then
                                Error(TgError023, "TP/Order End Orig. COL VarPos", "TP/Order End Orig. COL VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity Header VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" >= "TP/Quantity Header VarPos") and ("TP/Split Dept Parallel VarPos" <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) or
                               (("TP/Split Dept Parallel VarPos" + 1 >= "TP/Quantity Header VarPos") and ("TP/Split Dept Parallel VarPos" + 1 <= "TP/Quantity Header VarPos" + LiMaxFDCPos)) then
                                Error(TgError024, "TP/Quantity Header VarPos", "TP/Quantity Header VarPos" + LiMaxFDCPos);
                        end;
                        if ("TP/Quantity AddInfo VarPos" <> 0) then begin
                            if (("TP/Split Dept Parallel VarPos" >= "TP/Quantity AddInfo VarPos") and ("TP/Split Dept Parallel VarPos" <= "TP/Quantity AddInfo VarPos" + 6)) or
                               (("TP/Split Dept Parallel VarPos" + 1 >= "TP/Quantity AddInfo VarPos") and ("TP/Split Dept Parallel VarPos" + 1 <= "TP/Quantity AddInfo VarPos" + 6)) then
                                Error(TgError025, "TP/Quantity AddInfo VarPos", "TP/Quantity AddInfo VarPos" + 6);
                        end;
                    end;
                end;
            }
        }
    }
    actions
    {

        addfirst(creation)
        {
        }
    }

    var
        GuStdServices: Codeunit "StandardServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
        TgText001: Label 'All fields in the User Table (beside the Org-Form) are only processed in the first record (Line No. 10000)';
        TgText002: Label 'You only can copy records with the Line No. 10000';
        TgText003: Label 'Copying not successful - number already exists.';
        TgText004: Label 'The number of the elements in the allocated Organization-Group for the SETFILTER-Command is too large - please reduce';
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GcUserNo: Code[50];
        TgError010: Label 'Out of the permissible value range!';
        TgError011: Label 'The specified position is already taken! Coming: %1 - %2';
        TgError012: Label 'The specified position is already taken! Leaving: %1 - %2';
        TgError013: Label 'The specified position is already taken! Errand: %1 - %2';
        TgError014: Label 'The specified position is already taken! Break Orig.: %1 - %2';
        TgError015: Label 'The specified position is already taken! Break Act.: %1 - %2';
        TgError016: Label 'The specified position is already taken! Department: %1 - %2';
        TgError017: Label 'The specified position is already taken! Info: %1 - %2';
        TgError018: Label 'The specified position is already taken! Access: %1 - %2';
        TgError019: Label 'The specified position is already taken! Order Beg. Orig.: %1 - %2';
        TgError020: Label 'The specified position is already taken! Order Beg. Orig PAR: %1 - %2';
        TgError021: Label 'The specified position is already taken! Order End Orig. PAR: %1 - %2';
        TgError022: Label 'The specified position is already taken! Order Beg. Orig. COL: %1 - %2';
        TgError023: Label 'The specified position is already taken! Order End Orig. COL: %1 - %2';
        TgError024: Label 'The specified position is already taken! Quantity Header: %1 - %2';
        TgError025: Label 'The specified position is already taken! Quantity AddInfo: %1 - %2';
        TgError026: Label 'The specified position is already taken! Split Dept. Parallel: %1 - %2';
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnOpenPage".

        //trigger OnOpenPage()
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;

        if GcUserNo <> '' then begin
          Rec.Reset;
          FilterGroup(4);
          Rec.SetRange(Rec."User No.",GcUserNo);
          Rec.SetRange(Rec."Line No.",10000);
          if not Rec.Find('-') then begin
            Rec.Init;
            Rec."User No." := GcUserNo;
            Rec."Line No." := 10000;
            Rec.Insert;
          end;
          FilterGroup(0);
        end;
        */
        //end;

    procedure Def(PcUserNo: Code[50])
    begin
        GcUserNo := PcUserNo;
    end;

    procedure InitVarPos()
    begin
        if Confirm(TgText001) then begin
            Clear("TP/Coming Orig. VarPos");
            Clear("TP/Coming Act. VarPos");
            Clear("TP/Coming Targ. VarPos");
            Clear("TP/Leaving Orig. VarPos");
            Clear("TP/Leaving Act. VarPos");
            Clear("TP/Leaving Targ. VarPos");
            Clear("TP/Errand Orig. VarPos");
            Clear("TP/Department Orig. VarPos");
            Clear("TP/Break Orig. VarPos");
            Clear("TP/Break Act. VarPos");
            Clear("TP/Access Orig. VarPos");
            Clear("TP/Info Orig. VarPos");
            Clear("TP/Order Beg.Orig. VarPos");
            Clear("TP/Order Beg. Orig. PAR VarPos");
            Clear("TP/Order End Orig. PAR VarPos");
            Clear("TP/Order Beg. Orig. COL VarPos");
            Clear("TP/Order End Orig. COL VarPos");
            Clear("TP/Quantity Header VarPos");
            Clear("TP/Quantity AddInfo VarPos");
            Clear("TP/Split Dept Parallel VarPos");
        end;
    end;

    procedure CheckFDCVarLen(var PiFDCPos: Integer)
    begin
        Clear(PiFDCPos);

        if GrSetup."TP/FDC Key Length Order No." > 0 then
            PiFDCPos := 1;
        if GrSetup."TP/FDC Key Length Task No." > 0 then
            PiFDCPos := PiFDCPos + 1;
        if GrSetup."TP/FDC Key Length Dimension 1" > 0 then
            PiFDCPos := PiFDCPos + 1;
        if GrSetup."TP/FDC Key Length Dimension 2" > 0 then
            PiFDCPos := PiFDCPos + 1;
        if GrSetup."TP/FDC Key Length Dimension 3" > 0 then
            PiFDCPos := PiFDCPos + 1;
        if GrSetup."TP/FDC Key Length Dimension 4" > 0 then
            PiFDCPos := PiFDCPos + 1;
    end;

    procedure CheckFDCVarPos(PiFDCBegPos: Integer; PiFDCEndPos: Integer; PtBookingType: Text): Boolean
    var
        LbFlag: Boolean;
    begin
        LbFlag := false;

        if PtBookingType = 'COMING' then begin
            if ("TP/Coming Orig. VarPos" >= PiFDCBegPos) and ("TP/Coming Orig. VarPos" <= PiFDCEndPos) or
               ("TP/Coming Targ. VarPos" >= PiFDCBegPos) and ("TP/Coming Targ. VarPos" <= PiFDCEndPos) then begin
                LbFlag := true;
                exit(LbFlag);
            end;
        end;
        if PtBookingType = 'LEAVING' then begin
            if ("TP/Leaving Orig. VarPos" >= PiFDCBegPos) and ("TP/Leaving Orig. VarPos" <= PiFDCEndPos) or
               ("TP/Leaving Targ. VarPos" >= PiFDCBegPos) and ("TP/Leaving Targ. VarPos" <= PiFDCEndPos) then begin
                LbFlag := true;
                exit(LbFlag);
            end;
        end;
        if PtBookingType = 'ERRAND' then begin
            if ("TP/Errand Orig. VarPos" >= PiFDCBegPos) and ("TP/Errand Orig. VarPos" <= PiFDCEndPos) or
               ("TP/Errand Orig. VarPos" + 1 >= PiFDCBegPos) and ("TP/Errand Orig. VarPos" + 1 <= PiFDCEndPos) then begin
                LbFlag := true;
                exit(LbFlag);
            end;
        end;
        if PtBookingType = 'DEPARTMENT' then begin
            if ("TP/Department Orig. VarPos" >= PiFDCBegPos) and ("TP/Department Orig. VarPos" <= PiFDCEndPos) or
               ("TP/Department Orig. VarPos" + 1 >= PiFDCBegPos) and ("TP/Department Orig. VarPos" + 1 <= PiFDCEndPos) then begin
                LbFlag := true;
                exit(LbFlag);
            end;
        end;
        if PtBookingType = 'BREAKORIG' then begin
            if ("TP/Break Orig. VarPos" >= PiFDCBegPos) and ("TP/Break Orig. VarPos" <= PiFDCEndPos) or
               ("TP/Break Orig. VarPos" + 1 >= PiFDCBegPos) and ("TP/Break Orig. VarPos" + 1 <= PiFDCEndPos) then begin
                LbFlag := true;
                exit(LbFlag);
            end;
        end;
        if PtBookingType = 'BREAKACT' then begin
            if ("TP/Break Act. VarPos" >= PiFDCBegPos) and ("TP/Break Act. VarPos" <= PiFDCEndPos) or
               ("TP/Break Act. VarPos" + 1 >= PiFDCBegPos) and ("TP/Break Act. VarPos" + 1 <= PiFDCEndPos) then begin
                LbFlag := true;
                exit(LbFlag);
            end;
        end;
        if PtBookingType = 'ACCESS' then begin
            if ("TP/Access Orig. VarPos" >= PiFDCBegPos) and ("TP/Access Orig. VarPos" <= PiFDCEndPos) then begin
                LbFlag := true;
                exit(LbFlag);
            end;
        end;
        if PtBookingType = 'INFO' then begin
            if ("TP/Info Orig. VarPos" >= PiFDCBegPos) and ("TP/Info Orig. VarPos" <= PiFDCEndPos) or
               ("TP/Info Orig. VarPos" + 1 >= PiFDCBegPos) and ("TP/Info Orig. VarPos" + 1 <= PiFDCEndPos) then begin
                LbFlag := true;
                exit(LbFlag);
            end;
        end;
        if PtBookingType = 'ADDINFO' then begin
            if ("TP/Quantity AddInfo VarPos" >= PiFDCBegPos) and ("TP/Quantity AddInfo VarPos" <= PiFDCEndPos) or
               ("TP/Quantity AddInfo VarPos" + 6 >= PiFDCBegPos) and ("TP/Quantity AddInfo VarPos" + 6 <= PiFDCEndPos) then begin
                LbFlag := true;
                exit(LbFlag);
            end;
        end;
        if PtBookingType = 'SPLITDEPT' then begin
            if ("TP/Split Dept Parallel VarPos" >= PiFDCBegPos) and ("TP/Split Dept Parallel VarPos" <= PiFDCEndPos) or
               ("TP/Split Dept Parallel VarPos" + 1 >= PiFDCBegPos) and ("TP/Split Dept Parallel VarPos" + 1 <= PiFDCEndPos) then begin
                LbFlag := true;
                exit(LbFlag);
            end;
        end;
    end;
}

