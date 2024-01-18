page 5050367 "HISCRK Rate Stage"
{
    Caption = 'TE-Rate Steps';
    DelayedInsert = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "CRK Rate Stage";
    SourceTableView = SORTING ("TE Voucher Type", "Expenses Group", "TE Country", "Valid From", "Duration (Hours)", Distance, "Voucher Type Driving", "Regular Worktime", "Day Of Journey", "Time of Departure", "Kilometer Private Car Total", "Kilometer Staff Car Total", Step, "Travel Days", Difference, "Maximum Days");

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Step; Step)
                {
                    ApplicationArea = ALL;
                }
                field("Duration (Hours)"; "Duration (Hours)")
                {
                    ApplicationArea = ALL;
                }
                field(Distance; Distance)
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Voucher Type Driving"; "Voucher Type Driving")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Day Of Journey"; "Day Of Journey")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Time of Departure"; "Time of Departure")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Kilometer Private Car Total"; "Kilometer Private Car Total")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Kilometer Staff Car Total"; "Kilometer Staff Car Total")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Travel Days"; "Travel Days")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Maximum Days"; "Maximum Days")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field(Difference; Difference)
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Taxfree Amount"; "Taxfree Amount")
                {
                    ApplicationArea = ALL;
                }
                field(Surcharge; Surcharge)
                {
                    ApplicationArea = ALL;
                }
                field(AdditionalVoucherTypeNotActive; AdditionalVoucherTypeNotActive)
                {
                    ApplicationArea = All;
                    ToolTip = 'Is used in the price calculation to set the tax free amount iin the follow-up voucher type to 0 if the check mark is set.';
                }
                field("Alternate Amount"; "Alternate Amount")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Currency Alternate Amount"; "Currency Alternate Amount")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field(Description; Description)
                {
                    ApplicationArea = ALL;
                }
                field("Job Item"; "Job Item")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Job Item Variant Code"; "Job Item Variant Code")
                {
                    ApplicationArea = ALL;
                    Visible = false;
                }
                field("Check Accomodation"; "Check Accomodation")
                {
                    ApplicationArea = ALL;
                }
                field("Regular Worktime"; "Regular Worktime")
                {
                    ApplicationArea = ALL;
                }
                field(SuppressShow; SuppressShow)
                {
                    ApplicationArea = ALL;
                    ToolTip = 'This field is only transferred to the document line and has no further functionality in the standard. It can be used for filtering in own pages.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }

    [Scope('Internal')]
    procedure FillTable()
    begin
    end;

    [Scope('Internal')]
    procedure Tableupdate()
    begin
    end;
}

