page 50042 HISHtmlEditPrevInsuranceText
{
    ApplicationArea = All;
    Caption = 'HTML Editor Preview';
    PageType = CardPart;
    SourceTable = HISInsuranceTextLine;
    layout
    {
        area(Content)
        {
#pragma warning disable AL0432
            usercontrol(Preview; KVSKBAHtmlEditor)
#pragma warning restore AL0432
            {
                trigger AddInReady()
                begin
                    PreviewOnAddinReady();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetText();
    end;

    var
        EditorInitialized: Boolean;
        PreviewAddInReady: Boolean;
        HtmlText: Text;

    internal procedure SetText()
    begin

        if PreviewAddInReady then begin
            HtmlText := Rec.GetBlobText();
            CurrPage.Preview.SetText(HtmlText);
        end;
    end;

    local procedure PreviewOnAddinReady()
    begin
        //code moved from trigger
        PreviewAddInReady := true;
        HtmlText := Rec.GetBlobText();
        CurrPage.Preview.SetText(HtmlText);

        if not EditorInitialized then begin
            EditorInitialized := true;
            CurrPage.Preview.Config('mode', 'preview');
            CurrPage.Preview.Config('readonly', 'true');
            CurrPage.Preview.Config('language', Format(GlobalLanguage()));
            CurrPage.Preview.Init();
            CurrPage.Preview.SetText(HtmlText);
            CurrPage.Update(false);
        end;
    end;
}
