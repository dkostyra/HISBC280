table 50107 HISReducedPSPBuffer
{
    Caption = 'Reduced WBS Buffer';
    Description = 'HOER83-101: in-memory values per WBS line for the reduced WBS pages';
    DataClassification = SystemMetadata;
    TableType = Temporary;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(2; "Is Work Package"; Boolean)
        {
            Caption = 'Is Work Package';
        }
        field(3; "Is Sum Line"; Boolean)
        {
            Caption = 'Is Sum Line';
        }
        field(4; Totaling; Text[250])
        {
            Caption = 'Totaling';
        }
        field(5; "Last Modified At"; DateTime)
        {
            Caption = 'Last Modified At';
        }
        field(6; "Activity Key"; Text[100])
        {
            Caption = 'Activity Key';
        }
        // Stored WBS line fields, only needed to build the sums of the sum lines
        field(10; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(11; "Total Cost (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost (LCY)';
        }
        field(12; "Invoicing Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Invoicing Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(13; "Line Discount Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Line Discount Amount (LCY)';
        }
        field(14; "Total Price (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Price (LCY)';
        }
        field(15; "Total Price (ICY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Price (ICY)';
        }
        field(16; "Line Discount Amount (ICY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Line Discount Amount (ICY)';
        }
        field(17; "Total Cost (Act. + Pl.)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost (Act. + Pl.)';
        }
        field(18; "Outstanding Sales Total Price"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Outstanding Sales Total Price';
        }
        // Values of the FlowFields of the WBS line, calculated via queries
        field(20; "Usage Quantity (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Usage Quantity (Base)';
            DecimalPlaces = 0 : 5;
        }
        field(21; "Usage Total Cost (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Usage Total Cost (LCY)';
        }
        field(22; "Usage Total Price (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Usage Total Price (LCY)';
        }
        field(23; "Usage Invoicing Qty."; Decimal)
        {
            BlankZero = true;
            Caption = 'Usage Invoicing Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(24; "Sale Quantity (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sale Quantity (Base)';
            DecimalPlaces = 0 : 5;
        }
        field(25; "Sale - Total Cost (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sale - Total Cost (LCY)';
        }
        field(26; "Sale - Total Price (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sale - Total Price (LCY)';
        }
        field(27; "Sale - Line Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sale - Line Amount (LCY)';
        }
        field(28; "Sale - Discount Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sale - Discount Amount (LCY)';
        }
        field(30; "Sales Quote Amount"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Quote Amount';
        }
        field(31; "Sales Order Amount"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Order Amount';
        }
        field(32; "Sales Order Outstd. Amount"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Order Outstd. Amount';
        }
        field(33; "Sales Invoice Amount"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Invoice Amount';
        }
        field(35; "Total Cost (Budget LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost (Budget LCY)';
        }
        field(36; "Total Price (Budget LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Price (Budget LCY)';
        }
        field(37; "Qty. (Job Budget)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. (Job Budget)';
            DecimalPlaces = 0 : 5;
        }
        field(40; "Commitment (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Purchase Commitment (LCY)';
        }
        field(41; "Stock Liability (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Stock Commitment (LCY)';
        }
        field(42; "Time Commitment"; Decimal)
        {
            BlankZero = true;
            Caption = 'Time Commitment';
            DecimalPlaces = 0 : 5;
        }
        field(43; "Time Cost Commitment (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Time Cost Commitment (LCY)';
        }
        field(44; "Qty. IC Obligo (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. IC Obligo (Base)';
            DecimalPlaces = 0 : 5;
        }
        field(45; "Total Price IC Obligo (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Price IC Obligo (LCY)';
        }
        field(46; "Qty. post. Inv. Ledger"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. post. Inv. Ledger';
            DecimalPlaces = 0 : 5;
        }
        field(47; "Inv. Qty. post. Inv. Ledger"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inv. Qty. post. Inv. Ledger';
            DecimalPlaces = 0 : 5;
        }
        // Values derived from the values above, same formulas as UpdatePSP in KVSPSAGeneral Functions PSA
        field(50; "Variance Qty"; Decimal)
        {
            BlankZero = true;
            Caption = 'Variance Qty';
            DecimalPlaces = 0 : 5;
        }
        field(51; "Variance Total Cost"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Variance Total Cost';
        }
        field(52; "Posting Progress %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Posting Progress %';
            DecimalPlaces = 0 : 2;
        }
        field(53; "Posting Progress incl. Commit."; Decimal)
        {
            BlankZero = true;
            Caption = 'Posting Progress incl. Commit.';
            DecimalPlaces = 0 : 2;
        }
        field(54; "Actual Profit"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Actual Profit';
        }
        field(55; "Actual Profit Percent"; Decimal)
        {
            BlankZero = true;
            Caption = 'Actual Profit Percent';
            DecimalPlaces = 0 : 2;
        }
        field(56; Profit; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Profit';
        }
        field(57; "Profit %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Profit %';
            DecimalPlaces = 0 : 2;
        }
        field(58; "Job Progress %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Job Progress %';
            DecimalPlaces = 0 : 2;
        }
        // HIS fields
        field(60; "Calc. Amount"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Calc. Amount';
        }
        field(61; BudgetOverheadLevel1LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Budget Overhead Level 1 (LCY)';
        }
        field(62; BudgetOverheadLevel2LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Budget Overhead Level 2 (LCY)';
        }
        field(63; BudgetAdministrOhLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Budget Administration Overhead (LCY)';
        }
        field(64; BudgetSalesOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Budget Sales Overhead (LCY)';
        }
        field(65; BudgetRiskOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Budget Risk Overhead (LCY)';
        }
        field(66; BudgetInterestOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Budget Interest Overhead (LCY)';
        }
        field(67; BudgetTotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Budget Total Cost including Overhead Level 1 (LCY)';
        }
        field(68; BudgetTotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Budget Total Cost including Overhead Level 1+2 (LCY)';
        }
        field(71; UsageOverheadLevel1LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Usage Overhead Level 1 (LCY)';
        }
        field(72; UsageOverheadLevel2LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Usage Overhead Level 2 (LCY)';
        }
        field(73; UsageAdministrationOhLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Usage Administration Overhead (LCY)';
        }
        field(74; UsageSalesOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Usage Sales Overhead (LCY)';
        }
        field(75; UsageRiskOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Usage Risk Overhead (LCY)';
        }
        field(76; UsageInterestOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Usage Interest Overhead (LCY)';
        }
        field(77; UsageTotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Usage Total Cost including Overhead Level 1 (LCY)';
        }
        field(78; UsageTotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Usage Total Cost including Overhead Level 1+2 (LCY)';
        }
        field(81; PSPOverheadLevel1LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Overhead Level 1 (LCY)';
        }
        field(82; PSPOverheadLevel2LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Overhead Level 2 (LCY)';
        }
        field(83; PSPAdministrationOhLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Administration Overhead (LCY)';
        }
        field(84; PSPSalesOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Sales Overhead (LCY)';
        }
        field(85; PSPRiskOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Risk Overhead (LCY)';
        }
        field(86; PSPInterestOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Interest Overhead (LCY)';
        }
        field(87; PSPTotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Total Cost including Overhead Level 1 (LCY)';
        }
        field(88; PSPTotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'PSP Total Cost including Overheads Level 1+2 (LCY)';
        }
        field(91; FCOverheadLevel1LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 1 (LCY)';
        }
        field(92; FCOverheadLevel2LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Overhead Level 2 (LCY)';
        }
        field(93; FCAdministrationOhLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Administration Overhead (LCY)';
        }
        field(94; FCSalesOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Sales Overhead (LCY)';
        }
        field(95; FCRiskOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Risk Overhead (LCY)';
        }
        field(96; FCInterestOverheadLCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Interest Overhead (LCY)';
        }
        field(97; FCTotalCostWithOhL1LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost including Overhead Level 1 (LCY)';
        }
        field(98; FCTotalCostWithOhL2LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost including Overhead Level 1+2 (LCY)';
        }
        field(99; QuantityFC; Decimal)
        {
            BlankZero = true;
            Caption = 'Forecast Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(100; TotalCostLCYFC; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Cost (LCY)';
        }
        field(101; TotalPriceLCYFC; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Forecast Total Price (LCY)';
        }
        field(102; CommitmentWithOHLvl1LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Commitment with Overhead Level 1 (LCY)';
        }
        field(103; CommitmentWithOHLvl2LCY; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Commitment with Overhead Level 2 (LCY)';
        }
    }

    keys
    {
        key(PK; "Line No.")
        {
            Clustered = true;
        }
    }
}
