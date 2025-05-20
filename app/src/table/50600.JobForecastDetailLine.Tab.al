table 50600 HISJobForecastDetailLine

{
    Caption = 'Job Forecast Detail Line';
    DataClassification = CustomerContent;
    ObsoleteState = Pending;
    ObsoleteReason = 'No more use of job forecast.';

    fields
    {
        field(1; "Job Forecast No."; Code[20])
        {
            Caption = 'Job Forecast No.';
            Editable = false;
        }
        field(2; "Job Forecast Line No."; Integer)
        {
            Caption = 'Job Forecast Line No.';
            Editable = false;
        }
        field(3; "Detail Line No."; Integer)
        {
            Caption = 'Detail Line No.';
            Editable = false;
        }
        field(10; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            Editable = false;
        }
        field(11; "Job Budget Name"; Code[10])
        {
            Caption = 'Job Budget Name';
            Editable = false;
        }
        field(12; "PSP Version No."; Code[20])
        {
            Caption = 'Version No.';
            Editable = false;
        }
        field(13; "PSP Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(14; "Budget Line No."; Integer)
        {
            Caption = 'Budget Line No.';
            Editable = false;
        }
        field(20; "Work Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
            Editable = false;
        }
        field(21; "Phase Code"; Code[20])
        {
            Caption = 'Phase Code';
            Editable = false;
        }
        field(22; "Task Code"; Code[20])
        {
            Caption = 'Task Code';
            Editable = false;
        }
        field(23; "Step Code"; Code[20])
        {
            Caption = 'Step Code';
            Editable = false;
        }
        field(25; Description; Text[100])
        {
            Caption = 'Description';
            Editable = false;
        }
        field(26; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            Editable = false;
        }
        field(27; "Ending date"; Date)
        {
            Caption = 'Ending Date';
            Editable = false;
        }
        field(30; Type; Enum KVSPSAJobBudgetLineType)
        {
            Caption = 'Type';
            Editable = false;
        }
        field(31; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
        }
        field(35; "To-Do No."; Code[20])
        {
            Caption = 'To-Do No.';
            Editable = false;
        }
        field(36; "Effort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            Editable = false;
        }
        field(40; "H Expected"; Decimal)
        {
            Caption = 'H Expected\BAC';
            Editable = false;
        }
        field(41; "H Confirmation"; Decimal)
        {
            Caption = 'H Confirmation\IC';
            Editable = false;
        }
        field(42; "PC Expected"; Decimal)
        {
            Caption = 'PC Expected\BAC';
            Editable = false;
        }
        field(43; "PC Confirmation"; Decimal)
        {
            Caption = 'PC Confirmation\IC';
            Editable = false;
        }
        field(44; "MC Expected"; Decimal)
        {
            Caption = 'MC Expected\BAC';
            Editable = false;
        }
        field(45; "MC Confirmation"; Decimal)
        {
            Caption = 'MC Confirmation\IC';
            Editable = false;
        }
        field(46; "MC Actual"; Decimal)
        {
            Caption = 'MC Actual\AC';
            Editable = false;
        }
        field(47; "PC Actual"; Decimal)
        {
            Caption = 'PC Actual\AC';
            Editable = false;
        }
        field(48; "H Actual"; Decimal)
        {
            Caption = 'H Actual\AC';
            Editable = false;
        }
        field(49; "MC Forecast"; Decimal)
        {
            Caption = 'MC Forecast\ETC';
            Editable = false;
        }
        field(50; "H Forecast"; Decimal)
        {
            Caption = 'H Forecast\ETC';
            Editable = false;

        }
        field(51; "PC Forecast"; Decimal)
        {
            Caption = 'PC Forecast\ETC';
            Editable = false;

        }
        field(56; "Total Cost Expected"; Decimal)
        {
            Caption = 'Total Cost Expected\BAC';
            Editable = false;
        }
        field(57; "Total Cost Actual"; Decimal)
        {
            Caption = 'Total Cost Actual\AC';
            Editable = false;
        }
        field(58; "Total Cost Confirmation"; Decimal)
        {
            Caption = 'Total Cost Confirmation\IC';
            Editable = false;
        }
        field(59; "Total Cost Forecast"; Decimal)
        {
            Caption = 'Total Cost Forecast\ETC';
            Editable = false;
        }
        field(60; "To-Do Progress"; Decimal)
        {
            Caption = 'To-Do Progress';
            Editable = false;
        }
        field(65; "MC Earned Value (data date)"; Decimal)
        {
            Caption = 'MC Earned Value (data date)';
            Editable = false;
        }
        field(66; "PC Earned Value (data date)"; Decimal)
        {
            Caption = 'PC Earned Value (data date)';
            Editable = false;
        }
        field(67; "Total Earned Value (Data date)"; Decimal)
        {
            Caption = 'Total Earned Value (data date)';
            Editable = false;
        }
        field(80; "Sales Profit Expected"; Decimal)
        {
            Caption = 'Sales Profit Expected\BAC';
            Editable = false;
        }
        field(81; "Sales Profit Confirmation"; Decimal)
        {
            Caption = 'Sales Profit Confirmation\IC';
            Editable = false;
        }
        field(82; "Sales Profit Actual"; Decimal)
        {
            Caption = 'Sales Profit Actual\AR';
            Editable = false;
        }
        field(83; "Sales Profit Forecast"; Decimal)
        {
            Caption = 'Sales Profit Forecast\ETC';
            Editable = false;
        }
        field(90; "H Commitment"; Decimal)
        {
            Caption = 'H Commitment';
            Editable = false;
        }
        field(91; "PC Commitment"; Decimal)
        {
            Caption = 'PC Commitment';
            Editable = false;
        }
        field(92; "MC Commitment"; Decimal)
        {
            Caption = 'MC Commitment';
            Editable = false;
        }
        field(93; "PC Purch. Comm."; Decimal)
        {
            Caption = 'PC Purch. Commitment';
            Editable = false;
        }
        field(94; "Total Cost Commitment"; Decimal)
        {
            Caption = 'Total Cost Commitment';
            Editable = false;
        }
        field(95; "H EAC Prev. Version"; Decimal)
        {
            Caption = 'Estimated Total Hours Preversion\H EAC';
            Editable = false;
        }
        field(96; "PC EAC Prev. Version"; Decimal)
        {
            Caption = 'PC Estimated Total Costs Preversion\PC EAC';
            Editable = false;
        }
        field(97; "MC EAC Prev. Version"; Decimal)
        {
            Caption = 'MC Estimated Total Costs Preversion\MC EAC';
            Editable = false;
        }
        field(98; "MC Stock Commitment"; Decimal)
        {
            Caption = 'MC Stock Commitment';
            Editable = false;
        }
        field(99; "Total Cost Prev. Version"; Decimal)
        {
            Caption = 'Estimated Total Costs Preversion\TC EAC';
            Editable = false;
        }
        field(102; "H Forecast %"; Decimal)
        {
            Caption = 'H Forecast %\ETC %';
            Editable = false;
        }
        field(105; "Sales Profit EAC Prev. Version"; Decimal)
        {
            Caption = 'Estimated Sales Profit Preversion\H EAC';
            Editable = false;
        }
        field(110; "H EAC"; Decimal)
        {
            Caption = 'Estimated Total Hours\H EAC';
            Editable = false;
        }
        field(111; "PC EAC"; Decimal)
        {
            Caption = 'PC Estimated Total Costs\PC EAC';
            Editable = false;
        }
        field(112; "MC EAC"; Decimal)
        {
            Caption = 'MC Estimated Total Costs\MC EAC';
            Editable = false;
        }
        field(114; "Total EAC"; Decimal)
        {
            Caption = 'Sum Estimated Total Costs\Sum Total EAC';
            Editable = false;
        }
        field(115; "Sales Profit EAC"; Decimal)
        {
            Caption = 'Estimated Sales Profit\Sales Profit EAC';
            Editable = false;
        }
        field(120; "MC PrePayment"; Decimal)
        {
            Caption = 'MC PrePayment';
            Editable = false;
        }
        field(222; "Difference PC"; Decimal)
        {
            Caption = 'Difference PC';
            Editable = false;
        }
        field(223; "Difference MC"; Decimal)
        {
            Caption = 'Difference MC';
            Editable = false;
        }
        field(225; "Difference Total"; Decimal)
        {
            Caption = 'Difference Total';
            Editable = false;
        }
        field(310; "Orig. Purch Commitments Total"; Decimal)
        {
            Caption = 'Orig. Purch Commitments Total';
            Editable = false;
        }
        field(50001; "Shortcut Dimension 1 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 1 Code';
            Editable = false;
        }
        field(50002; "Shortcut Dimension 2 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code';
            Editable = false;
        }
        field(50003; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
        }
        field(50004; "Gen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            Editable = false;
        }
        field(50005; "Responsibility Center"; Code[20])
        {
            Caption = 'Responsibility Center';
            Editable = false;
        }
        field(50500; FCOverheadLevel1LCY; Decimal)
        {

            Caption = 'Forecast Overhead Level 1 (LCY)';
            Editable = false;
        }
        field(50501; HISFCOverheadLevel2LCY; Decimal)
        {

            Caption = 'Forecast Overhead Level 2 (LCY)';
            Editable = false;
        }
        field(50502; FCAdministrationOhLCY; Decimal)
        {

            Caption = 'Forecast Administration Overhead (LCY)';
            Editable = false;
        }
        field(50503; FCSalesOverheadLCY; Decimal)
        {

            Caption = 'Forecast Sales Overhead (LCY)';
            Editable = false;
        }
        field(50504; FCRiskOverheadLCY; Decimal)
        {

            Caption = 'Forecast Risk Overhead (LCY)';
            Editable = false;
        }
        field(50505; FCInterestOverheadLCY; Decimal)
        {

            Caption = 'Forecast Interest Overhead (LCY)';
            Editable = false;
        }
        field(50509; FCTotalCostWithOhLCY; Decimal)
        {

            Caption = 'Forecast Total Cost including Overhead (LCY)';
            Editable = false;
        }
        field(50601; "Job Account No."; Code[20])
        {
            Caption = 'Job Account No.';
            Editable = false;
        }
        field(50602; "Sales Job Account No."; Code[20])
        {
            Caption = 'Sales Job Account No.';
            Editable = false;
        }

    }

    keys
    {
        key(Key1; "Job Forecast No.", "Job Forecast Line No.", "Detail Line No.")
        {
            Clustered = true;
        }
    }
}