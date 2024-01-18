page 67433 "Purch.Advance Invoice Subform"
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
    // 02  28.04.03    az.mr             CurrForm."Entry No. Planning Entry" Visible = yes, LookupForm-ID changed
    // 03  13.05.03    az.mr             OptionString in Type changed:
    //                                     ,Account (G/L),,,,,,,,Heading,Begin-Total,End-Total
    // 03  26.01.05    az.mz             Upgrade 4.00 -> point 03 only Account (G/L)
    // 04  13.07.07    az.mz             Delete function 'GetPhaseTaskStep'
    // 05  08.08.07    az.mz             delete fields "Ex.Rate Diff.Advance" an net Amount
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
    // 01  2006-10-24  mr                Fields inserted: "Work Paket Code","Phase Code","Task Code","Step Code"
    //                                   "Job No" visible= Yes
    // 02  2007-07-25  mr                New function GetActivity + in Onlookup WorkPackage
    // 03  2007-11-05  kpk  3072         New Fields "Header" & "Footer"
    //                                   Function "ShowExtText" created
    // 04  2009-01-08  mr   3173         GetActivity: GetDimensions
    // 05  2009-03-20  rd   3186         PositionNo added,New Option captions included heading,Begin-Total and End-Total,
    //                                   Code added in Description and Line Amount onformat trigger
    // 06  2009-04-20  mr                Construction deleted in function GetActivity
    // 07  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 08  2010-03-25  mr                PrintBold for SumLines
    // 009 2014-11-26  stw  610          Show Job Description
    // 010 2015-03-12  mr   722          Indention + not used fields deleted
    // 011 2015-06-19  stw  795          Implement GetActivityForSingleLine

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Purchase Line";
    SourceTableView = WHERE ("Document Type" = FILTER (Invoice));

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
                    OptionCaption = ' , Account (G/L),,,,,,,,Heading,Subtotal,End-Subtotal/Bundle,Bundle';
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
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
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
                    LookupPageID = "Purch. Advance Planning Entr.";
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

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GetActivity;
                    end;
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
                field("Work Type Code"; "Work Type Code")
                {
                    ApplicationArea = KVSAZBase;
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
                action("Get Work Package")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = 'Get Work Package';
                    Image = TransferToLines;

                    trigger OnAction()
                    begin
                        GetActivity;
                    end;
                }
            }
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
                        ShowPurchDocText(1);  // 1: Ending Text
                        // stop Kfw05.MS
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

        //start psa08.mr
        if Type in [Type::Heading, Type::Subtotal, Type::"End-Subtotal/Bundle"] then
            PrintBold := true
        else
            PrintBold := false;
        //stop psa08.mr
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

    local procedure ApproveCalcInvDisc()
    begin
        CODEUNIT.Run(CODEUNIT::"Purch.-Disc. (Yes/No)", Rec);
    end;

    [Scope('Internal')]
    procedure CalcInvDisc()
    begin
        CODEUNIT.Run(CODEUNIT::"Purch.-Calc.Discount", Rec);
    end;

    local procedure InsertExtendedText(Unconditionally: Boolean)
    begin
        if TransferExtendedText.PurchCheckIfAnyExtText(Rec, Unconditionally) then begin
            CurrPage.SaveRecord;
            TransferExtendedText.InsertPurchExtText(Rec);
        end;
        if TransferExtendedText.MakeUpdate then
            UpdateForm(true);
    end;

    [Scope('Internal')]
    procedure UpdateForm(SetSaveRecord: Boolean)
    begin
        CurrPage.Update(SetSaveRecord);
    end;

    local procedure NoOnAfterValidate()
    begin
        InsertExtendedText(false);
        if (Type = Type::"Charge (Item)") and ("No." <> xRec."No.") and
           (xRec."No." <> '')
        then
            CurrPage.SaveRecord;
    end;

    [Scope('Internal')]
    procedure _KFW_()
    begin
    end;

    local procedure ShowPurchDocText(positionPar: Option Beginning,Ending)
    begin
        // Start kfw05.MS
        PurchaseLib.ShowPurchDocTextLines(
          "Document Type", "Document No.", "Line No.",
          positionPar)
        // Stop kfw05.MS
    end;

    [Scope('Internal')]
    procedure _PSAF_()
    begin
    end;

    local procedure GetActivity()
    begin
        // START PSA011.stw
        GetActivitySingleLine;
        CurrPage.Update;
        // STOP PSA011.stw
    end;

    local procedure HeadlineOnPush()
    begin
        // start psa01.kpk
        ShowPurchDocText(0);
        // stop psa01.kpk
    end;

    local procedure ExtTextOnPush()
    begin
        // start psa01.kpk
        ShowPurchDocText(1);
        // stop psa01.kpk
    end;

    local procedure DescriptionOnFormat()
    begin
        //start psa05.rd
        if Indentation > 0 then
            DescriptionIndent := Indentation - 1;
        if Type in [Type::Heading, Type::Subtotal, Type::"End-Subtotal/Bundle"] then
            DescriptionEmphasize := true;
        //stop kpl05.cs
    end;

    local procedure LineAmountOnFormat(Text: Text[1024])
    begin
        //start psa05.rd
        if (Type = Type::"End-Subtotal/Bundle") and (Totaling <> '') then begin
            CalcFields(Subtotal);
            if IsServiceTier then
                "Line Amount" := Subtotal
            else
                Text := Format(Subtotal, 0, '<Precision,2:2><Standard Format,0>');
            "Line AmountEmphasize" := true;
        end;
        //stop psa05.rd
    end;
}

