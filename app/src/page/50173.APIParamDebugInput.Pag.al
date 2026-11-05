page 50173 "HISAPIParamDebugInput"
{
    Caption = 'API Parameter (Debug)';
    PageType = StandardDialog;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            field(ParamValue; ParamValue)
            {
                ApplicationArea = All;
                Caption = 'API Parameters';
                MultiLine = true;
                Editable = true;
                ShowCaption = true;
            }
        }
    }

    procedure SetParam(Param: Text)
    begin
        ParamValue := Param;
    end;

    procedure GetParam(): Text
    begin
        exit(ParamValue);
    end;

    var
        ParamValue: Text;
}
