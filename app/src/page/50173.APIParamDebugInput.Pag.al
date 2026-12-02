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
            field(ParamList; ParamList)
            {
                ApplicationArea = All;
                Caption = 'API Parameter List';
                MultiLine = true;
                Editable = false;
                ShowCaption = true;
            }
        }
    }

    procedure SetParam(Param: Text)
    begin
        ParamValue := Param;
        ParamList := 'includeSignatures,lastChanged,status,installationId,syncStatus,customerId,createdFrom,createdTo,ids,externalId';
    end;

    procedure GetParam(): Text
    begin
        exit(ParamValue);
    end;

    var
        ParamValue: Text;
        ParamList: Text;
}
