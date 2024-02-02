#pragma implicitwith disable
page 50032 "HISAudit Subpage"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Audit Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "HISAudit Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Audit No."; Rec."Audit No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Audit Code"; Rec."Audit Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Question; Rec.Question)
                {
                    Editable = false;

                    trigger OnAssistEdit()
                    var
                        rAuditCode: Record "HISAudit Code";
                        fAuditHelp: Page "HISAudit Help Texts";
                    begin
                        rAuditCode.SetRange("Audit Type", Rec."Audit Type");
                        rAuditCode.SetRange(Code, Rec."Audit Code");
                        if rAuditCode.FindFirst then begin
                            fAuditHelp.SetTableView(rAuditCode);
                            fAuditHelp.RunModal;
                        end;
                    end;
                }
                field(Rating; Rec.Rating)
                {
                    DecimalPlaces = 0 : 2;
                    Importance = Promoted;
                    Style = Strong;
                    StyleExpr = TRUE;
                    Visible = NOT bIsBool;

                    trigger OnValidate()
                    begin
                        //GenerateProgressBar;
                    end;
                }
                field("Full Points"; Rec."Full Points")
                {
                    Caption = 'Volle Punktzahl';
                    Visible = NOT bIsBool;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field(YesNo; Rec."Yes-No")
                {
                    Caption = 'Yes/No';
                    Visible = bIsBool;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field(Comment; Rec.Comment) { }
                field(Indicator; Rec.Indicator)
                {
                    Visible = false;
                }
                field("Min. Value"; Rec."Min. Value")
                {
                    Caption = 'Min. Value';
                    Lookup = false;
                    Visible = NOT bIsBool;
                }
                field("Max. Value"; Rec."Max. Value")
                {
                    Caption = 'Max. Value';
                    Lookup = false;
                    Visible = NOT bIsBool;
                }
                field(Percent; Rec.Percent)
                {
                    Caption = 'Percent';
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        //GenerateProgressBar;
                    end;
                }
                field("Weightning Factor"; Rec."Weightning Factor")
                {
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 0:2;
                    Visible = false;
                }
                field("Weightning Value"; Rec."Weightning Value")
                {
                    DecimalPlaces = 0 : 2;
                    Visible = false;
                }
                field("Relevant to Assessment"; Rec."Relevant to Assessment")
                {
                    Editable = true;
                }
                field("Progress Bar"; Rec."Progress Bar")
                {
                    Editable = false;
                }
                field("Relevance definable"; Rec."Relevance definable")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        //GenerateProgressBar;
    end;

    trigger OnDeleteRecord(): Boolean
    var
        rAuditHeader: Record "HISAudit Header";
    begin
        rAuditHeader.Get(Rec."Audit No.");
        rAuditHeader.TestStatusOpen;
    end;

    trigger OnModifyRecord(): Boolean
    var
        rAuditHeader: Record "HISAudit Header";
    begin
        rAuditHeader.Get(Rec."Audit No.");
        rAuditHeader.TestStatusOpen;
    end;

    var
        dPercent: Decimal;
        bIsBool: Boolean;
        tBoolCaption: Text[50];

    // local procedure GenerateProgressBar()
    // var
    //     XPosition: Integer;
    //     YPosition: Integer;
    //     Width: Integer;
    //     Height: Integer;
    //     DrawingBitmap: DotNet Bitmap;
    //     DrawingGraphics: DotNet Graphics;
    //     DrawingPen: DotNet Pen;
    //     DrawingSolidBrush: DotNet SolidBrush;
    //     DrawingColor: DotNet Color;
    //     DrawingImageFormat: DotNet ImageFormat;
    //     DrawingFont: DotNet Font;
    //     DrawingInStream: InStream;
    // begin
    //     XPosition := 0;
    //     YPosition := 0;
    //     Width := 200;
    //     Height := 20;

    //     // Create bitmap
    //     DrawingBitmap := DrawingBitmap.Bitmap(Width, Height);   // Bitmap size
    //     DrawingGraphics := DrawingGraphics.FromImage(DrawingBitmap);

    //     // Draw a filled rectangle representing the progress (different colors because we can :-))
    //     if Percent <= 30 then
    //         DrawingSolidBrush := DrawingSolidBrush.SolidBrush(DrawingColor.Red);
    //     if Percent > 30 then
    //         DrawingSolidBrush := DrawingSolidBrush.SolidBrush(DrawingColor.Orange);
    //     if Percent > 50 then
    //         DrawingSolidBrush := DrawingSolidBrush.SolidBrush(DrawingColor.Yellow);
    //     if Percent > 70 then
    //         DrawingSolidBrush := DrawingSolidBrush.SolidBrush(DrawingColor.Green);
    //     if Percent > 90 then
    //         DrawingSolidBrush := DrawingSolidBrush.SolidBrush(DrawingColor.LightBlue);
    //     DrawingGraphics.FillRectangle(DrawingSolidBrush, XPosition, YPosition, (Percent * 2) - 1, Height - 1);

    //     // Draw a rectangle for the entire bar
    //     DrawingPen := DrawingPen.Pen(DrawingColor.Black, 1);
    //     DrawingGraphics.DrawRectangle(DrawingPen, XPosition, YPosition, Width - 1, Height - 1);

    //     // Add Progress as Text
    //     DrawingFont := DrawingFont.Font('Arial', 10);
    //     DrawingSolidBrush := DrawingSolidBrush.SolidBrush(DrawingColor.Black);
    //     DrawingGraphics.DrawString(Format(Round(Percent, 0.1)) + ' %', DrawingFont, DrawingSolidBrush, 5, 2);

    //     // Stream the bitmap back for presentation to the user
    //     "Progress Bar".CreateInStream(DrawingInStream);
    //     DrawingBitmap.Save(DrawingInStream, DrawingImageFormat.Png);
    // end;

    internal procedure SetPagelayout(pIsBool: Boolean)
    begin
        bIsBool := pIsBool;
    end;
}

#pragma implicitwith restore

