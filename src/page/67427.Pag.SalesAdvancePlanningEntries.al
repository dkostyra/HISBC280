page 67427 "Sales Advance Planning Entries"
{
    // --------------------------------------------------------
    // KUMAvision AG: Modul PrePayment (Anzahlungen)
    // --------------------------------------------------------
    // Nr.   Date       Sign      Description
    // --------------------------------------------------------
    // 00    10.04.03   KVS.TR    Created
    // 01    28.04.03   kvs.mr    Field "Job No." + DataCaptionField inserted
    // 02    30.11.10   mr        Selection for RTC
    //                                      new functions
    //                                         DefSalesHeader
    //                                         LookupOKOnPush
    //                                         TransferAdvanceToSalesLine
    // 003   2018-03-26 mz        changed OnLookupAction
    //                            delete TransferAdvanceToSalesLine
    // 
    // ----------------------------------------------
    // Kumavision AG : project (PSA)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 01  15.07.05 mr     New Fields
    //                       5025880 Work Paket Code
    //                       5025881 Phase Code
    //                       5025882 Task Code
    //                       5025883 Step Code
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS025  2019-11-22  DAKO    945          Execute Function LookupOKOnPush only when not to ignore

    Caption = 'Sales Advance Planning Entries';
    DataCaptionFields = "Source No.";
    Editable = false;
    PageType = List;
    SourceTable = "Advance Planning Entry";

    layout
    {
        area(content)
        {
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
                }
                field(Description; Description)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv. Amount"; "Adv. Amount")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Cumulative Advance"; "Cumulative Advance")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Job No."; "Job No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Work Package Code"; "Work Package Code")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Phase Code"; "Phase Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Task Code"; "Task Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Step Code"; "Step Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Refer to Sales"; "Refer to Sales")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Advance Invoice No."; "Advance Invoice No.")
                {
                    ApplicationArea = KVSAZBase;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = ACTION::LookupOK then
            //HIS025.dako++
            if not bIgnoreLookUpOK then
                //HIS025.dako--
                LookupOKOnPush;
    end;

    var
        AdvPlanEntry: Record "Advance Planning Entry";
        SalesHeader: Record "Sales Header";
        SalesInvHeader: Record "Sales Invoice Header";
        TotalUnitPrice: Decimal;
        _HISV_: Boolean;
        bIgnoreLookUpOK: Boolean;

    [Scope('Internal')]
    procedure DefSalesHeader(SalesHeaderPar: Record "Sales Header")
    begin
        SalesHeader := SalesHeaderPar;
    end;

    local procedure LookupOKOnPush()
    var
        AdvMgtLoc: Codeunit "Management Advance";
        InvCounterLoc: Integer;
    begin
        // start az003.mz
        CurrPage.SetSelectionFilter(Rec);
        Clear(AdvMgtLoc);

        AdvMgtLoc.CreateSalesInvoicesForAdvPlan(Rec, SalesHeader."No.", InvCounterLoc);
        // stop az003.mz
    end;

    local procedure _HISF_()
    begin
    end;

    [Scope('Internal')]
    procedure IgnoreLookUpOK()
    begin
        //HIS025.dako++
        bIgnoreLookUpOK := true;
        //HIS025.dako..
    end;
}

