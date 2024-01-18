page 67455 "Posted Sales Adv.ClCr.Memo Sub"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 00  17.04.03 AZ.mr  Designed
    // 01  08.08.07 az.mz  field "Ex.Rate Diff.Advance" inserted
    // 02  26.06.14 mz     Pagetype changed from List to ListPart
    // 003 2016-08-11  mr                not necessary Shippment fields deleted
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
    // 02  2009-03-18  rd   3186         Code added in Description,Line Amount fields onformat to show begin and end totals.
    //                                   PositionNo field added
    // 03  2010-11-18  MR                adaption to KFW (Text Tables changed)
    // 004 2014-11-26  stw  610          Show Job Description, Job No. = Visible TRUE

    AutoSplitKey = true;
    Caption = 'Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Sales Cr.Memo Line";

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
                }
                field(Type; Type)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("No."; "No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Description; Description)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = KVSAZBase;
                    BlankZero = true;
                    Visible = true;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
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
                field("Ex.Rate Diff.Advance"; "Ex.Rate Diff.Advance")
                {
                    ApplicationArea = KVSAZBase;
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
                    Visible = false;
                }
                field("After Text"; "After Text")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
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
                        //This functionality was copied from page #67454. Unsupported part was commented. Please check it.
                        /*CurrPage.SalesCrMemoLines.PAGE.*/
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
                        // start kfw05.MS
                        //This functionality was copied from page #132. Unsupported part was commented. Please check it.
                        /*CurrPage.SalesInvLines.PAGE.*/
                        ShowPostSalesDocText(0);  // 0: Beginnig Text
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
                        //This functionality was copied from page #132. Unsupported part was commented. Please check it.
                        /*CurrPage.SalesInvLines.PAGE.*/
                        ShowPostSalesDocText(1);  // 1: Ending Text
                        // stop Kfw05.MS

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
    end;

    var
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        DescriptionIndent: Integer;
        [InDataSet]
        "Line AmountEmphasize": Boolean;
        _KFWV_: Integer;
        SalesPostLib: Codeunit "Sales Post Lib";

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
    procedure ShowPostSalesDocText(positionPar: Option Beginning,Ending)
    begin
        // Start kfw05.MS
        SalesPostLib.ShowPostSalesDocTextLines(
          1, "Document No.", "Line No.",          // 1: "Document Type"::Invoice
          positionPar)
        // Stop kfw05.MS
    end;
}

