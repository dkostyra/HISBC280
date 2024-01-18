page 67428 "Purch. Advance Planning Entr."
{
    // --------------------------------------------------------
    // KUMAvision AG: Modul Advance (Anzahlungen)
    // --------------------------------------------------------
    // Nr.   Date       Sign      Description
    // --------------------------------------------------------
    // 00    28.04.03   KVS.mr    Created
    // 01    30.11.10   mr        Selection for RTC
    //                                      new functions
    //                                         DefPurchHeader
    //                                         LookupOKOnPush
    //                                         TransferAdvanceToPurchLine
    // 002   2018-03-26 mz        changed LookupOKOnPush
    //                            delete TransferAdvanceToPurchLine
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-10-06  stw  HOER99-1763  Add Document Capture Informations, Skip Creation on Click
    // 002 2023-10-19  stw  HOER99-1763  Add Description 2
    // 003 2023-10-24  stw  HOER99-1763  Add "Guarantee Statement No. And Status"

    ApplicationArea = All;
    Caption = 'Purchase Advance Planning Entries';
    DataCaptionFields = "Source No.";
    Editable = false;
    PageType = List;
    SourceTable = "Advance Planning Entry";

    layout
    {
        area(content)
        {
            group("Captured Values from Document Capture")
            {
                Caption = 'Captured Values from Document Capture';
                Enabled = EnableDCFields;
                field(DCAmount; DCAmount)
                {
                    Caption = 'Amount';
                }
                field(DCDate; DCDate)
                {
                    Caption = 'Date';
                }
            }
            group(Control50003)
            {
                Enabled = ShowCreateNewAdvPlanEntries;
                ShowCaption = false;
                Visible = ShowCreateNewAdvPlanEntries;
                field(CreateNewEntryLbl; CreateNewEntryLbl)
                {
                    Enabled = EnableDCFields;
                    ShowCaption = false;
                    Visible = EnableDCFields;

                    trigger OnDrillDown()
                    begin
                        // START KVS001.stw
                        DrilldownCreateNewEntry;
                        // STOP KVS001.stw
                    end;
                }
            }
            repeater(Control67421)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Date of Invoice"; "Date of Invoice")
                {
                    ApplicationArea = KVSAZBase;
                    StyleExpr = StyleExprDate;
                }
                field(Description; Description)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Description 2"; "Description 2")
                {
                }
                field("Adv. Amount"; "Adv. Amount")
                {
                    ApplicationArea = KVSAZBase;
                    StyleExpr = StyleExprAmount;
                }
                field("Cumulative Advance"; "Cumulative Advance")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Job No."; "Job No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Refer to Purchase"; "Refer to Purchase")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Advance Invoice No."; "Advance Invoice No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Work Package Code"; "Work Package Code")
                {
                }
                field("Phase Code"; "Phase Code")
                {
                    Visible = false;
                }
                field("Task Code"; "Task Code")
                {
                    Visible = false;
                }
                field("Step Code"; "Step Code")
                {
                    Visible = false;
                }
                field("Source Work Package Code"; "Source Work Package Code")
                {
                }
                field("Source Phase Code"; "Source Phase Code")
                {
                    Visible = false;
                }
                field("Source Task Code"; "Source Task Code")
                {
                    Visible = false;
                }
                field("Source Step Code"; "Source Step Code")
                {
                    Visible = false;
                }
                field("Guarantee Statement No."; "Guarantee Statement No.")
                {
                    Editable = false;
                }
                field("Guarantee Statement Status"; "Guarantee Statement Status")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        // START KVS001.stw
        CalcStyleExpr;
        // STOP KVS001.stw
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        // START KVS001.stw
        // IF CloseAction = ACTION::LookupOK THEN
        if not IgnoreClosingAction and
          (CloseAction = ACTION::LookupOK)
        then
            // STOP KVS001.stw
            LookupOKOnPush;
    end;

    var
        PurchHeader: Record "Purchase Header";
        _KVSV_: Boolean;
        DCDocument: Record "CDC Document";
        EnableDCFields: Boolean;
        ShowCreateNewAdvPlanEntries: Boolean;
        DCAmount: Decimal;
        DCDate: Date;
        DCOrderNo: Code[20];
        DCVEndorNo: Code[20];
        StyleExprDate: Text;
        StyleExprAmount: Text;
        CreateNewEntryLbl: Label 'Select the desired line(s) below - or click here to create a new Advance Planning Entry.';
        IgnoreClosingAction: Boolean;

    [Scope('Internal')]
    procedure DefPurchHeader(PurchHeaderPar: Record "Purchase Header")
    begin
        PurchHeader := PurchHeaderPar;
    end;

    local procedure LookupOKOnPush()
    var
        AdvMgtLoc: Codeunit "Management Advance";
        InvCounterLoc: Integer;
    begin
        // start az002.mz
        CurrPage.SetSelectionFilter(Rec);
        Clear(AdvMgtLoc);

        AdvMgtLoc.CreatePurchInvoicesForAdvPlan(Rec, PurchHeader."No.", InvCounterLoc);
        // stop az002.mz
    end;

    local procedure _KVSF_()
    begin
    end;

    [Scope('Internal')]
    procedure GetSelectedRecords(var SelectedAdvancePlanningEntryVar: Record "Advance Planning Entry")
    begin
        // START KVS001.stw
        CurrPage.SetSelectionFilter(SelectedAdvancePlanningEntryVar);
        // STOP KVS001.stw
    end;

    local procedure CalcStyleExpr()
    begin
        // START KVS001.stw
        if "Adv. Amount" = DCAmount then begin
            StyleExprAmount := 'Favorable';
        end else begin
            StyleExprAmount := 'Attention';
        end;
        if "Date of Invoice" = DCDate then begin
            StyleExprDate := 'Favorable';
        end else begin
            StyleExprDate := 'Attention';
        end;
        // STOP KVS001.stw
    end;

    [Scope('Internal')]
    procedure SetParameter(NewDCDocument: Record "CDC Document"; NewAmount: Decimal; NewDate: Date; NewOrderNo: Code[20]; NewVendorNo: Code[20])
    var
        CDCTemplateLoc: Record "CDC Template";
    begin
        // START KVS001.stw
        DCDocument := NewDCDocument;
        DCAmount := NewAmount;
        DCDate := NewDate;
        DCVEndorNo := NewVendorNo;
        DCOrderNo := NewOrderNo;
        EnableDCFields := true;

        DCDocument.TestField("Template No.");

        CDCTemplateLoc.Get(DCDocument."Template No.");
        ShowCreateNewAdvPlanEntries := CDCTemplateLoc."Allow Create Adv. Entry";

        IgnoreClosingAction := true;
        // STOP KVS001.stw
    end;

    local procedure DrilldownCreateNewEntry()
    var
        AdvancePlanningEntryLoc: Record "Advance Planning Entry";
        AZDCBridgeLib: Codeunit AZDCBridgeLib;
    begin
        // STOP KVS001.stw
        if AZDCBridgeLib.CreateNewAdvancePlanningEntry(DCDocument, DCVEndorNo, DCOrderNo, false, AdvancePlanningEntryLoc) then begin
            Rec := AdvancePlanningEntryLoc;
            CurrPage.Update(false);
        end;
        // STOP KVS001.stw
    end;
}

