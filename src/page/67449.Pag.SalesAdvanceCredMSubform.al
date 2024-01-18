page 67449 "Sales Advance Cred.M. Subform"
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
    // 01  14.04.03    AZ.mf             created
    // 02  13.05.03    az.mr             OptionString in Type changed:
    //                                   ,Account (G/L),,,,,,,,Heading,Begin-Total,End-Total
    // 03  26.01.05    az.mz             Upgrade 4.00 -> point 02 Only G/L Account
    // 04  20.01.14    mz                PageType Change from List to ListPart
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
    // 01  2005-07-15  mr                New Fields Phase code, Task Code Step Code, Work Paket code
    //                                   New Function GetActivity
    //                                   JobNo: Visible=Yes
    //                                   GetActivity in OnLookup in Field "Work Paket Code"
    // 02  2007-11-05  kpk  3072         New Fields "Header" & "Footer"
    //                                   Function "ShowExtText" created
    // 03  2009-01-08  mr   3173         GetActivity: GetDimensions
    // 04  2009-03-17  rd   3186         Type Option captions extended, code added in Description,LineAmount OnFormat trigger
    //                                   PositionNo added
    // 05  2009-04-20  mr                Construction deleted in function GetActivity
    // 06  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 07  2010-03-25  mr                PrintBold for SumLines
    // 008 2014-11-25  stw  610          Show Job Description
    // 009 2015-03-12  mr   722          Indention deleted
    // 010 2015-06-17  stw  795          One Implementation of getActivity

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Sales Line";
    SourceTableView = SORTING ("Document Type", "Document No.", "Line No.")
                      WHERE ("Document Type" = CONST ("Credit Memo"),
                            Advance = CONST (true),
                            "Advance Document Type" = CONST ("AdvCredit Memo"));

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
                    OptionCaption = ' ,G/L Account,,,,,,,,Heading,Subtotal,End-Subtotal/Bundle,Bundle';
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

                    trigger OnValidate()
                    begin
                        QuantityOnAfterValidate;
                    end;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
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
                }
                field("Unit Price"; "Unit Price")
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
                        // start kfw06.MS
                        ShowSalesDocText(0);  // 0: Beginning Text
                        // stop Kfw06.MS
                    end;
                }
                action("&Ending Text")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Ending Text';
                    Image = EndingText;

                    trigger OnAction()
                    begin
                        // start kfw06.MS
                        ShowSalesDocText(1);  // 1: Ending Text
                        // stop Kfw06.MS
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
                        //This functionality was copied from page #67423. Unsupported part was commented. Please check it.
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
        }
    }

    trigger OnAfterGetRecord()
    begin
        DescriptionIndent := 0;
        ShowShortcutDimCode(ShortcutDimCode);
        DescriptionOnFormat;
        LineAmountOnFormat(Format("Line Amount"));

        //start psa07.mr
        if Type in [Type::Heading, Type::Subtotal, Type::"End-Subtotal/Bundle"] then
            PrintBold := true
        else
            PrintBold := false;
        //stop psa07.mr
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Type := xRec.Type;
        Clear(ShortcutDimCode);
    end;

    var
        SalesHeader: Record "Sales Header";
        ItemCrossReference: Record "Item Cross Reference";
        TransferExtendedText: Codeunit "Transfer Extended Text";
        ShortcutDimCode: array[8] of Code[20];
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        DescriptionIndent: Integer;
        [InDataSet]
        "Line AmountEmphasize": Boolean;
        __KFWV__: Integer;
        SalesLib: Codeunit "Sales Lib";
        [InDataSet]
        PrintBold: Boolean;

    local procedure ApproveCalcInvDisc()
    begin
        CODEUNIT.Run(CODEUNIT::"Sales-Disc. (Yes/No)", Rec);
    end;

    [Scope('Internal')]
    procedure CalcInvDisc()
    begin
        CODEUNIT.Run(CODEUNIT::"Sales-Calc. Discount", Rec);
    end;

    local procedure InsertExtendedText(Unconditionally: Boolean)
    begin
        if TransferExtendedText.SalesCheckIfAnyExtText(Rec, Unconditionally) then begin
            CurrPage.SaveRecord;
            TransferExtendedText.InsertSalesExtText(Rec);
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

    local procedure QuantityOnAfterValidate()
    begin
        if Reserve = Reserve::Always then begin
            CurrPage.SaveRecord;
            AutoReserve;
        end;
    end;

    local procedure HeadlineOnPush()
    begin
        //start psa01.kpk
        ShowSalesDocText(0);
        //stop psa01.kpk
    end;

    local procedure ExtTextOnPush()
    begin
        //start psa01.kpk
        ShowSalesDocText(1);
        //stop psa01.kpk
    end;

    local procedure DescriptionOnFormat()
    begin
        //start psa04.rd
        if Indentation > 0 then
            DescriptionIndent := Indentation - 1;

        if Type in [Type::Heading, Type::Subtotal, Type::"End-Subtotal/Bundle"] then
            DescriptionEmphasize := true;
        //stop psa04.rd
    end;

    local procedure LineAmountOnFormat(Text: Text[1024])
    begin
        //start psa04.rd
        if (Type = Type::"End-Subtotal/Bundle") and (Totaling <> '') then begin
            CalcFields(Subtotal);
            if IsServiceTier then
                "Line Amount" := Subtotal
            else
                Text := Format(Subtotal, 0, '<Precision,2:2><Standard Format,0>');
            "Line AmountEmphasize" := true;
        end;
        //stop psa04.rd
    end;

    [Scope('Internal')]
    procedure _KFWF_()
    begin
    end;

    local procedure ShowSalesDocText(positionPar: Option Beginning,Ending)
    begin
        // Start kfw04.MS
        SalesLib.ShowSalesDocTextLines(
          "Document Type", "Document No.", "Line No.",
          positionPar)
        // Stop kfw04.MS
    end;

    [Scope('Internal')]
    procedure _PSAF_()
    begin
    end;

    local procedure GetActivity()
    begin
        // START PSA010.stw
        GetActivitySingleLine;
        CurrPage.Update;
        // STOP PSA010.stw
    end;
}

