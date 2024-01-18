pageextension 50534 HISpageextension50534 extends "CockpitMessageOutgoingList/TM"
{

    //Unsupported feature: Property Modification (Name) on ""CockpitMessageOutgoingList/TM"(Page 5056763)".

    Caption = 'Tastenbezug Card';

    //Unsupported feature: Property Modification (SourceTable) on ""CockpitMessageOutgoingList/TM"(Page 5056763)".


    //Unsupported feature: Property Modification (PageType) on ""CockpitMessageOutgoingList/TM"(Page 5056763)".

    layout
    {
        modify(Control1)
        {
            Visible = false;
        }
        modify(SenderProcessingType)
        {
            Visible = false;
        }
        modify(RecipientEmployeeNo)
        {
            Visible = false;
        }
        modify(RecipientEmployeeName)
        {
            Visible = false;
        }
        modify(SenderCreatedDate)
        {
            Visible = false;
        }
        modify(SenderCreatedTime)
        {
            Visible = false;
        }
        modify(SenderMessage)
        {
            Visible = false;
        }
        modify(SenderPriority)
        {
            Visible = false;
        }
        modify(SenderToFinishToDate)
        {
            Visible = false;
        }
        modify(SenderToFinishToTime)
        {
            Visible = false;
        }
        modify(RecipientRead)
        {
            Visible = false;
        }
        modify(RecipientInProcessing)
        {
            Visible = false;
        }
        modify(RecipientComment)
        {
            Visible = false;
        }
        modify(RecipientFinished)
        {
            Visible = false;
        }
        modify(RecipientDeleted)
        {
            Visible = false;
        }
        modify(RecipientDeletedShown)
        {
            Visible = false;
        }
        addfirst(Content)
        {
            group(HISGeneral)
            {
                Caption = 'General';
                field("HISNo."; "No.")
                {
                    ApplicationArea = All;
                    Caption = 'No.';
                }
                field(HISDescription; Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';

                    trigger OnValidate()
                    begin
                        if "Description 2" = '' then begin
                            if (StrLen(Description) > 0) and (StrLen(Description) <= 10) then begin
                                "Description 2" := PadStr(Description, StrLen(Description));
                            end else begin
                                "Description 2" := PadStr(Description, 10);
                            end;
                        end;
                    end;
                }
                field("HISDescription 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description 2';
                }
            }
            group("HISTerminal Key")
            {
                Caption = 'Terminal Key';
                field("HISIf Terminal Key 1"; "If Terminal Key 1")
                {
                    ApplicationArea = All;
                    Caption = 'If Terminal Key 1';
                }
                field("HISComp. Operator 1"; "Comp. Operator 1")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Operator 1';
                }
                field("HISComp. Clocking 1"; "Comp. Clocking 1")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Clocking 1';
                }
                field("HISThen Reference 1"; "Then Reference 1")
                {
                    ApplicationArea = All;
                    Caption = 'Then Reference 1';
                }
                field("HISIf Terminal Key 2"; "If Terminal Key 2")
                {
                    ApplicationArea = All;
                    Caption = 'If Terminal Key 2';
                }
                field("HISComp. Operator 2"; "Comp. Operator 2")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Operator 2';
                }
                field("HISComp. Clocking 2"; "Comp. Clocking 2")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Clocking 2';
                }
                field("HISThen Reference 2"; "Then Reference 2")
                {
                    ApplicationArea = All;
                    Caption = 'Then Reference 2';
                }
                field("HISIf Terminal Key 3"; "If Terminal Key 3")
                {
                    ApplicationArea = All;
                    Caption = 'If Terminal Key 3';
                }
                field("HISComp. Operator 3"; "Comp. Operator 3")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Operator 3';
                }
                field("HISComp. Clocking 3"; "Comp. Clocking 3")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Clocking 3';
                }
                field("HISThen Reference 3"; "Then Reference 3")
                {
                    ApplicationArea = All;
                    Caption = 'Then Reference 3';
                }
                field("HISIf Terminal Key 4"; "If Terminal Key 4")
                {
                    ApplicationArea = All;
                    Caption = 'If Terminal Key 4';
                }
                field("HISComp. Operator 4"; "Comp. Operator 4")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Operator 4';
                }
                field("HISComp. Clocking 4"; "Comp. Clocking 4")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Clocking 4';
                }
                field("HISThen Reference 4"; "Then Reference 4")
                {
                    ApplicationArea = All;
                    Caption = 'Then Reference 4';
                }
                field("HISIf Terminal Key 5"; "If Terminal Key 5")
                {
                    ApplicationArea = All;
                    Caption = 'If Terminal Key 5';
                }
                field("HISComp. Operator 5"; "Comp. Operator 5")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Operator 5';
                }
                field("HISComp. Clocking 5"; "Comp. Clocking 5")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Clocking 5';
                }
                field("HISThen Reference 5"; "Then Reference 5")
                {
                    ApplicationArea = All;
                    Caption = 'Then Reference 5';
                }
                field("HISIf Terminal Key 6"; "If Terminal Key 6")
                {
                    ApplicationArea = All;
                    Caption = 'If Terminal Key 5';
                }
                field("HISComp. Operator 6"; "Comp. Operator 6")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Operator 5';
                }
                field("HISComp. Clocking 6"; "Comp. Clocking 6")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Clocking 5';
                }
                field("HISThen Reference 6"; "Then Reference 6")
                {
                    ApplicationArea = All;
                    Caption = 'Then Reference 5';
                }
                field("HISIf Terminal Key 7"; "If Terminal Key 7")
                {
                    ApplicationArea = All;
                    Caption = 'If Terminal Key 5';
                }
                field("HISComp. Operator 7"; "Comp. Operator 7")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Operator 5';
                }
                field("HISComp. Clocking 7"; "Comp. Clocking 7")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Clocking 5';
                }
                field("HISThen Reference 7"; "Then Reference 7")
                {
                    ApplicationArea = All;
                    Caption = 'Then Reference 5';
                }
                field("HISIf Terminal Key 8"; "If Terminal Key 8")
                {
                    ApplicationArea = All;
                    Caption = 'If Terminal Key 5';
                }
                field("HISComp. Operator 8"; "Comp. Operator 8")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Operator 5';
                }
                field("HISComp. Clocking 8"; "Comp. Clocking 8")
                {
                    ApplicationArea = All;
                    Caption = 'Comp. Clocking 5';
                }
                field("HISThen Reference 8"; "Then Reference 8")
                {
                    ApplicationArea = All;
                    Caption = 'Then Reference 5';
                }
            }
            group(HISDiverse)
            {
                Caption = 'Diverse';
                field("HISCom/L.auto.if Com/prev.greater"; "Com/L.auto.if Com/prev.greater")
                {
                    ApplicationArea = All;
                    Caption = 'Com/L.auto.if Com/prev.greater';
                }
                field("HISCom/Leave auto.Break Distance"; "Com/Leave auto.Break Distance")
                {
                    ApplicationArea = All;
                    Caption = 'Com/Leave auto.Break Distance';
                }
                field("HISLe.to Prev.if Com/prev.greater"; "Le.to Prev.if Com/prev.greater")
                {
                    ApplicationArea = All;
                    Caption = 'Le.to Prev.if Com/prev.greater';
                }
                field("HISRef. auto. by Day Object"; "Ref. auto. by Day Object")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. auto. by Day Object';
                }
                field("HISRef. auto.Com/L.prev./follow."; "Ref. auto.Com/L.prev./follow.")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. auto.Com/L.prev./follow.';
                }
                field("HISRef. auto. Break Bef./Follow."; "Ref. auto. Break Bef./Follow.")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. auto. Break Bef./Follow.';
                }
                field("HISRef. Com/Leav.Prev.Day Limit"; "Ref. Com/Leav.Prev.Day Limit")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. Com/Leav.Prev.Day Limit';
                }
                field("HISRef. Com/Leav.Follow.Day Limit"; "Ref. Com/Leav.Follow.Day Limit")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. Com/Leav.Follow.Day Limit';
                }
                field("HISRef. Break Prev. Day Limit"; "Ref. Break Prev. Day Limit")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. Break Prev. Day Limit';
                }
                field("HISRef. Break Follow. Day Limit"; "Ref. Break Follow. Day Limit")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. Break Follow. Day Limit';
                }
                field("HISDObj. Com/Day bef.Tolerance"; "DObj. Com/Day bef.Tolerance")
                {
                    ApplicationArea = All;
                    Caption = 'DObj. Com/Day bef.Tolerance';
                }
                field("HISDObj. Com/Day foll.Tolerance"; "DObj. Com/Day foll.Tolerance")
                {
                    ApplicationArea = All;
                    Caption = 'DObj. Com/Day foll.Tolerance';
                }
                field("HISDObj. Leave/Day bef.Tolerance"; "DObj. Leave/Day bef.Tolerance")
                {
                    ApplicationArea = All;
                    Caption = 'DObj. Leave/Day bef.Tolerance';
                }
                field("HISDObj. Leave/Day foll.Tolerance"; "DObj. Leave/Day foll.Tolerance")
                {
                    ApplicationArea = All;
                    Caption = 'DObj. Leave/Day foll.Tolerance';
                }
                field("HISRef. auto.Dept/L.prev./follow."; "Ref. auto.Dept/L.prev./follow.")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. auto.Dept/L.prev./follow.';
                }
                field("HISRef. Dept.Prev.Day Limit"; "Ref. Dept.Prev.Day Limit")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. Dept.Prev.Day Limit';
                }
                field("HISRef. Dept.Follow.Day Limit"; "Ref. Dept.Follow.Day Limit")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. Dept.Follow.Day Limit';
                }
                field("HISRef. Break Follow. Round/Min"; "Ref. Break Follow. Round/Min")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. Break Follow. Round/Min';
                }
                field("HISAnd dist. last Leav. smaller"; "And dist. last Leav. smaller")
                {
                    ApplicationArea = All;
                    Caption = 'And distance last Leaving smaller';
                }
                field("HISRef. Coming Day following"; "Ref. Coming Day following")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. Coming Day following';
                }
                field("HISComing-Limit for Nightshift"; "Coming-Limit for Nightshift")
                {
                    ApplicationArea = All;
                    Caption = 'Coming-Limit for Nightshift';
                }
                field("HISRef. auto. Access Bef./Follow."; "Ref. auto. Access Bef./Follow.")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. auto. Access Bef./Follow.';
                }
                field("HISComing Day before w/o equal"; "Coming Day before w/o equal")
                {
                    ApplicationArea = All;
                    Caption = 'Coming Day before w/o equal';
                }
                field("HISErrand Day before w/o equal"; "Errand Day before w/o equal")
                {
                    ApplicationArea = All;
                    Caption = 'Errand Day before w/o equal';
                }
                field("HISDept. Day before w/o equal"; "Dept. Day before w/o equal")
                {
                    ApplicationArea = All;
                    Caption = 'Dept. Day before w/o equal';
                }
                field("HISBreak Day before w/o equal"; "Break Day before w/o equal")
                {
                    ApplicationArea = All;
                    Caption = 'Break Day before w/o equal';
                }
                field("HISAccess Day before w/o equal"; "Access Day before w/o equal")
                {
                    ApplicationArea = All;
                    Caption = 'Access Day before w/o equal';
                }
                field("HISInfo Day before w/o equal"; "Info Day before w/o equal")
                {
                    ApplicationArea = All;
                    Caption = 'Info Day before w/o equal';
                }
                field("HISOrder Day before w/o equal"; "Order Day before w/o equal")
                {
                    ApplicationArea = All;
                    Caption = 'Order Day before w/o equal';
                }
                field("HISO-PAR Beg.Day before w/o equal"; "O-PAR Beg.Day before w/o equal")
                {
                    ApplicationArea = All;
                    Caption = 'O-PAR Beg.Day before w/o equal';
                }
                field("HISO-PAR End.Day before w/o equal"; "O-PAR End.Day before w/o equal")
                {
                    ApplicationArea = All;
                    Caption = 'O-PAR End.Day before w/o equal';
                }
            }
            group(HISParameter)
            {
                Caption = 'Parameter';
                field(HISRecordDateModify; RecordDateModify)
                {
                    ApplicationArea = All;
                    Caption = 'Record Date Modify';
                }
                field(HISRecordTimeModify; RecordTimeModify)
                {
                    ApplicationArea = All;
                    Caption = 'Record Time Modify';
                }
                field(HISRecordUserNoModify; RecordUserNoModify)
                {
                    ApplicationArea = All;
                    Caption = 'Record UserNo Modify';
                }
            }
        }
    }
    actions
    {

        addfirst(processing)
        {
            group("<Action1113500001>")
            {
                Caption = 'F&unctions';
                action("<Action21>")
                {
                    ApplicationArea = All;
                    Caption = '&Copy to';
                    Enabled = GbPermissionEnabled;
                    Image = CreateInteraction;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+K';
                }
            }
        }
    }

    var
        GfCopyTo: Page "Copy to/T";
        GuStdServices: Codeunit "StandardServices/T";
        GrKeyRef1: Record "Key Reference/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgText001: Label 'Copying not successful - number already exists.';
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
        GuApplServices.TMUserAccessCheck('P5056763');

        GrSetupTM.Get('1');

        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
          GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
          if not GrUserLineTM.Find('-') then begin
            Error(TgError997);
          end;
        end else begin
          Error(TgError997);
        end;

        GrEmployee.Reset;
        GrEmployee.SetRange(GrEmployee."Employee User ID",GrUserLineTM."User No.");
        if not GrEmployee.Find('-') then begin
          Error(TgError998);
        end;

        Rec.FilterGroup(4);
        Rec.SetRange(Rec.SenderEmployeeNo,GrEmployee."No.");
        Rec.FilterGroup(0);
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
        */
        //end;

        //Unsupported feature: Property Deletion (InsertAllowed).


        //Unsupported feature: Property Deletion (DeleteAllowed).


        //Unsupported feature: Property Deletion (ModifyAllowed).

}

