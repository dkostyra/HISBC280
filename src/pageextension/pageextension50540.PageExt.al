pageextension 50540 HISpageextension50540 extends "EmployeeGroupApplLineList/TM"
{
    Editable = true;

    //Unsupported feature: Property Modification (ModifyAllowed) on ""EmployeeGroupApplLineList/TM"(Page 5056769)".

    layout
    {
        modify(EmployeeNo)
        {
            ApplicationArea = All;
        }
        modify(EmployeeName)
        {
            ApplicationArea = All;
        }
        addafter(EmployeeName)
        {
            field(HISSelected; Selected)
            {
                ApplicationArea = All;
                Caption = 'Selected';
            }
        }
    }
    actions
    {

        addfirst(processing)
        {
            action("<Action1000000008>")
            {
                ApplicationArea = All;
                Caption = 'Select all';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
            }
            action("<Action1000000006>")
            {
                ApplicationArea = All;
                Caption = 'Cancel selection';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
            }
        }
    }

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError002: Label 'Too many employees were selected. The filter cannot be larger than 250 characters.';
        TgError999: Label 'Modifying not allowed for this user';
        GtRecipientEmplFilter: Text[250];
        GcEmplGroupNo: Code[20];
        GcEmplNo: Code[20];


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
        GuApplServices.TMUserAccessCheck('P5056794');

        GrSetupTM.Get('1');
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

        GrSetupTM.Get('1');

        if (GtRecipientEmplFilter <> '') or (GcEmplNo <> '') then begin
          if (GtRecipientEmplFilter <> '') and (GcEmplNo = '') then begin
            Rec.Reset;
            Rec.SetFilter(Rec.EmployeeNo,GtRecipientEmplFilter);
            if Rec.Find('-') then begin
              repeat
                Rec.Selected := true;
                Rec.Modify;
              until Rec.Next = 0;
            end;
            Rec.Reset;
            Rec.SetRange(EmployeeGroupNo,GcEmplGroupNo);
            if Rec.Find('-') then;
          end;

          if (GtRecipientEmplFilter = '') and (GcEmplNo <> '') then begin
            Rec.Reset;
            Rec.SetRange(Rec.EmployeeNo,GcEmplNo);
            if Rec.Find('-') then begin
              Rec.Selected := true;
              Rec.Modify;
            end;
            Rec.Reset;
            Rec.SetRange(EmployeeGroupNo,GcEmplGroupNo);
            if Rec.Find('-') then;
          end;
        end else begin
          Selection(true);
        end;
        */
        //end;

    procedure Selection(PbFlag: Boolean)
    begin
        if Rec.Find('-') then begin
            repeat
                Rec.Selected := PbFlag;
                Rec.Modify;
            until Rec.Next = 0;
        end;
        if Rec.Find('-') then;
    end;

    procedure SelectionBack(var PtFilter: Text[250]; var PiCount: Integer)
    var
        LtEmplFilter: Text[1024];
    begin
        PtFilter := '';
        PiCount := 0;

        if Rec.Find('-') then begin
            repeat
                if Rec.Selected then begin
                    if StrLen(PtFilter) > 0 then begin
                        PtFilter := PtFilter + '|';
                    end;

                    if StrLen(PtFilter + EmployeeNo) > 250 then begin
                        Message(TgError002);
                        exit;
                    end;

                    PiCount := PiCount + 1;
                    PtFilter := PtFilter + EmployeeNo;
                end;
            until Rec.Next = 0;
        end;
    end;

    procedure Def(PtRecipientEmplFilter: Text[250]; PcEmplGroupNo: Code[20]; PcEmplNo: Code[20])
    begin
        GtRecipientEmplFilter := PtRecipientEmplFilter;
        GcEmplGroupNo := PcEmplGroupNo;
        GcEmplNo := PcEmplNo;
    end;
}

