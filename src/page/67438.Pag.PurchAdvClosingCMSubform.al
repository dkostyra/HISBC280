page 67438 "Purch.Adv.Closing C.M.Subform"
{
    // ---------------------------------------------------------------
    // KUMAvision AG
    // Module : Advanced Payment (AZ)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // dg   Dirk Grigutsch
    // mr   Michael Romano
    // mz   Monkika Ziegelin
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  14.04.03    AZ.dg             created
    // 02  13.05.03    az.mr             OptionString in Type changed:
    //                                   ,Account (G/L),,,,,,,,Heading,Begin-Total,End-Total
    // 03  26.01.05    az.mz             Upgrade 4.00 -> point 02 Only G/L Account
    // 04  06.08.07    az.mz             Delete fields AdvPay. NetAmount, AdvPay. NetAmount (LCY)
    // 05  26.06.14    mz                Pagetype changed from List to ListPart
    // 006 2016-10-17  mr                missing Bundle in Option
    // 
    // ---------------------------------------------------------------
    // KUMAvision AG
    // Module : Project PSA
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-11-05  kpk  3072         New Fields "Header" & "Footer"
    //                                   Function "ShowExtText" created
    // 02  2007-07-25  mr                WorkPackageCode, Phase Code etc.
    // 03  2009-03-20  rd   3186         PositionNo added,New Option captions included Heading,Begin-Total and End-Total,
    //                                   Code added in Description and Line Amount onformat trigger
    // 04  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 05  2010-03-25  mr                PrintBold for SumLines
    // 006 2014-11-26  stw  610          Show Job Description
    // 007 2015-03-12  mr   722          Indention deleted

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Purchase Line";
    SourceTableView = WHERE ("Document Type" = FILTER ("Credit Memo"));

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Position No."; "Position No.")
                {
                    ApplicationArea = KVSAZBase;
                    Style = Strong;
                    StyleExpr = PrintBold;
                }
                field(Type; Type)
                {
                    ApplicationArea = KVSAZBase;
                    OptionCaption = ' ,Account (G/L),,,,,,,,Heading,Subtotal,End-Subtotal/Bundle,Bundle';
                    Style = Strong;
                    StyleExpr = PrintBold;
                }
                field("No."; "No.")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        ShowShortcutDimCode(ShortcutDimCode);
                        NoOnAfterValidate;
                    end;
                }
                field(Description; Description)
                {
                    ApplicationArea = KVSAZBase;
                    Style = Strong;
                    StyleExpr = PrintBold;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = KVSAZBase;
                    BlankZero = true;
                }
                field("Gen. Prod. Posting Group"; "Gen. Prod. Posting Group")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Entry No. Planning Entry"; "Entry No. Planning Entry")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Visible = false;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    ApplicationArea = KVSAZBase;
                    BlankZero = true;
                }
                field("Line Amount"; "Line Amount")
                {
                    ApplicationArea = KVSAZBase;
                    BlankZero = true;
                    Style = Strong;
                    StyleExpr = PrintBold;
                }
                field("Entry No. Advance Entry"; "Entry No. Advance Entry")
                {
                    ApplicationArea = KVSAZBase;
                    Editable = false;
                    Visible = false;
                }
                field("Ex.Rate Diff.Advance"; "Ex.Rate Diff.Advance")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Line Discount %"; "Line Discount %")
                {
                    ApplicationArea = KVSAZBase;
                    BlankZero = true;
                }
                field("Line Discount Amount"; "Line Discount Amount")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Allow Invoice Disc."; "Allow Invoice Disc.")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Inv. Discount Amount"; "Inv. Discount Amount")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Job No."; "Job No.")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        ShowShortcutDimCode(ShortcutDimCode);
                    end;
                }
                field("Job Description"; "Job Description")
                {
                    ApplicationArea = KVSAZBase;
                    DrillDown = false;
                    Visible = false;
                }
                field("Work Package Code"; "Work Package Code")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Phase Code"; "Phase Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Task Code"; "Task Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Step Code"; "Step Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("ShortcutDimCode[3]"; ShortcutDimCode[3])
                {
                    ApplicationArea = KVSAZBase;
                    CaptionClass = '1,2,3';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(3, ShortcutDimCode[3]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(3, ShortcutDimCode[3]);
                    end;
                }
                field("ShortcutDimCode[4]"; ShortcutDimCode[4])
                {
                    ApplicationArea = KVSAZBase;
                    CaptionClass = '1,2,4';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(4, ShortcutDimCode[4]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(4, ShortcutDimCode[4]);
                    end;
                }
                field("ShortcutDimCode[5]"; ShortcutDimCode[5])
                {
                    ApplicationArea = KVSAZBase;
                    CaptionClass = '1,2,5';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(5, ShortcutDimCode[5]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(5, ShortcutDimCode[5]);
                    end;
                }
                field("ShortcutDimCode[6]"; ShortcutDimCode[6])
                {
                    ApplicationArea = KVSAZBase;
                    CaptionClass = '1,2,6';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(6, ShortcutDimCode[6]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(6, ShortcutDimCode[6]);
                    end;
                }
                field("ShortcutDimCode[7]"; ShortcutDimCode[7])
                {
                    ApplicationArea = KVSAZBase;
                    CaptionClass = '1,2,7';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(7, ShortcutDimCode[7]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(7, ShortcutDimCode[7]);
                    end;
                }
                field("ShortcutDimCode[8]"; ShortcutDimCode[8])
                {
                    ApplicationArea = KVSAZBase;
                    CaptionClass = '1,2,8';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(8, ShortcutDimCode[8]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(8, ShortcutDimCode[8]);
                    end;
                }
                field("Previous Text"; "Previous Text")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        HeadlineOnPush;
                    end;
                }
                field("After Text"; "After Text")
                {
                    ApplicationArea = KVSAZBase;

                    trigger OnValidate()
                    begin
                        ExtTextOnPush;
                    end;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action(Dimensions)
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        ShowDimensions;
                    end;
                }
                action("&Beginning Text")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Beginning Text';
                    Image = BeginningText;

                    trigger OnAction()
                    begin
                        // start kfw05.MS
                        ShowPurchDocText(0);  // 0: Beginning Text
                        // stop Kfw05.MS
                    end;
                }
                action("&Ending Text")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Ending Text';
                    Image = EndingText;

                    trigger OnAction()
                    begin
                        // start kfw05.MS
                        ShowPurchDocText(1);  // 1: Ending Text
                        // stop Kfw05.MS
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Calculate &Invoice Discount")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Calculate &Invoice Discount';
                    Image = CalculateInvoiceDiscount;

                    trigger OnAction()
                    begin
                        ApproveCalcInvDisc;
                    end;
                }
                action("Insert &Ext. Texts")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Insert &Ext. Texts';
                    Image = EditReminder;

                    trigger OnAction()
                    begin
                        InsertExtendedText(true);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        DescriptionIndent := 0;
        ShowShortcutDimCode(ShortcutDimCode);
        DescriptionOnFormat;
        LineAmountOnFormat(Format("Line Amount"));

        //start psa05.mr
        if Type in [Type::Heading, Type::Subtotal, Type::"End-Subtotal/Bundle"] then
            PrintBold := true
        else
            PrintBold := false;
        //stop psa05.mr
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Type := xRec.Type;
        Clear(ShortcutDimCode);
    end;

    var
        PurchHeader: Record "Purchase Header";
        ItemCrossReference: Record "Item Cross Reference";
        TransferExtendedText: Codeunit "Transfer Extended Text";
        ShortcutDimCode: array[8] of Code[20];
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        DescriptionIndent: Integer;
        [InDataSet]
        "Line AmountEmphasize": Boolean;
        _KFW__: Integer;
        PurchaseLib: Codeunit "Purchase Lib";
        [InDataSet]
        PrintBold: Boolean;

    [Scope('Internal')]
    procedure ApproveCalcInvDisc()
    begin
        CODEUNIT.Run(CODEUNIT::"Purch.-Disc. (Yes/No)", Rec);
    end;

    [Scope('Internal')]
    procedure CalcInvDisc()
    begin
        CODEUNIT.Run(CODEUNIT::"Purch.-Calc.Discount", Rec);
    end;

    [Scope('Internal')]
    procedure ExplodeBOM()
    begin
        CODEUNIT.Run(CODEUNIT::"Purch.-Explode BOM", Rec);
    end;

    [Scope('Internal')]
    procedure GetReceipt()
    begin
        CODEUNIT.Run(CODEUNIT::"Purch.-Get Receipt", Rec);
    end;

    [Scope('Internal')]
    procedure GetPhaseTaskStep()
    begin
        CODEUNIT.Run(CODEUNIT::Codeunit75, Rec);
    end;

    [Scope('Internal')]
    procedure InsertExtendedText(Unconditionally: Boolean)
    begin
        if TransferExtendedText.PurchCheckIfAnyExtText(Rec, Unconditionally) then begin
            CurrPage.SaveRecord;
            TransferExtendedText.InsertPurchExtText(Rec);
        end;
        if TransferExtendedText.MakeUpdate then
            UpdateForm(true);
    end;

    [Scope('Internal')]
    procedure ShowDimensions()
    begin
        Rec.ShowDimensions;
    end;

    [Scope('Internal')]
    procedure ItemChargeAssgnt()
    begin
        Rec.ShowItemChargeAssgnt;
    end;

    [Scope('Internal')]
    procedure OpenItemTrackingLines()
    begin
        Rec.OpenItemTrackingLines;
    end;

    [Scope('Internal')]
    procedure UpdateForm(SetSaveRecord: Boolean)
    begin
        CurrPage.Update(SetSaveRecord);
    end;

    [Scope('Internal')]
    procedure "--PSA--"()
    begin
    end;

    [Scope('Internal')]
    procedure ShowExtText("Header/Footer": Option Headline,ExtText)
    begin
        ShowPurchDocText("Header/Footer");
    end;

    local procedure NoOnAfterValidate()
    begin
        InsertExtendedText(false);
        if (Type = Type::"Charge (Item)") and ("No." <> xRec."No.") and
           (xRec."No." <> '')
        then
            CurrPage.SaveRecord;
    end;

    local procedure HeadlineOnPush()
    begin
        // start psa01.kpk
        ShowExtText(0);
        // stop psa01.kpk
    end;

    local procedure ExtTextOnPush()
    begin
        // start psa01.kpk
        ShowExtText(1);
        // stop psa01.kpk
    end;

    local procedure DescriptionOnFormat()
    begin
        //start psa02.rd
        if Indentation > 0 then
            DescriptionIndent := Indentation - 1;

        if Type in [Type::Heading, Type::Subtotal, Type::"End-Subtotal/Bundle"] then
            DescriptionEmphasize := true;
        //stop psa02.rd
    end;

    local procedure LineAmountOnFormat(Text: Text[1024])
    begin
        //start psa02.rd
        if (Type = Type::"End-Subtotal/Bundle") and (Totaling <> '') then begin
            CalcFields(Subtotal);
            if IsServiceTier then
                "Line Amount" := Subtotal
            else
                Text := Format(Subtotal, 0, '<Precision,2:2><Standard Format,0>');
            "Line AmountEmphasize" := true;
        end;
        //stop psa02.rd
    end;

    [Scope('Internal')]
    procedure _KFW_()
    begin
    end;

    [Scope('Internal')]
    procedure ShowPurchDocText(positionPar: Option Beginning,Ending)
    begin
        // Start kfw05.MS
        PurchaseLib.ShowPurchDocTextLines(
          "Document Type", "Document No.", "Line No.",
          positionPar)
        // Stop kfw05.MS
    end;
}

