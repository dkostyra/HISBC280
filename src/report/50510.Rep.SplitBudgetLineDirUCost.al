report 50510 "Split Budget Line Dir. U. Cost"
{
    // ----------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 00 2021-11-18  stw     61           created, Based on Standard PSA Report 5025963 Version 9.00.10
    //                        93           Allow Split Function for all Users

    Caption = 'Split Budget Line Direct Unit Cost';
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field("PSAJobBudgetLine.Type"; PSAJobBudgetLine.Type)
                    {
                        Caption = 'Type';
                        Editable = false;

                        //OptionCaption = 'Resource,Item,Account (G/L),Group (Resource)';
                    }
                    field("PSAJobBudgetLine.""No."""; PSAJobBudgetLine."No.")
                    {
                        Caption = 'OldNo.';
                        Editable = false;
                    }
                    field("PSAJobBudgetLine.Quantity"; PSAJobBudgetLine.Quantity)
                    {
                        Caption = 'Budget Qty.';
                        Editable = false;
                    }
                    field("PSAJobBudgetLine.""Direct Unit Cost (LCY)"""; PSAJobBudgetLine."Direct Unit Cost (LCY)")
                    {
                        Caption = 'Direct Unit Cost (LCY)';
                        Editable = false;
                    }
                    field("PSAJobBudgetLine.""Unit Cost (LCY)"""; PSAJobBudgetLine."Unit Cost (LCY)")
                    {
                        Caption = 'Unit Cost (LCY)';
                        Editable = false;
                    }
                    field("PSAJobBudgetLine.""Total Cost (LCY)"""; PSAJobBudgetLine."Total Cost (LCY)")
                    {
                        Caption = 'Total Cost (LCY)';
                        Editable = false;
                    }
                    field("PSAJobBudgetLine.""Usage Cost (LCY)"""; PSAJobBudgetLine."Usage Cost (LCY)")
                    {
                        Caption = 'Usage Cost (LCY)';
                        Editable = false;
                    }
                    field(SaveExtTxt; SaveExtTxt)
                    {
                        Caption = 'Copy Ext. Txt';
                    }
                    field(ChangeNewLineToResource; ChangeNewLineToResource)
                    {
                        Caption = 'Type/No. new line:';

                        trigger OnValidate()
                        begin
                            if not ChangeNewLineToResource then begin
                                NewResourceNo := '';
                                NewDirectUCost := 0;
                                NewCost := 0;
                                NewQty := 0;
                                PriceForNewLine := 0;
                                OnValidateNewPrice;
                            end;
                        end;
                    }
                    field(NewResourceNo; NewResourceNo)
                    {
                        Caption = 'New Resource No.';
                        Editable = ChangeNewLineToResource;
                        Enabled = ChangeNewLineToResource;
                        ShowMandatory = ChangeNewLineToResource;
                        TableRelation = Resource;

                        trigger OnValidate()
                        var
                            NewDirectCostLoc: Decimal;
                            NewCostLoc: Decimal;
                        begin
                            if FindCost(NewDirectCostLoc, NewCostLoc, false) then begin
                                NewDirectUCost := NewDirectCostLoc;
                                NewCost := NewCostLoc;
                            end else begin
                                LastErrorText := GetLastErrorText;
                                NewDirectUCost := 0;
                                NewCost := 0;
                            end;
                            CalcNewAmount;
                        end;
                    }
                    field(NewQty; NewQty)
                    {
                        Caption = 'Quantity';
                        DecimalPlaces = 0 : 5;
                        Editable = ChangeNewLineToResource;
                        Enabled = ChangeNewLineToResource;
                        ShowMandatory = ChangeNewLineToResource;

                        trigger OnValidate()
                        begin
                            CalcNewAmount;
                        end;
                    }
                    field(NewDirectUCost; NewDirectUCost)
                    {
                        Caption = 'New Direct Unit Cost';

                        trigger OnValidate()
                        var
                            NewDirectCostLoc: Decimal;
                            NewCostLoc: Decimal;
                        begin
                            if FindCost(NewDirectCostLoc, NewCostLoc, true) then begin
                                NewDirectUCost := NewDirectCostLoc;
                                NewCost := NewCostLoc;
                            end else begin
                                LastErrorText := GetLastErrorText;
                                NewDirectUCost := 0;
                                NewCost := 0;
                            end;
                            CalcNewAmount;
                        end;
                    }
                    field(NewCost; NewCost)
                    {
                        Caption = 'Unit Cost';
                        Editable = false;
                        Enabled = ChangeNewLineToResource;
                    }
                    field(LastErrorText; LastErrorText)
                    {
                        Caption = 'Problem while calculating price:';
                        Editable = false;
                    }
                    field(OldPrice; PriceForOldLine)
                    {
                        Caption = 'Total Cost (LCY) to keep';
                        DecimalPlaces = 0 : 2;
                        Editable = NOT ChangeNewLineToResource;

                        trigger OnValidate()
                        begin
                            OnValidateOldPrice;
                        end;
                    }
                    field(NewPrice; PriceForNewLine)
                    {
                        Caption = 'Total Cost (LCY) Transfered to New Line';
                        DecimalPlaces = 0 : 2;
                        Editable = NOT ChangeNewLineToResource;

                        trigger OnValidate()
                        begin
                            OnValidateNewPrice;
                        end;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            OnOpenRequestPage;
        end;
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CheckBudgetLine;

        CreateNewBudgetLine;  // Create New Budget Line
        UpdateOldBudgetLine; // Update Original Budget Line (Remaining Quantity)
    end;

    var
        PSAJobBudgetLine: Record "KVSPSA Job Budget Line";
        NoNewLineErr: Label 'It is not possible to create a new budget line at this line.';
        TransferExtendedText: Codeunit "Transfer Extended Text";
        SingleInstanceMgt: Codeunit "HISSingle Instance Mgt";
        SaveExtTxt: Boolean;
        PriceForOldLine: Decimal;
        PriceForNewLine: Decimal;
        PriceToHighErr: Label 'None of the both prices must be higher than %1 %2.';
        NewResourceNo: Code[20];
        NewQty: Decimal;
        NewDirectUCost: Decimal;
        NewCost: Decimal;
        ChangeNewLineToResource: Boolean;
        LastErrorText: Text;
        EnterDataErr: Label 'Please enter resource no. and quantity.';

    internal procedure SetJobBudgetLine(PSAJobBudgetLinePar: Record "KVSPSA Job Budget Line")
    begin
        PSAJobBudgetLine := PSAJobBudgetLinePar;
        PSAJobBudgetLine.TestField(Quantity, 1);
        PSAJobBudgetLine.TestField("Quantity (Base)", 1);
    end;

    local procedure CheckBudgetLine()
    begin
        PSAJobBudgetLine.TestField("Line No.");
        PSAJobBudgetLine.CalcFields("Total Cost (LCY)", "Usage Cost (LCY)");

        if ChangeNewLineToResource then begin
            if NewResourceNo = '' then begin
                Error(EnterDataErr);
            end;
            if NewQty = 0 then begin
                Error(EnterDataErr);
            end;
        end;
    end;

    local procedure CreateNewBudgetLine()
    var
        NewBudgetLineLoc: Record "KVSPSA Job Budget Line";
        NewLineNoLoc: Integer;
    begin
        NewLineNoLoc := GetNewLineNo;
        NewBudgetLineLoc.Init;
        NewBudgetLineLoc := PSAJobBudgetLine;
        NewBudgetLineLoc."Line No." := NewLineNoLoc;
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange;
        NewBudgetLineLoc.Insert(true);
        SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange;
        if ChangeNewLineToResource then begin
            SingleInstanceMgt.SetAllowUserJobStatusBudgetChange;
            NewBudgetLineLoc.Validate(Type, NewBudgetLineLoc.Type::Resource);
            SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange;

            SingleInstanceMgt.SetAllowUserJobStatusBudgetChange;
            NewBudgetLineLoc.Validate("No.", NewResourceNo);
            SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange
        end;
        NewBudgetLineLoc."To-Do No." := '';
        // ToDo : Missing Function DefBudgetToDoNo in Budget Line
        //NewBudgetLineLoc.DefBudgetToDoNo;
        NewBudgetLineLoc."Progress %" := 0;
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange;
        NewBudgetLineLoc.Modify(false);
        SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange;
        NewBudgetLineLoc.SetDontCalcQty;
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange;
        if not ChangeNewLineToResource then begin
            NewBudgetLineLoc.Validate(Quantity, 1);
            NewBudgetLineLoc.Validate("Direct Unit Cost (LCY)", PriceForNewLine);
        end else begin
            NewBudgetLineLoc.Validate(Quantity, NewQty);
            if NewBudgetLineLoc."Direct Unit Cost (LCY)" <> NewDirectUCost then begin
                NewBudgetLineLoc.Validate("Direct Unit Cost (LCY)", NewDirectUCost);
            end;
        end;
        SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange;
        NewBudgetLineLoc.Validate("Progress %");
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange;
        NewBudgetLineLoc.Modify(true);

        NewBudgetLineLoc.AutoAllocation;
        SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange;
        CopyCommentsToNewLine(NewLineNoLoc);

        HandleExtTexts(NewBudgetLineLoc);
    end;

    local procedure GetNewLineNo() NewLineNo: Integer
    var
        BudgetLineLoc: Record "KVSPSA Job Budget Line";
    begin
        BudgetLineLoc.Get(PSAJobBudgetLine."Job No.", PSAJobBudgetLine."Job Budget Name", PSAJobBudgetLine."Version No.",
          PSAJobBudgetLine."PSP Line No.", PSAJobBudgetLine."Line No.");
        BudgetLineLoc.SetRange("Job No.", PSAJobBudgetLine."Job No.");
        BudgetLineLoc.SetRange("Job Budget Name", PSAJobBudgetLine."Job Budget Name");
        BudgetLineLoc.SetRange("Version No.", PSAJobBudgetLine."Version No.");
        BudgetLineLoc.SetRange("PSP Line No.", PSAJobBudgetLine."PSP Line No.");
        if BudgetLineLoc.Next = 1 then begin
            NewLineNo := (BudgetLineLoc."Line No." - PSAJobBudgetLine."Line No.") div 2;
            if NewLineNo < 0 then begin
                Error(NoNewLineErr);
            end;
            exit(PSAJobBudgetLine."Line No." + NewLineNo);
        end;
        exit(PSAJobBudgetLine."Line No." + 10000);
    end;

    local procedure OnValidateNewPrice()
    begin
        CalcOtherPrice(PriceForNewLine, PriceForOldLine);
    end;

    local procedure OnValidateOldPrice()
    begin
        CalcOtherPrice(PriceForNewLine, PriceForOldLine);
    end;

    local procedure UpdateOldBudgetLine()
    begin
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange;
        PSAJobBudgetLine.Validate("Direct Unit Cost (LCY)", PriceForOldLine);
        PSAJobBudgetLine.Validate("Progress %");
        PSAJobBudgetLine.Modify(false);
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange;
    end;

    local procedure CheckMax(PricePar: Decimal)
    begin
        if PricePar > PSAJobBudgetLine."Direct Unit Cost (LCY)" then begin
            Error(PriceToHighErr, PSAJobBudgetLine.FieldCaption("Direct Unit Cost (LCY)"), PSAJobBudgetLine."Direct Unit Cost (LCY)");
        end;
    end;

    local procedure CalcOtherPrice(ChangedPricePar: Decimal; var OtherPriceVar: Decimal)
    begin
        CheckMax(ChangedPricePar);

        OtherPriceVar := PSAJobBudgetLine."Direct Unit Cost (LCY)" - ChangedPricePar;
        if OtherPriceVar < 0 then begin
            OtherPriceVar := 0;
        end;
    end;

    local procedure CopyCommentsToNewLine(NewLineNoPar: Integer)
    var
        OldCommentLoc: Record KVSPSAPSPJobCommentLineText;
        NewCommentLoc: Record KVSPSAPSPJobCommentLineText;
    begin
        OldCommentLoc.SetRange("Table Name", OldCommentLoc."Table Name"::"Job Budget Line");
        OldCommentLoc.SetRange("No.", PSAJobBudgetLine."Job No.");
        OldCommentLoc.SetRange("Job Budget Name", PSAJobBudgetLine."Job Budget Name");
        OldCommentLoc.SetRange("Version No.", PSAJobBudgetLine."Version No.");
        OldCommentLoc.SetRange("Table Line", PSAJobBudgetLine."PSP Line No.");
        OldCommentLoc.SetRange("Budget Line No.", PSAJobBudgetLine."Line No.");
        if not OldCommentLoc.FINDSET(FALSE) then begin
            exit;
        end;
        repeat
            NewCommentLoc.Init;
            NewCommentLoc := OldCommentLoc;
            NewCommentLoc."Budget Line No." := NewLineNoPar;
            NewCommentLoc.Insert;
        until OldCommentLoc.Next = 0;
    end;

    local procedure HandleExtTexts(var NewPSAJobBudgetLineVar: Record "KVSPSA Job Budget Line")
    var
        OldPSPJobTextLineLoc: Record "KVSPSAPSP Job Text Line";
        NewPSPLineTextLoc: Record "KVSPSAPSP Job Text Line";
    begin
        if not SaveExtTxt then begin
            // ToDo : Missing Fuction in TransferExtendedText
            //TransferExtendedText.AutomLineTypeNo2BudgetText(NewPSAJobBudgetLineVar);
            exit;
        end;

        OldPSPJobTextLineLoc.SetRange("Table Name", OldPSPJobTextLineLoc."Table Name"::"PSA Job Budgetline"); //BudgetLine
        OldPSPJobTextLineLoc.SetRange("Job No.", PSAJobBudgetLine."Job No.");
        OldPSPJobTextLineLoc.SetRange("Job Budget Name", PSAJobBudgetLine."Job Budget Name");
        OldPSPJobTextLineLoc.SetRange("Version No.", PSAJobBudgetLine."Version No.");
        OldPSPJobTextLineLoc.SetRange("Table Line", PSAJobBudgetLine."PSP Line No.");
        OldPSPJobTextLineLoc.SetRange("Budget Line No.", PSAJobBudgetLine."Line No.");
        if not OldPSPJobTextLineLoc.FINDSET(FALSE) then begin
            exit;
        end;
        repeat
            NewPSPLineTextLoc.Init;
            NewPSPLineTextLoc := OldPSPJobTextLineLoc;
            NewPSPLineTextLoc."Budget Line No." := NewPSAJobBudgetLineVar."Line No.";
            NewPSPLineTextLoc.Insert;
        until OldPSPJobTextLineLoc.Next = 0;
    end;

    local procedure OnOpenRequestPage()
    begin
        CheckBudgetLine;

        PriceForOldLine := PSAJobBudgetLine."Direct Unit Cost (LCY)";
    end;

    [TryFunction]
    local procedure FindCost(var NewDirectCostVar: Decimal; var NewCostVar: Decimal; FromDirectCostPar: Boolean)
    var
        PSAJobBudgetLineTEMPLoc: Record "KVSPSA Job Budget Line" temporary;
    begin
        LastErrorText := '';
        // Problem? This function should not write to the database, and this behaviour is checked in later versions.
        // to simulate work package Worktype and so, the resource no. ist validated
        PSAJobBudgetLineTEMPLoc := PSAJobBudgetLine;
        PSAJobBudgetLineTEMPLoc."Line No." := 0;
        PSAJobBudgetLineTEMPLoc.Validate(Type, PSAJobBudgetLineTEMPLoc.Type::Resource);
        PSAJobBudgetLineTEMPLoc.Validate("No.", NewResourceNo);
        if not FromDirectCostPar then begin
            PSAJobBudgetLineTEMPLoc.FindUnitPrice(PSAJobBudgetLineTEMPLoc.FieldNo("No."));
        end else begin
            PSAJobBudgetLineTEMPLoc.Validate("Direct Unit Cost (LCY)", NewDirectUCost);
        end;
        NewDirectCostVar := PSAJobBudgetLineTEMPLoc."Direct Unit Cost (LCY)";
        NewCostVar := PSAJobBudgetLineTEMPLoc."Unit Cost (LCY)";
    end;

    local procedure CalcNewAmount()
    begin
        if not ChangeNewLineToResource then begin
            exit;
        end;

        PriceForNewLine := Round(NewQty * NewCost, 0.01);
        OnValidateNewPrice;
    end;
}

