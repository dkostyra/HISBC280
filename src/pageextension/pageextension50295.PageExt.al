pageextension 50295 HISpageextension50295 extends "CRK Posted PartAccounts Subf"
{
    layout
    {
        modify("Voucher No.")
        {
            ToolTip = 'Use this field to enter the Document no. Using the Travel Setup this can be set so that the document no. is increased automatically.', Comment = 'Use this field to enter the Document no. Using the Travel Setup this can be set so that the document no. is increased automatically.';
        }
        modify(Date)
        {
            ToolTip = 'Capture the date on which the costs are incurred here', Comment = 'Capture the date on which the costs are incurred here';
        }
        modify("Voucher Type")
        {
            ToolTip = 'You can select a document type RK-by clicking the Assist button in the field (or press F6) and select one of the displayed RK-document types. You can also enter the appropriate code or keyword', Comment = 'You can select a document type RK-by clicking the Assist button in the field (or press F6) and select one of the displayed RK-document types. You can also enter the appropriate code or keyword';
        }
        modify(Description)
        {
            ToolTip = 'Here is the description of the Reisekostenart is taken over automatically by the system. but you can change accordingly to the individual case this field.', Comment = 'Here is the description of the Reisekostenart is taken over automatically by the system. but you can change accordingly to the individual case this field.';
        }
        modify("Time From")
        {
            ToolTip = 'Enter here had at what time started the journey position. An entry is only required if it is RK-document types whose tariff rates are time-dependent.', Comment = 'Enter here had at what time started the journey position. An entry is only required if it is RK-document types whose tariff rates are time-dependent.';
        }
        modify("Time Until")
        {
            ToolTip = 'You must enter at what time had ended the trip position. An entry is only required if it is RK-document types whose tariff rates are time-dependent.', Comment = 'You must enter at what time had ended the trip position. An entry is only required if it is RK-document types whose tariff rates are time-dependent.';
        }
        modify("Country Code")
        {
            ToolTip = 'You can enter the country code of the travel expenses line. One at the window {\ cf2 country} country code select, click the lookup button next to the field (or press F6).', Comment = 'You can enter the country code of the travel expenses line. One at the window {\ cf2 country} country code select, click the lookup button next to the field (or press F6).';
        }
        modify("Reason Code")
        {
            ToolTip = 'Enter the reason code that will appear in the expense report. For the reason code you can use any characters. With reason codes is stated for any reason an item was created. The reason code is automatically inserted into the booking sheet name which is generated in the booking sheet template. He also appears in the rows that are posted on the booking sheet name', Comment = 'Enter the reason code that will appear in the expense report. For the reason code you can use any characters. With reason codes is stated for any reason an item was created. The reason code is automatically inserted into the booking sheet name which is generated in the booking sheet template. He also appears in the rows that are posted on the booking sheet name';
        }
        modify("Payed By")
        {
            ToolTip = 'Fill this field to enter whether the Travel type will be payed privately or whether the employee will pay. The default may be changed for each travel expense settlement.', Comment = 'Fill this field to enter whether the Travel type will be payed privately or whether the employee will pay. The default may be changed for each travel expense settlement.';
        }
        modify(Quantity)
        {
            ToolTip = 'Here is a default value for the Quantity field within the expense report.', Comment = 'Here is a default value for the Quantity field within the expense report.';
        }
        modify(Amount)
        {
            ToolTip = 'By entering the predetermined document type RK-records are automatically transferred to the RK-line and can if necessary be altered. An inputted amount is due to the currency code converted in amount (MW). All other Amount fields are also converted to the client currency. Amounts are always gross, d. H. enter incl. VAT.', Comment = 'By entering the predetermined document type RK-records are automatically transferred to the RK-line and can if necessary be altered. An inputted amount is due to the currency code converted in amount (MW). All other Amount fields are also converted to the client currency. Amounts are always gross, d. H. enter incl. VAT.';
        }
        modify("VAT %")
        {
            ToolTip = 'This field is not editable. It shows the Taxrate that will be used for posting.', Comment = 'This field is not editable. It shows the Taxrate that will be used for posting.';
        }
        modify("G/L Account")
        {
            ToolTip = 'Here you can specify which Fibukonto a posting of Reisekostenart is assigned.', Comment = 'Here you can specify which Fibukonto a posting of Reisekostenart is assigned.';
        }
        modify("Shortcut Dimension 1 Code")
        {
            ToolTip = 'Here you can link the employees with a cost center code. To select a cost center code that was already set up in the table {\ cf2 cost center}, click the lookup button next to the field (or press F6).', Comment = 'Here you can link the employees with a cost center code. To select a cost center code that was already set up in the table {\ cf2 cost center}, click the lookup button next to the field (or press F6).';
        }
        modify("Shortcut Dimension 2 Code")
        {
            ToolTip = 'Here you can select a cost object code. To select a cost object code {cf2 payers \} was set already in the table, click the lookup button next to the field (or press F6).', Comment = 'Here you can select a cost object code. To select a cost object code {cf2 payers \} was set already in the table, click the lookup button next to the field (or press F6).';
        }
        modify("Business Posting Group")
        {
            ToolTip = 'In this field of business posting group code is displayed, which is used to book the item from the booking sheet line. The code is the insertion of a general ledger account in the field account number. automatically taken from the field business posting group of the ledger card. You can display the available business posting groups by clicking the lookup button next to the field (or press F6). The business group booking code together with the field product posting group for finding the ledger accounts used in the sales, purchases, discount amounts, COGS and inventory adjustments are posted', Comment = 'In this field of business posting group code is displayed, which is used to book the item from the booking sheet line. The code is the insertion of a general ledger account in the field account number. automatically taken from the field business posting group of the ledger card. You can display the available business posting groups by clicking the lookup button next to the field (or press F6). The business group booking code together with the field product posting group for finding the ledger accounts used in the sales, purchases, discount amounts, COGS and inventory adjustments are posted';
        }
        modify("Product Posting Group")
        {
            ToolTip = 'In this field the product posting group code is displayed, which is used to book the item from the booking sheet line. The code is the insertion of a general ledger account in the field account number. automatically taken from the field product posting group of the ledger card. You can display the available product posting group code by clicking the lookup button next to the field (or press F6). The product posting group code is used together with the field business posting group for finding the ledger accounts are posted to the sales, purchases, discount amounts, COGS and inventory adjustments.', Comment = 'In this field the product posting group code is displayed, which is used to book the item from the booking sheet line. The code is the insertion of a general ledger account in the field account number. automatically taken from the field product posting group of the ledger card. You can display the available product posting group code by clicking the lookup button next to the field (or press F6). The product posting group code is used together with the field business posting group for finding the ledger accounts are posted to the sales, purchases, discount amounts, COGS and inventory adjustments.';
        }
        modify("Job No.")
        {
            ToolTip = 'In this field you can assign travel expenses line project. To view the decorated in the table Project Projects, click the lookup button next to the field.', Comment = 'In this field you can assign travel expenses line project. To view the decorated in the table Project Projects, click the lookup button next to the field.';
        }
        modify("Amount (LCY)")
        {
            ToolTip = 'An entered amount is converted into amount (LCY) based on the currency code. All other amount fields are also converted into the client currency. Amounts are always gross, i.e. H. including VAT.', Comment = 'An entered amount is converted into amount (LCY) based on the currency code. All other amount fields are also converted into the client currency. Amounts are always gross, i.e. H. including VAT.';
        }
        modify("Payed Amount (LCY)")
        {
            ToolTip = 'The compensation amount of the travel expense report line is entered here by the system.', Comment = 'The compensation amount of the travel expense report line is entered here by the system.';
        }
        modify("Charged Amount (LCY)")
        {
            ToolTip = 'In this field, the amount of any further amounts billed for the time specified in the Date Filter period is displayed. You can use the field-allocated amounts, so that it is calculated only on the basis of a certain date or certain types of travel costs, cost centers or cost units filter.', Comment = 'In this field, the amount of any further amounts billed for the time specified in the Date Filter period is displayed. You can use the field-allocated amounts, so that it is calculated only on the basis of a certain date or certain types of travel costs, cost centers or cost units filter.';
        }
        modify("Total Amount (LCY)")
        {
            ToolTip = 'This field displays the added line amount (Quanitiy * Amount).', Comment = 'This field displays the added line amount (Quanitiy * Amount).';
        }
        modify("Total Payed Amount (LCY)")
        {
            ToolTip = 'The total amount paid for the line is stored in this field. If the field "paid by" is set to "private", the total amount is entered here. If the "Paid by" field is set to "Employer", the remuneration amount is set to zero here.', Comment = 'The total amount paid for the line is stored in this field. If the field "paid by" is set to "private", the total amount is entered here. If the "Paid by" field is set to "Employer", the remuneration amount is set to zero here.';
        }
        modify("Total Charged Job Amount (LCY)")
        {
            ToolTip = 'In this field, the amount of any further amounts billed for the time specified in the Date Filter period is displayed. You can use the field reallocated amount so that it is calculated only on the basis of a certain date or certain types of travel costs, cost centers or cost units Filter.', Comment = 'In this field, the amount of any further amounts billed for the time specified in the Date Filter period is displayed. You can use the field reallocated amount so that it is calculated only on the basis of a certain date or certain types of travel costs, cost centers or cost units Filter.';
        }
        modify(HasSplitting)
        {
            ToolTip = 'In the table RK-splitting detail lines can be stored both on the partial settlement as well as to the partial settlement lines. These may be, with respect to different countries bereister distinctions then being automatically a calculation of meal packages and hotel accommodations (breakfast withdrawal) occurs. In the second case divisions regarding dimensions or projects can be stored in this table. Here''s the breakdown on trip level a template for the lines that can be revised once more here', Comment = 'In the table RK-splitting detail lines can be stored both on the partial settlement as well as to the partial settlement lines. These may be, with respect to different countries bereister distinctions then being automatically a calculation of meal packages and hotel accommodations (breakfast withdrawal) occurs. In the second case divisions regarding dimensions or projects can be stored in this table. Here''s the breakdown on trip level a template for the lines that can be revised once more here';
        }
    }
}

