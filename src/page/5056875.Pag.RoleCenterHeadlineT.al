page 5056875 "HISRole Center Headline/T"
{
    Caption = 'Remark';
    PageType = Card;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(GIDTEXT; GtText)
                {
                    ApplicationArea = All;
                    Caption = 'Remark';

                    trigger OnValidate()
                    begin
                        RemarkBack;
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false), GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
        end else begin
            GbPermissionEnabled := true;
        end;
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GtText: Text[80];
        GtTextBack: Text[80];

    [Scope('Internal')]
    procedure RemarkDef(PtRemark: Text[80])
    begin
        GtText := PtRemark;
    end;

    [Scope('Internal')]
    procedure RemarkBack() RtTextBack: Text[80]
    begin
        if GtText <> '' then begin
            RtTextBack := GtText;
            exit(RtTextBack);
        end;
    end;
}

