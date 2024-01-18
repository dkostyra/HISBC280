page 67461 "Posted Purch. AdvCLCr.M. Subf."
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 00  17.04.03 AZ.mr  Designed
    // 01  08.08.07 az.mz  field "Ex.Rate Diff.Advance" inserted
    // 02  26.06.14 mz     Pagetype changed from List to ListPart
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
    // 02  2009-03-20  rd   4186         added Code in Description and LineAmount onformat trigger
    //                                   added new field PositionNo.
    // 03  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 04  2010-03-25  mr                PrintBold for SumLines
    // 005 2014-11-26  stw  610          Show Job Description, Job No. = Visible TRUE

    AutoSplitKey = true;
    Caption = 'Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Purch. Cr. Memo Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                IndentationColumn = DescriptionIndent;
                IndentationControls = Description;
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
                    Style = Strong;
                    StyleExpr = PrintBold;
                }
                field("No."; "No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Description; Description)
                {
                    ApplicationArea = KVSAZBase;
                    Style = Strong;
                    StyleExpr = PrintBold;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = KVSAZBase;
                    Style = Strong;
                    StyleExpr = PrintBold;
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = KVSAZBase;
                    BlankZero = true;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    ApplicationArea = KVSAZBase;
                    BlankZero = true;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Unit Price (LCY)"; "Unit Price (LCY)")
                {
                    ApplicationArea = KVSAZBase;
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
                field("Ex.Rate Diff.Advance"; "Ex.Rate Diff.Advance")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Allow Invoice Disc."; "Allow Invoice Disc.")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Job No."; "Job No.")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = true;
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
                field("Previous Text"; "Previous Text")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("After Text"; "After Text")
                {
                    ApplicationArea = KVSAZBase;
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
                        //This functionality was copied from page #67460. Unsupported part was commented. Please check it.
                        /*CurrPage.PurchCrMemoLines.PAGE.*/
                        _ShowDimensions;

                    end;
                }
                action("&Beginning Text")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Beginning Text';
                    Image = BeginningText;

                    trigger OnAction()
                    begin
                        // start kfw04.MS
                        //This functionality was copied from page #138. Unsupported part was commented. Please check it.
                        /*CurrPage.PurchInvLines.PAGE.*/
                        ShowPostPurchDocText(0);  // 0: Beginning Text
                        // stop Kfw04.MS

                    end;
                }
                action("&Ending Text")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Ending Text';
                    Image = EndingText;

                    trigger OnAction()
                    begin
                        // start kfw04.MS
                        //This functionality was copied from page #138. Unsupported part was commented. Please check it.
                        /*CurrPage.PurchInvLines.PAGE.*/
                        ShowPostPurchDocText(1);  // 1: Ending Text
                        // stop Kfw04.MS

                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        DescriptionIndent := 0;
        DescriptionOnFormat;
        LineAmountOnFormat(Format("Line Amount"));

        //start psa04.mr
        if Type in [Type::Heading, Type::Subtotal, Type::"End-Subtotal/Bundle"] then
            PrintBold := true
        else
            PrintBold := false;
        //stop psa04.mr
    end;

    var
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        DescriptionIndent: Integer;
        [InDataSet]
        "Line AmountEmphasize": Boolean;
        __KFW__: Integer;
        PurchasePostLib: Codeunit "Purchase Post Lib";
        [InDataSet]
        PrintBold: Boolean;

    [Scope('Internal')]
    procedure _ShowDimensions()
    begin
        Rec.ShowDimensions;
    end;

    [Scope('Internal')]
    procedure ShowDimensions()
    begin
        Rec.ShowDimensions;
    end;

    [Scope('Internal')]
    procedure _ShowItemTrackingLines()
    begin
        Rec.ShowItemTrackingLines;
    end;

    [Scope('Internal')]
    procedure ShowItemTrackingLines()
    begin
        Rec.ShowItemTrackingLines;
    end;

    local procedure DescriptionOnFormat()
    begin
        //start psa02.rd
        if Indentation > 0 then
            DescriptionIndent := Indentation - 1;
        if Type in [Type::Heading, Type::Subtotal, Type::"End-Subtotal/Bundle"] then
            DescriptionEmphasize := true;
        //stop kpl02.cs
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
    procedure ShowPostPurchDocText(positionPar: Option Beginning,Ending)
    begin
        // Start kfw03.MS
        PurchasePostLib.ShowPostPurchDocTextLines(
          1, "Document No.", "Line No.",          // 1: "Document Type"::Invoice
          positionPar)
        // Stop kfw03.MS
    end;
}

