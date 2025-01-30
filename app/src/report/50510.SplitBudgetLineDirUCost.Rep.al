report 50510 "Split Budget Line Dir. U. Cost"
{
    ApplicationArea = All;
    Caption = 'Split Budget Line Direct Unit Cost';
    ProcessingOnly = true;
    UsageCategory = None;

    dataset { }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(PSAJobBudgetLineType; PSAJobBudgetLine.Type)
                    {
                        ApplicationArea = All;
                        Caption = 'Type';
                        Editable = false;
                    }
                    field(PSAJobBudgetLineNo; PSAJobBudgetLine."No.")
                    {
                        ApplicationArea = All;
                        Caption = 'OldNo.';
                        Editable = false;
                    }
                    field(PSAJobBudgetLineQuantity; PSAJobBudgetLine.Quantity)
                    {
                        ApplicationArea = All;
                        Caption = 'Budget Qty.';
                        Editable = false;
                    }
                    field(PSAJobBudgetLineDirectUnitCostLCY; PSAJobBudgetLine."Direct Unit Cost (LCY)")
                    {
                        ApplicationArea = All;
                        Caption = 'Direct Unit Cost (LCY)';
                        Editable = false;
                    }
                    field(PSAJobBudgetLineUnitCostLCY; PSAJobBudgetLine."Unit Cost (LCY)")
                    {
                        ApplicationArea = All;
                        Caption = 'Unit Cost (LCY)';
                        Editable = false;
                    }
                    field(PSAJobBudgetLineTotalCostLCY; PSAJobBudgetLine."Total Cost (LCY)")
                    {
                        ApplicationArea = All;
                        Caption = 'Total Cost (LCY)';
                        Editable = false;
                    }
                    field(PSAJobBudgetLineUsageCostLCY; PSAJobBudgetLine."Usage Cost (LCY)")
                    {
                        ApplicationArea = All;
                        Caption = 'Usage Cost (LCY)';
                        Editable = false;
                    }
                    field(SaveExtTxtCtrl; SaveExtTxt)
                    {
                        ApplicationArea = All;
                        Caption = 'Copy Ext. Txt';
                    }
                    field(ChangeNewLineToResourceCtrl; ChangeNewLineToResource)
                    {
                        ApplicationArea = All;
                        Caption = 'Type/No. new line:';

                        trigger OnValidate()
                        begin
                            if not ChangeNewLineToResource then begin
                                NewResourceNo := '';
                                NewDirectUCost := 0;
                                NewCost := 0;
                                NewQty := 0;
                                PriceForNewLine := 0;
                                OnValidateNewPrice();
                            end;
                        end;
                    }
                    field(NewResourceNoCtrl; NewResourceNo)
                    {
                        ApplicationArea = All;
                        Caption = 'New Resource No.';
                        Editable = ChangeNewLineToResource;
                        Enabled = ChangeNewLineToResource;
                        ShowMandatory = ChangeNewLineToResource;
                        TableRelation = Resource;

                        trigger OnValidate()
                        var
                            NewCostLoc: Decimal;
                            NewDirectCostLoc: Decimal;
                        begin
                            if FindCost(NewDirectCostLoc, NewCostLoc, false) then begin
                                NewDirectUCost := NewDirectCostLoc;
                                NewCost := NewCostLoc;
                            end else begin
                                LastErrorText := GetLastErrorText;
                                NewDirectUCost := 0;
                                NewCost := 0;
                            end;
                            CalcNewAmount();
                        end;
                    }
                    field(NewQtyCtrl; NewQty)
                    {
                        ApplicationArea = All;
                        Caption = 'Quantity';
                        DecimalPlaces = 0 : 5;
                        Editable = ChangeNewLineToResource;
                        Enabled = ChangeNewLineToResource;
                        ShowMandatory = ChangeNewLineToResource;

                        trigger OnValidate()
                        begin
                            CalcNewAmount();
                        end;
                    }
                    field(NewDirectUCostCtrl; NewDirectUCost)
                    {
                        ApplicationArea = All;
                        Caption = 'New Direct Unit Cost';

                        trigger OnValidate()
                        var
                            NewCostLoc: Decimal;
                            NewDirectCostLoc: Decimal;
                        begin
                            if FindCost(NewDirectCostLoc, NewCostLoc, true) then begin
                                NewDirectUCost := NewDirectCostLoc;
                                NewCost := NewCostLoc;
                            end else begin
                                LastErrorText := GetLastErrorText;
                                NewDirectUCost := 0;
                                NewCost := 0;
                            end;
                            CalcNewAmount();
                        end;
                    }
                    field(NewCostCtrl; NewCost)
                    {
                        ApplicationArea = All;
                        Caption = 'Unit Cost';
                        Editable = false;
                        Enabled = ChangeNewLineToResource;
                    }
                    field(LastErrorTextCtrl; LastErrorText)
                    {
                        ApplicationArea = All;
                        Caption = 'Problem while calculating price:';
                        Editable = false;
                    }
                    field(OldPriceCtrl; PriceForOldLine)
                    {
                        ApplicationArea = All;
                        Caption = 'Total Cost (LCY) to keep';
                        DecimalPlaces = 0 : 2;
                        Editable = not ChangeNewLineToResource;

                        trigger OnValidate()
                        begin
                            OnValidateOldPrice();
                        end;
                    }
                    field(NewPriceCtrl; PriceForNewLine)
                    {
                        ApplicationArea = All;
                        Caption = 'Total Cost (LCY) Transfered to New Line';
                        DecimalPlaces = 0 : 2;
                        Editable = not ChangeNewLineToResource;

                        trigger OnValidate()
                        begin
                            OnValidateNewPrice();
                        end;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            OnOpenRequestPage();
        end;
    }

    labels { }

    trigger OnPreReport()
    begin
        CheckBudgetLine();

        CreateNewBudgetLine();  // Create New Budget Line
        UpdateOldBudgetLine(); // Update Original Budget Line (Remaining Quantity)
    end;

    var
        PSAJobBudgetLine: Record "KVSPSA Job Budget Line";
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
        ChangeNewLineToResource: Boolean;
        SaveExtTxt: Boolean;
        NewResourceNo: Code[20];
        NewCost: Decimal;
        NewDirectUCost: Decimal;
        NewQty: Decimal;
        PriceForNewLine: Decimal;
        PriceForOldLine: Decimal;
        EnterDataErr: Label 'Please enter resource no. and quantity.';
        NoNewLineErr: Label 'It is not possible to create a new budget line at this line.';
        PriceToHighErr: Label 'None of the both prices must be higher than %1 %2.';
        LastErrorText: Text;

    internal procedure SetJobBudgetLine(PSAJobBudgetLinePar: Record "KVSPSA Job Budget Line")
    begin
        PSAJobBudgetLine := PSAJobBudgetLinePar;
        PSAJobBudgetLine.TestField(Quantity, 1);
        PSAJobBudgetLine.TestField("Quantity (Base)", 1);
    end;

    local procedure CalcNewAmount()
    begin
        if not ChangeNewLineToResource then
            exit;

        PriceForNewLine := Round(NewQty * NewCost, 0.01);
        OnValidateNewPrice();
    end;

    local procedure CalcOtherPrice(ChangedPricePar: Decimal; var OtherPriceVar: Decimal)
    begin
        CheckMax(ChangedPricePar);

        OtherPriceVar := PSAJobBudgetLine."Direct Unit Cost (LCY)" - ChangedPricePar;
        if OtherPriceVar < 0 then
            OtherPriceVar := 0;
    end;

    local procedure CheckBudgetLine()
    begin
        PSAJobBudgetLine.TestField("Line No.");
        PSAJobBudgetLine.CalcFields("Total Cost (LCY)", "Usage Cost (LCY)");

        if ChangeNewLineToResource then begin
            if NewResourceNo = '' then
                Error(EnterDataErr);
            if NewQty = 0 then
                Error(EnterDataErr);
        end;
    end;

    local procedure CheckMax(PricePar: Decimal)
    begin
        if PricePar > PSAJobBudgetLine."Direct Unit Cost (LCY)" then
            Error(PriceToHighErr, PSAJobBudgetLine.FieldCaption("Direct Unit Cost (LCY)"), PSAJobBudgetLine."Direct Unit Cost (LCY)");
    end;

    local procedure CopyCommentsToNewLine(NewLineNoPar: Integer)
    var
        NewCommentLoc: Record KVSPSAPSPJobCommentLineText;
        OldCommentLoc: Record KVSPSAPSPJobCommentLineText;
    begin
        OldCommentLoc.SetRange("Table Name", OldCommentLoc."Table Name"::"Job Budget Line");
        OldCommentLoc.SetRange("No.", PSAJobBudgetLine."Job No.");
        OldCommentLoc.SetRange("Job Budget Name", PSAJobBudgetLine."Job Budget Name");
        OldCommentLoc.SetRange("Version No.", PSAJobBudgetLine."Version No.");
        OldCommentLoc.SetRange("Table Line", PSAJobBudgetLine."PSP Line No.");
        OldCommentLoc.SetRange("Budget Line No.", PSAJobBudgetLine."Line No.");
        if not OldCommentLoc.FindSet(false) then
            exit;
        repeat
            NewCommentLoc.Init();
            NewCommentLoc := OldCommentLoc;
            NewCommentLoc."Budget Line No." := NewLineNoPar;
            NewCommentLoc.Insert();
        until OldCommentLoc.Next() = 0;
    end;

    local procedure CreateNewBudgetLine()
    var
        JobSetup: Record "Jobs Setup";
        NewBudgetLineLoc: Record "KVSPSA Job Budget Line";
        NoSeriesMgt: Codeunit "No. Series";
        NewLineNoLoc: Integer;
    begin
        NewLineNoLoc := GetNewLineNo();
        NewBudgetLineLoc.Init();
        NewBudgetLineLoc := PSAJobBudgetLine;
        NewBudgetLineLoc."Line No." := NewLineNoLoc;
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
        NewBudgetLineLoc.Insert(true);
        SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange();
        if ChangeNewLineToResource then begin
            SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
            NewBudgetLineLoc.Validate(Type, NewBudgetLineLoc.Type::Resource);
            SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange();

            SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
            NewBudgetLineLoc.Validate("No.", NewResourceNo);
            SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange()
        end;
        NewBudgetLineLoc."To-Do No." := '';
        JobSetup.Get();
        JobSetup.TestField("KVSPSABudget Line To-Do Nos.");
        NewBudgetLineLoc."To-Do No." := NoSeriesMgt.GetNextNo(JobSetup."KVSPSABudget Line To-Do Nos.");
        NewBudgetLineLoc."Progress %" := 0;
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
        NewBudgetLineLoc.Modify(false);
        SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange();
        NewBudgetLineLoc.SetDontCalcQty();
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
        if not ChangeNewLineToResource then begin
            NewBudgetLineLoc.Validate(Quantity, 1);
            NewBudgetLineLoc.Validate("Direct Unit Cost (LCY)", PriceForNewLine);
        end else begin
            NewBudgetLineLoc.Validate(Quantity, NewQty);
            if NewBudgetLineLoc."Direct Unit Cost (LCY)" <> NewDirectUCost then
                NewBudgetLineLoc.Validate("Direct Unit Cost (LCY)", NewDirectUCost);
        end;
        SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange();
        NewBudgetLineLoc.Validate("Progress %");
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
        NewBudgetLineLoc.Modify(true);

        NewBudgetLineLoc.AutoAllocation();
        SingleInstanceMgt.ResetAllowUserJobStatusBudgetChange();
        CopyCommentsToNewLine(NewLineNoLoc);

        HandleExtTexts(NewBudgetLineLoc);
    end;

    [TryFunction]
    local procedure FindCost(var NewDirectCostVar: Decimal; var NewCostVar: Decimal; FromDirectCostPar: Boolean)
    var
        TempPSAJobBudgetLine: Record "KVSPSA Job Budget Line" temporary;
    begin
        LastErrorText := '';
        // Problem? This function should not write to the database, and this behaviour is checked in later versions.
        // to simulate work package Worktype and so, the resource no. ist validated
        TempPSAJobBudgetLine := PSAJobBudgetLine;
        TempPSAJobBudgetLine."Line No." := 0;
        TempPSAJobBudgetLine.Validate(Type, TempPSAJobBudgetLine.Type::Resource);
        TempPSAJobBudgetLine.Validate("No.", NewResourceNo);
        if not FromDirectCostPar then
            TempPSAJobBudgetLine.FindUnitPrice(TempPSAJobBudgetLine.FieldNo("No."))
        else
            TempPSAJobBudgetLine.Validate("Direct Unit Cost (LCY)", NewDirectUCost);
        NewDirectCostVar := TempPSAJobBudgetLine."Direct Unit Cost (LCY)";
        NewCostVar := TempPSAJobBudgetLine."Unit Cost (LCY)";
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
        if BudgetLineLoc.Next() = 1 then begin
            NewLineNo := (BudgetLineLoc."Line No." - PSAJobBudgetLine."Line No.") div 2;
            if NewLineNo < 0 then
                Error(NoNewLineErr);
            exit(PSAJobBudgetLine."Line No." + NewLineNo);
        end;
        exit(PSAJobBudgetLine."Line No." + 10000);
    end;

    local procedure HandleExtTexts(var NewPSAJobBudgetLineVar: Record "KVSPSA Job Budget Line")
    var
        NewPSPLineTextLoc: Record "KVSPSAPSP Job Text Line";
        OldPSPJobTextLineLoc: Record "KVSPSAPSP Job Text Line";
        TransferExtendedText: Codeunit KVSPSATransferExtendedText;
    begin
        if not SaveExtTxt then
            // ToDo : Uncomment with BC Version 25.1
            //TransferExtendedText.TransferExtendedTextsFromTypeToBudgetline(NewPSAJobBudgetLineVar);
        exit;

        OldPSPJobTextLineLoc.SetRange("Table Name", OldPSPJobTextLineLoc."Table Name"::"PSA Job Budgetline"); //BudgetLine
        OldPSPJobTextLineLoc.SetRange("Job No.", PSAJobBudgetLine."Job No.");
        OldPSPJobTextLineLoc.SetRange("Job Budget Name", PSAJobBudgetLine."Job Budget Name");
        OldPSPJobTextLineLoc.SetRange("Version No.", PSAJobBudgetLine."Version No.");
        OldPSPJobTextLineLoc.SetRange("Table Line", PSAJobBudgetLine."PSP Line No.");
        OldPSPJobTextLineLoc.SetRange("Budget Line No.", PSAJobBudgetLine."Line No.");
        if not OldPSPJobTextLineLoc.FindSet(false) then
            exit;
        repeat
            NewPSPLineTextLoc.Init();
            NewPSPLineTextLoc := OldPSPJobTextLineLoc;
            NewPSPLineTextLoc."Budget Line No." := NewPSAJobBudgetLineVar."Line No.";
            NewPSPLineTextLoc.Insert();
        until OldPSPJobTextLineLoc.Next() = 0;
    end;

    local procedure OnOpenRequestPage()
    begin
        CheckBudgetLine();

        PriceForOldLine := PSAJobBudgetLine."Direct Unit Cost (LCY)";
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
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
        PSAJobBudgetLine.Validate("Direct Unit Cost (LCY)", PriceForOldLine);
        PSAJobBudgetLine.Validate("Progress %");
        PSAJobBudgetLine.Modify(false);
        SingleInstanceMgt.SetAllowUserJobStatusBudgetChange();
    end;
}
