pageextension 50332 HISpageextension50332 extends "Check/Analysis/T"
{
    layout
    {
        modify("50564001")
        {
            ApplicationArea = All;
        }
        modify("50564002")
        {
            ApplicationArea = All;
        }
        modify("50564003")
        {
            ApplicationArea = All;
        }
        modify("50564004")
        {
            ApplicationArea = All;
        }
        modify("50564005")
        {
            ApplicationArea = All;
        }
        modify("50564006")
        {
            ApplicationArea = All;
        }
        modify("50564007")
        {
            ApplicationArea = All;
        }
        modify("50564008")
        {
            ApplicationArea = All;
        }
        modify("50564009")
        {
            ApplicationArea = All;
        }
        modify("505640010")
        {
            ApplicationArea = All;
        }
        modify("505640011")
        {
            ApplicationArea = All;
        }
        modify("505640012")
        {
            ApplicationArea = All;
        }
        modify("50564011")
        {
            ApplicationArea = All;
        }
        modify("50564012")
        {
            ApplicationArea = All;
        }
        modify("50564013")
        {
            ApplicationArea = All;
        }
        modify("50564014")
        {
            ApplicationArea = All;
        }
        modify("50564015")
        {
            ApplicationArea = All;
        }
        modify("50564016")
        {
            ApplicationArea = All;
        }
        modify("50563201")
        {
            ApplicationArea = All;
        }
        modify("505632021")
        {
            ApplicationArea = All;
        }
        modify("505632022")
        {
            ApplicationArea = All;
        }
        modify("50563203")
        {
            ApplicationArea = All;
        }
        modify("50563204")
        {
            ApplicationArea = All;
        }
        modify("505632051")
        {
            ApplicationArea = All;
        }
        modify("505632052")
        {
            ApplicationArea = All;
        }
        modify("50563206")
        {
            ApplicationArea = All;
        }
        modify("50563207")
        {
            ApplicationArea = All;
        }
        modify("50564201")
        {
            ApplicationArea = All;
        }
        modify("50564202")
        {
            ApplicationArea = All;
        }
        modify("50564203")
        {
            ApplicationArea = All;
        }
        modify("50564204")
        {
            ApplicationArea = All;
        }
        modify("50563051")
        {
            ApplicationArea = All;
        }
        modify("50563052")
        {
            ApplicationArea = All;
        }
        modify("505630531")
        {
            ApplicationArea = All;
        }
        modify("505630532")
        {
            ApplicationArea = All;
        }
        modify("505630533")
        {
            ApplicationArea = All;
        }
        modify("50565021")
        {
            ApplicationArea = All;
        }
        modify("50565022")
        {
            ApplicationArea = All;
        }
        modify("50565023")
        {
            ApplicationArea = All;
        }
        modify("50565024")
        {
            ApplicationArea = All;
        }
        modify("50565025")
        {
            ApplicationArea = All;
        }
        modify("505650212")
        {
            ApplicationArea = All;
        }
        modify("50565026")
        {
            ApplicationArea = All;
        }
        modify("50565027")
        {
            ApplicationArea = All;
        }
        modify("50565028")
        {
            ApplicationArea = All;
        }
        modify("50565029")
        {
            ApplicationArea = All;
        }
        modify("505650210")
        {
            ApplicationArea = All;
        }
        modify("505650211")
        {
            ApplicationArea = All;
        }
        modify("505650220")
        {
            ApplicationArea = All;
        }
        modify("505650221")
        {
            ApplicationArea = All;
        }
        modify("505650222")
        {
            ApplicationArea = All;
        }
        modify("505650223")
        {
            ApplicationArea = All;
        }
        modify("505650224")
        {
            ApplicationArea = All;
        }
        modify("505650225")
        {
            ApplicationArea = All;
        }
        modify("505650226")
        {
            ApplicationArea = All;
        }
        modify("505650227")
        {
            ApplicationArea = All;
        }
        modify("505650213")
        {
            ApplicationArea = All;
        }
        modify("505650214")
        {
            ApplicationArea = All;
        }
        modify("505650215")
        {
            ApplicationArea = All;
        }
        modify("505650216")
        {
            ApplicationArea = All;
        }
        modify("505650217")
        {
            ApplicationArea = All;
        }
        modify("505650218")
        {
            ApplicationArea = All;
        }
        modify("505650219")
        {
            ApplicationArea = All;
        }
        modify("50567061")
        {
            ApplicationArea = All;
        }
        modify("50567062")
        {
            ApplicationArea = All;
        }
        modify("50567063")
        {
            ApplicationArea = All;
        }
        addafter("50564003")
        {
            field(HIS505640013; "Longtext 1")
            {
                ApplicationArea = All;
                Caption = 'Description';
                Visible = "505640013Visible";
            }
        }
        addafter("50567063")
        {
            field(HIS50574001; "Code 5")
            {
                ApplicationArea = All;
                Caption = 'Time Account';
                Visible = "50574001Visible";
            }
            field(HIS50574002; "Longtext 1")
            {
                ApplicationArea = All;
                Caption = 'Description';
                Visible = "50574002Visible";
            }
            field(HIS50574003; "Shorttext 1")
            {
                ApplicationArea = All;
                Caption = 'Description 2';
                Visible = "50574003Visible";
            }
            field(HIS50574004; "Decimal 1")
            {
                ApplicationArea = All;
                Caption = 'Value';
                Visible = "50574004Visible";
            }
        }
    }
    actions
    {
        modify("<Action1000000008>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Select no tables")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        [InDataSet]
        "505640013Visible": Boolean;
        [InDataSet]
        "50574001Visible": Boolean;
        [InDataSet]
        "50574002Visible": Boolean;
        [InDataSet]
        "50574003Visible": Boolean;
        [InDataSet]
        "50574004Visible": Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        PageEditable := false;
        GbVisibleBtnForDynImport := false;
        "50564001Visible" := false;
        #4..11
        "505640010Visible" := false;
        "505640011Visible" := false;
        "505640012Visible" := false;
        "50564011Visible" := false;
        "50564012Visible" := false;
        "50564013Visible" := false;
        #18..79
              "505640010Visible" := true;
              "505640011Visible" := true;
              "505640012Visible" := true;
              SetCurrentKey("Code 4");
            end;
          5056401:
            begin
        #87..163
              PageEditable := true;
            end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;

        #1..14
        "505640013Visible" := false;
        "50574001Visible" := false;
        "50574002Visible" := false;
        "50574003Visible" := false;
        "50574004Visible" := false;
        #15..82
              "505640013Visible" := true;
              SetCurrentKey("Code 6","Integer 3","Integer 1");
            end;
          5057400:
            begin
              "50574001Visible" := true;
              "50574002Visible" := true;
              "50574003Visible" := true;
              "50574004Visible" := true;
              SetCurrentKey("Code 5");
        #84..166
        */
        //end;
}

