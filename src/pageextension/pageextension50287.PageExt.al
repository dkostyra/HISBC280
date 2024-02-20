#pragma implicitwith disable
pageextension 50287 HISpageextension50287 extends "CRK Setup"
{
    // #1..15
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     0217         New Fields:
    //                                       - "Daily Total"
    //                                       - "Voucher Type Lodging fix rate"
    //                                       - "Voucher Type Lodging taxable"
    //                                       - "Voucher Type Lodging taxed"
    //                                       - "Travel-Type Freileitung"
    // 002 2022-11-07  stw                  Downgrade CRK Hotfix
    // 003 2023-04-17  YZH     HOER46-21    New Fields: 50005 - 50008
    //                                      add new groups GrpArrivalDepartureDays and GrpDuringTheTravel
    layout
    {
        // modify(Period)
        // {
        //     ToolTip = 'Date formula for calculating the start date of the accounting period. The calculation is based on the set up working date.';
        //     CaptionClass = PeriodStartCaption;
        // }
        // modify("Condensation Wage Posting")
        // {
        //     ToolTip = 'This field currently has no function. If compression is required, you can enter your own wage data export in the setup under "Reports/Pages" in the "Object-ID Export TE-Wages" field.';
        //     Enabled = false;
        // }
        // modify("Email To Grant")
        // {
        //     ToolTip = 'If this check mark is not set, no e-mails will be sent for offical travel requests or for the factual examination.';
        // }
        // modify("Authorization Manual")
        // {
        //     ToolTip = 'If this field is set, the "Official Journey Request" field is set to "No" when a travel is created.';
        //     Importance = Additional;
        // }
        // modify("Email with PDF")
        // {
        //     ToolTip = 'Emails with attachments can only be sent if this field is set.';
        // }
        // modify("PDF File")
        // {
        //     ToolTip = 'This field can only be used in connection with MAPI, it has no function with SMTP. If a path is entered here, the e-mail attachments are saved in this path.';
        // }
        // modify("Mail Genehmiger Dienstreise")
        // {
        //     //Unsupported feature: Property Modification (Name) on ""Mail Genehmiger Dienstreise"(Control 1113400007)".

        //     //Unsupported feature: Property Modification (SourceExpr) on ""Mail Genehmiger Dienstreise"(Control 1113400007)".

        //     //Unsupported feature: Property Modification (ImplicitType) on ""Mail Genehmiger Dienstreise"(Control 1113400007)".

        //     ToolTip = 'Additional recipients can be entered here who should receive an e-mail in addition to the applicant when a business trip is approved.';
        // }
        // modify("Mail Genehmiger Prüfung")
        // {
        //     //Unsupported feature: Property Modification (Name) on ""Mail Genehmiger Prüfung"(Control 1113400010)".

        //     //Unsupported feature: Property Modification (SourceExpr) on ""Mail Genehmiger Prüfung"(Control 1113400010)".

        //     //Unsupported feature: Property Modification (ImplicitType) on ""Mail Genehmiger Prüfung"(Control 1113400010)".

        //     ToolTip = 'If an e-mail address is set up, in case of travel-request with payment in advance an e-mail will be send to this address.';
        // }
        // modify("Mail Reisender Dienstreise")
        // {
        //     ToolTip = 'This setting determines whether and what type of email the travel request applicant, i.e. the traveler, should receive. An e-mail address must be entered in the traveler''s setup and the "Approval by e-mail" checkbox must be ticked.';
        // }
        // modify("Mail Reisender Prüfung")
        // {
        //     ToolTip = 'Here you specify whether the employee in the account should receive an e-mail if the factual examination was "approved".';
        // }
        // modify("Mail General Ledger")
        // {
        //Unsupported feature: Property Modification (Name) on ""Mail General Ledger"(Control 1113400049)".

        //ToolTip = 'This setting determines whether and what type of e-mail the examiner should receive for the factual examination.';

        //Unsupported feature: Property Modification (SourceExpr) on ""Mail General Ledger"(Control 1113400049)".

        //Unsupported feature: Property Modification (ImplicitType) on ""Mail General Ledger"(Control 1113400049)".

        // }
        // modify("Starting Day")
        // {
        //     Visible = false;
        // }

        //Unsupported feature: Code Insertion on "Period(Control 47)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        EnableFields();
        */
        //end;
        modify("E-Mail Authorization")
        {
            Visible = false;
        }
        addafter(Period)
        {
            field(HISPeriodendFormula; Rec.PeriodendFormula)
            {
                ApplicationArea = All;
                CaptionClass = PeriodEndCaption;
                Importance = Promoted;
                ToolTip = 'Date formula for calculating the end of the period from the start of the period.';

                trigger OnValidate()
                begin
                    EnableFields();
                end;
            }
        }
        addafter("VAT Bus. Posting Group Abroad")
        {
            field("HISE-Mail Authorization"; Rec."E-Mail Authorization")
            {
                ApplicationArea = All;
                Importance = Promoted;
                ToolTip = 'Default value for field "Permission by E-Mail" for new employees.';
            }
            field("HISTravel-Type Freileitung"; Rec."HISTravel-Type Freileitung")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            group(HISGrpArrivalDepartureDays)
            {
                Caption = 'Arrival / departure days';
                field("HISDaily Total"; Rec."HISDaily Total")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISVoucher Type Lodging fix rate"; Rec."HISVoucherTypeLodging fix rate")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISVoucher Type Lodging taxable"; Rec."HISVoucherType Lodging taxable")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISVoucher Type Lodging taxed"; Rec."HISVoucher Type Lodging taxed")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
            }
            group(HISGrpDuringTheTravel)
            {
                Caption = 'During the travel';
                field("HISDaily Total 2"; Rec."HISDaily Total 2")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISVouch. Type Lodging fix rate 2"; Rec."HISVouchTypeLodging fix rate 2")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISVoucher Type Lodging taxable 2"; Rec."HISVoucherTypeLodgingtaxable 2")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISVoucher Type Lodging taxed 2"; Rec."HISVoucherType Lodging taxed 2")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
            }
        }
        addafter("Gen. Reg. Journal Batch Payr.")
        {
            field(HISDateForPayrollTransfer; Rec.DateForPayrollTransfer)
            {
                ApplicationArea = All;
                ToolTip = 'Which date should be used for payroll transfer?';
            }
        }
        addafter("Authorization Manual")
        {
            field(HISReasonMandRejectTravelRequest; Rec.ReasonMandRejectTravelRequest)
            {
                ApplicationArea = All;
                ToolTip = 'If a travel request is rejected, a reason must be given. Otherwise the process will be aborted. This reason is entered as text in the email to the applicant.';
            }
        }
        addfirst(FactualExamination)
        {
            field(HISReasonMandRejectFactExam; Rec.ReasonMandRejectFactExam)
            {
                ApplicationArea = All;
                ToolTip = 'If a factual examination is rejected, a reason must be given. Otherwise the process will be aborted. This reason is entered as text in the email to the traveller.';
            }
        }
        addafter("Time To Request")
        {
            field("HISMail Genehmiger Dienstreise"; Rec."Mail Genehmiger Dienstreise")
            {
                ApplicationArea = All;
                ToolTip = 'This setting determines whether and what type of email the travel request approver should receive.';
            }
        }
        addafter("Scan Document Unvisible")
        {
            field(HISReCalcMealDeductionUnvisible; Rec.ReCalcMealDeductionUnvisible)
            {
                ApplicationArea = All;
                ToolTip = 'The function behind this action recalculates the meal deductions. This function is only necessary if several travels are recorded for one day.';
            }
        }
        // moveafter("Pay Type Tax Regular Reverse"; "Gen. Journal Template Payroll")
        // moveafter("PDF File"; "Mails in English")
        // moveafter("Time To Request"; "Mail Reisender Dienstreise")
        // moveafter("Mail General Ledger"; "Mail General Ledger")
    }
    actions
    {
        //Unsupported feature: Code Insertion (VariableCollection) on ""Transfer to Employee"(Action 1113400052).OnAction".

        //trigger (Variable: lCopyVoucherTypes)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;

        //Unsupported feature: Code Modification on ""Transfer to Employee"(Action 1113400052).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetupMgt.CopySetupDataToEmployee(false,true,true);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if not SetupMgt.GetCopySetupDataToEmployeeParameters(lCopyVoucherTypes,lCopyPeriod,lCopyDurationCalculation) then begin
          Message(CopyCancelledMsg);
          exit;
        end;
        SetupMgt.CopySetupDataToEmployee(false,lCopyVoucherTypes,lCopyPeriod,lCopyDurationCalculation);
        */
        //end;
    }

    var
        PeriodEndCaption: Text;
        PeriodStartCaption: Text;

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CheckRates;
    SMTPMailCopyEditable := "Mail Client" = "Mail Client"::SMTP;
    UserIsTEAdmin := CommonHooks.ActiveUserIsTEAdmin();
    TransferEnabled := UserIsTEAdmin;
    ApprovalByJobManagerEnabled := "Job Integration" <> "Job Integration"::Customer;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    CheckRates();
    EnableFields();
    */
    //end;

    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if not Get then
      Insert;
    SetupMgt.RunInternalUpdateIfRequired();
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    // START KVS002.stw
    Rec.Get;
    // STOP KVS002.stw
    */
    //end;

    local procedure EnableFields()
    begin
        // ToDo : Enable Fields CRK Setup
        // SMTPMailCopyEditable := Rec."Mail Client" = Rec."Mail Client"::SMTP;
        // UserIsTEAdmin := CommonHooks.ActiveUserIsTEAdmin();
        // TransferEnabled := UserIsTEAdmin;
        // ApprovalByJobManagerEnabled := Rec."Job Integration" <> Rec."Job Integration"::Customer;

        PeriodStartCaption := Rec.GetPeriodStartCaption();
        PeriodEndCaption := Rec.GetPeriodEndCaption();
    end;
}

#pragma implicitwith restore
