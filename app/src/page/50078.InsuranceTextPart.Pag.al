page 50078 HISInsuranceTextPart
{
    ApplicationArea = All;
    UsageCategory = None;
    AutoSplitKey = true;
    Caption = 'Insurance Text';
    PageType = ListPart;
    SourceTable = HISInsuranceTextLine;
    SourceTableView = sorting("Table No.", Code, "Line No.")
                      order(ascending);

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Text"; Rec.Text)
                {
                    trigger OnValidate()
                    var
                        HISInsuranceText: Record HISInsuranceTextLine;
                        HadValue: Boolean;
                    begin
                        HadValue := (xRec.GetBlobText() <> '') or (xRec.Text <> '');
                        if (Rec.GetPlainBlobText() = '') and (Rec.Text = '') and not HadValue then begin
                            HISInsuranceText.CopyFilters(Rec);
                            if Rec.Delete(false) then;
                            Rec.CopyFilters(HISInsuranceText);
                            CurrPage.Update(false);
                        end;
                    end;
                }
                field(Html; Rec.GetBlobText())
                {
                    Caption = 'HTML Text';
                    Editable = false;
                    ToolTip = ' ', Locked = true;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        OpenEditor('full');
                    end;
                }
                field(PlainText; Rec.GetPlainBlobText())
                {
                    Caption = 'Plain Preview';
                    ToolTip = ' ', Locked = true;

                    trigger OnDrillDown()
                    begin
                        OpenEditor('full');
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Editor)
            {
                Caption = 'Formatting Editor';
                Image = Entries;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                begin
                    OpenEditor('full');
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Text := '';
        Rec.Separator := Enum::KVSKBASeparator::"Carriage Return";
    end;

    internal procedure OpenEditor(ModePar: Text)
    var
        HISInsuranceTextLine: Record HISInsuranceTextLine;
        KVSKBAHTMLEditor: Page KVSKBAHtmlEditor;
        HadValue: Boolean;
    begin
        HISInsuranceTextLine.CopyFilters(Rec);
        HadValue := (Rec.GetBlobText() <> '') or (Rec.Text <> '');

        KVSKBAHTMLEditor.SetText(Rec.GetBlobText());
        KVSKBAHTMLEditor.SetMode(ModePar);
        KVSKBAHTMLEditor.RunModal();
        if not KVSKBAHTMLEditor.SavingChanges() then
            Error('');
        if (KVSKBAHTMLEditor.GetText() = '') and (Rec.Text = '') and not HadValue then begin
            if Rec.Delete(false) then;
            Rec.CopyFilters(HISInsuranceTextLine);
            CurrPage.Update(false);
        end else begin
            Rec.SetBlobText(KVSKBAHTMLEditor.GetText());
            Clear(xRec); // Necessary, Different cases: 1st: Deleted record keeps last line no., error "Do you want to rename record"
            CurrPage.SaveRecord();
            Rec.CopyFilters(HISInsuranceTextLine);
            CurrPage.Update(true);
        end;
    end;
}