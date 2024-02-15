pageextension 50241 HISpageextension50241 extends "KVSPSAZDE Time Recording"
{
    // #1..27
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     79           New Report-Printing Action
    //                         234          Action added: KVS_CopyFromLastZDE
    //                         KT1508       Check "Cost Center Filter ZDE"
    // 
    // HIS.DAKO  Caption for "Zeilen" ZDE Lines and Posted ZDE Lines changed.
    // layout
    // {
    //     modify(ZDELines)
    //     {
    //         Caption = 'ZDE Lines';
    //     }
    //     modify(PostZDELines)
    //     {
    //         Caption = 'Posted ZDE Lines';
    //     }
    // }
    actions
    {
        modify("Absence Registration")
        {
            Enabled = true;
            Description = 'KVS Show Always - Enabled True';
        }
        addafter(BatchPosting)
        {
            // group("Hörmann")
            // {
            //     Caption = 'Hörmann';
            //     Description = 'KVS New';
            //     action(HISKVS_CopyFromLastZDE)
            //     {
            //         Caption = 'Initialize from last ZDE-Card';
            //         Description = 'KVS New';
            //         Enabled = IsOpenZDE;
            //         Image = CopyWorksheet;
            //         Promoted = true;

            //         trigger OnAction()
            //         var
            //             TimeCheckMgtLoc: Codeunit "Time Check Mgt.";
            //         begin
            //             TimeCheckMgtLoc.CopyLastZDEtoZDE(ResNo, "Period Start");
            //             CurrPage.Update(false);
            //         end;
            //     }
            // }
            // area(reporting)
            // {
            //     Description = 'KVS New';
            // }
            action("HISTime Card")
            {
                Caption = 'Time Card';
                Description = 'KVS New';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    // START KVS001.stw
                    PrintTVCard;
                    // STOP KVS001.stw
                end;
            }
            action("HISJob Ledger Entries")
            {
                Caption = 'Job Ledger Entries';
                Description = 'KVS New';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    // START KVS001.stw
                    PrintJobEntryPerEmployee;
                    // STOP KVS001.stw
                end;
            }
            action("HISJob Time Entries")
            {
                Caption = 'Job Time Entries';
                Description = 'KVS New';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    // START KVS001.stw
                    PrintJobTimeEntryPerEmployee;
                    // STOP KVS001.stw
                end;
            }
        }
    }


    //Unsupported feature: Code Modification on "SetResNo(PROCEDURE 5025854)".

    //procedure SetResNo();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if ResNo = '' then begin
      exit;
    end;
    ResLoc.Get(ResNo);
    if ResLoc.Type = ResLoc.Type::Machine then begin
      ResLoc.FieldError(Type);
    end;
    CurrPage.OpenHeader.PAGE.SetResNo(ResNo);
    CurrPage.PostedHeader.PAGE.SetResNo(ResNo);
    CurrPage.DateChoicePrvMonth.PAGE.SetResNo(ResNo);
    #11..20
    // START PSA009.stw
    SetFilterOnLinePages;
    // STOP PSA009.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..7
    // START KVS001.stw
    CheckGlobalDimFilter;
    // STOP KVS001.stw
    #8..23
    */
    //end;

    local procedure _KVSF_()
    begin
    end;

    local procedure CheckGlobalDimFilter()
    begin
        // START KVS001.stw
        // ToDo : ZDE Time Recording
        //PSATimeManagement.ValidateResNoWithResAdministration(ResNo);
        // STOP KVS001.stw
    end;

    local procedure PrintTVCard()
    var
        EmployeeTLoc: Record "EmployeeTVX";
        ResourceLoc: Record Resource;
    //TimeCardTLoc: Report "Time Card/T";
    begin
        // ToDo : ZDE Time Recording
        // START KVS001.stw
        // if ResNo = '' then begin
        //   Error(C_PSA_EnterResFirstMsg);
        // end;
        // TestField("Period Start");

        // EmployeeTLoc.SetRange("Employee No. - Resource",ResNo);
        // EmployeeTLoc.FindFirst;

        // TimeCardTLoc.SetEmployeeNo(EmployeeTLoc."No.");
        // TimeCardTLoc.SetDate("Period Start");
        // TimeCardTLoc.SetTableView(EmployeeTLoc);
        // TimeCardTLoc.RunModal;
        // STOP KVS001.stw
    end;

    local procedure PrintJobTimeEntryPerEmployee()
    // ToDo : ZDE Time Recording
    // var
    //     JobTimeLedgerEntryLoc: Record "Job-Time Ledger Entry";
    begin
        // // START KVS001.stw
        // if ResNo = '' then begin
        //   Error(C_PSA_EnterResFirstMsg);
        // end;
        // TestField("Period Start");
        // JobTimeLedgerEntryLoc.Reset;
        // JobTimeLedgerEntryLoc.SetRange("Resource No.",ResNo);
        // JobTimeLedgerEntryLoc.SetRange("Posting Date",CalcDate('<-CM>',"Period Start"),CalcDate('<+CM>',"Period Start"));
        // REPORT.Run(REPORT::"Job-Time Entr. per Employee/J.",true,true,JobTimeLedgerEntryLoc);
    end;

    local procedure PrintJobEntryPerEmployee()
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        // ToDo : ZDE Time Recording
        // // START KVS001.stw
        // if ResNo = '' then begin
        //   Error(C_PSA_EnterResFirstMsg);
        // end;
        // TestField("Period Start");
        // JobLedgerEntryLoc.Reset;
        // JobLedgerEntryLoc.SetRange(Type,JobLedgerEntryLoc.Type::Resource);
        // JobLedgerEntryLoc.SetRange("No.",ResNo);
        // JobLedgerEntryLoc.SetRange("Posting Date",CalcDate('<-CM>',"Period Start"),CalcDate('<+CM>',"Period Start"));
        // JobLedgerEntryLoc.SetRange("Entry Type",JobLedgerEntryLoc."Entry Type"::Usage);
        // REPORT.Run(REPORT::"Job-Entries per Employee/J.",true,true,JobLedgerEntryLoc);
        // STOP KVS001.stw
    end;
}

