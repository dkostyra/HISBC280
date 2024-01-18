pageextension 50308 HISpageextension50308 extends "CRK Entry Part Account Card"
{
    layout
    {
        modify("Travel No.")
        {
            ToolTip = 'Please enter an individual travel number.', Comment = 'Please enter an individual travel number.';
        }
        modify("Departure-Place")
        {
            ToolTip = 'Please enter an additional text for your travel purpose', Comment = 'Please enter an additional text for your travel purpose';
        }
        modify(Destination)
        {
            ToolTip = 'Please enter the destination', Comment = 'Please enter the destination';
        }
        modify("Travel-Purpose")
        {
            ToolTip = 'Use this field to enter the purpose of travel', Comment = 'Use this field to enter the purpose of travel';
        }
        modify(Routing)
        {
            ToolTip = 'Please enter the travel route', Comment = 'Please enter the travel route';
        }
        modify("Journey Authorized By")
        {
            ToolTip = 'The name should be entered of the person who authorized the trip. This field is taken into account when printing the document.', Comment = 'The name should be entered of the person who authorized the trip. This field is taken into account when printing the document.';
        }
        modify("Journey Authorized Date")
        {
            ToolTip = 'The date when the travel authorization is entered automatically. If the field "approved by" is filled, this field is filled with the current date automatically.', Comment = 'The date when the travel authorization is entered automatically. If the field "approved by" is filled, this field is filled with the current date automatically.';
        }
        modify("Travel-Type")
        {
            ToolTip = 'Here you can enter a trip type are stored in the conditions and rules of the trip. Travel modes can be defined by means travel species', Comment = 'Here you can enter a trip type are stored in the conditions and rules of the trip. Travel modes can be defined by means travel species';
        }
        modify("Number of Passengers")
        {
            ToolTip = 'Here you determine the number of passengers. Is for the document type for their traveling expenses as Folgebelegart the rider fee deposited, it will automatically calculate the travel expenses of charge for passengers. If this is not the case, please contact your administrator.', Comment = 'Here you determine the number of passengers. Is for the document type for their traveling expenses as Folgebelegart the rider fee deposited, it will automatically calculate the travel expenses of charge for passengers. If this is not the case, please contact your administrator.';
        }
        modify("Departure Date")
        {
            ToolTip = 'Date of departure', Comment = 'Date of departure';
        }
        modify("Departure Time")
        {
            ToolTip = 'Please enter the time of departure', Comment = 'Please enter the time of departure';
        }
        modify("Arrival Date")
        {
            ToolTip = 'Please enter the date of return', Comment = 'Please enter the date of return';
        }
        modify("Arrival Time")
        {
            ToolTip = 'Please enter the time of return', Comment = 'Please enter the time of return';
        }
        modify(Kilometers)
        {
            ToolTip = 'This fields displays the kolometer rate calculated using the milage and the rate type', Comment = 'This fields displays the kolometer rate calculated using the milage and the rate type';
        }
        modify("Kilometers Balanced")
        {
            ToolTip = 'using these setting the kilometer rates will be calculated.', Comment = 'using these setting the kilometer rates will be calculated.';
        }
        modify(Lodging)
        {
            ToolTip = 'Put a check here if flat Verpflegungssze should be calculated from the dates for this trip.', Comment = 'Put a check here if flat Verpflegungss?ze should be calculated from the dates for this trip.';
        }
        modify("Private Boarding")
        {
            ToolTip = 'Put a check here if flat overnight rates are to be formed on the basis of dates.', Comment = 'Put a check here if flat overnight rates are to be formed on the basis of dates.';
        }
        modify("Create Breakfast")
        {
            ToolTip = 'Use this field to input breakfast', Comment = 'Use this field to input breakfast';
        }
        modify("Currency Code")
        {
            ToolTip = 'This field proposed for the billing currency code is displayed. The currency code is automatically taken when filling a RK-line and can be changed there.', Comment = 'This field proposed for the billing currency code is displayed. The currency code is automatically taken when filling a RK-line and can be changed there.';
        }
        modify("Country Code")
        {
            ToolTip = 'Please enter the country code of the destination', Comment = 'Please enter the country code of the destination';
        }
        modify("Shortcut Dimension 1 Code")
        {
            ToolTip = 'Use this field to allocate a cost account to an employee', Comment = 'Use this field to allocate a cost account to an employee';
        }
        modify("Shortcut Dimension 2 Code")
        {
            ToolTip = 'Use this field to make a connection between the employee and the cost account', Comment = 'Use this field to make a connection between the employee and the cost account';
        }
        modify("Job No./Customer")
        {
            ToolTip = 'Use this field to allocate the trip to a job', Comment = 'Use this field to allocate the trip to a job';
        }
        modify("Resource No.")
        {
            ToolTip = 'If the employee is also a resouce the resource no. will be displayed in this field', Comment = 'If the employee is also a resouce the resource no. will be displayed in this field';
        }
        modify("Account No.")
        {
            ToolTip = 'The Travel Expense No. (Document No.) will be filled in automatically and can not be changed.', Comment = 'The Travel Expense No. (Document No.) will be filled in automatically and can not be changed.';
        }
        modify("Main Travel Instrument")
        {
            ToolTip = 'Main means of travel', Comment = 'Main means of travel';
        }
        modify("Expenses Group")
        {
            ToolTip = 'This field displays the expense groups', Comment = 'This field displays the expense groups';
        }
        modify("Voucher Type Lodging")
        {
            ToolTip = 'To view the decorated in the table RK-document type RK-document type, click the lookup button next to the field (or press F6). Deposited corresponding RK-document types in the workforce, they are copied to the billing and billing for travel. The Reisekostenart entered is a default value and can be changed at an expense report.', Comment = 'To view the decorated in the table RK-document type RK-document type, click the lookup button next to the field (or press F6). Deposited corresponding RK-document types in the workforce, they are copied to the billing and billing for travel. The Reisekostenart entered is a default value and can be changed at an expense report.';
        }
        modify("Voucher Type Boarding")
        {
            ToolTip = 'Deposited corresponding RK-document types in the workforce, they are copied to the billing and billing for travel. The entered RK-document type is a default value and can be changed at an expense report.', Comment = 'Deposited corresponding RK-document types in the workforce, they are copied to the billing and billing for travel. The entered RK-document type is a default value and can be changed at an expense report.';
        }
        modify("Voucher Type Driving")
        {
            ToolTip = 'Deposited corresponding RK-document types in the workforce, they are copied to the billing and billing for travel. The entered RK-document type is a default value and can be changed at an expense report', Comment = 'Deposited corresponding RK-document types in the workforce, they are copied to the billing and billing for travel. The entered RK-document type is a default value and can be changed at an expense report';
        }
        modify("Account Type")
        {
            ToolTip = 'With this field you can decide whether this is a normal business trip or two households. By adjusting to the respective value, the packages of the respective settlement are drawn and re-calculates the positions', Comment = 'With this field you can decide whether this is a normal business trip or two households. By adjusting to the respective value, the packages of the respective settlement are drawn and re-calculates the positions';
        }
        modify("Reason Code")
        {
            ToolTip = 'Please enter the reason code that shall be allocated to the travel expense document', Comment = 'Please enter the reason code that shall be allocated to the travel expense document';
        }
        modify("Job Task Code")
        {
            ToolTip = 'Job Tasks for further invoicing', Comment = 'Job Tasks for further invoicing';
        }
        modify("Job Line Type")
        {
            ToolTip = 'Please select a job-line type', Comment = 'Please select a job-line type';
        }
        modify("Last Date Modified")
        {
            ToolTip = 'Modification date for the field travel type. It is set automatically when the travel type is modified', Comment = 'Modification date for the field travel type. It is set automatically when the travel type is modified';
        }
        modify("Job-Integration")
        {
            ToolTip = 'Job Tasks for further invoicing', Comment = 'Job Tasks for further invoicing';
        }
        modify("Modified By")
        {
            ToolTip = 'Here the user identity of the employee who last changed the trip appears. When you change the data, lowest Corrects Updated field of automatic, so that it is always the current Benuteridentitt appears.', Comment = 'Here the user identity of the employee who last changed the trip appears. When you change the data, lowest Corrects Updated field of automatic, so that it is always the current Benuteridentit?t appears.';
        }
        modify(Duration)
        {
            ToolTip = 'This field shows the duration of the trip in hours. The value is calculated via the departure time and the arrival time. This field may not be changed manually', Comment = 'This field shows the duration of the trip in hours. The value is calculated via the departure time and the arrival time. This field may not be changed manually';
        }
        modify("Total Amount (LCY)")
        {
            ToolTip = 'This field shows the amount of all invoices for the set in the Date Filter period is displayed. You can use the total amount field so that it is calculated only on the basis of a certain date or certain types of travel costs, cost centers or cost units filter.', Comment = 'This field shows the amount of all invoices for the set in the Date Filter period is displayed. You can use the total amount field so that it is calculated only on the basis of a certain date or certain types of travel costs, cost centers or cost units filter.';
        }
        modify("Total Payed (LCY)")
        {
            ToolTip = 'This field shows the amount of all tempered amounts is (amount paid) for the specified in the Date Filter period displayed. You can use the field tempered amount so that it is calculated only on the basis of a certain date or certain types of travel costs, cost centers or cost units filter.', Comment = 'This field shows the amount of all tempered amounts is (amount paid) for the specified in the Date Filter period displayed. You can use the field tempered amount so that it is calculated only on the basis of a certain date or certain types of travel costs, cost centers or cost units filter.';
        }
        modify("Total Charged (LCY)")
        {
            ToolTip = 'In this field, the amount of any further amounts billed for the time specified in the Date Filter period is displayed. You can use the field-allocated amounts, so that it is calculated only on the basis of a certain date or certain types of travel costs, cost centers or cost units filter.', Comment = 'In this field, the amount of any further amounts billed for the time specified in the Date Filter period is displayed. You can use the field-allocated amounts, so that it is calculated only on the basis of a certain date or certain types of travel costs, cost centers or cost units filter.';
        }
        modify("Automatic Flat Rates")
        {
            ToolTip = 'Automatic rate calculations for all days of the week or just the working days.', Comment = 'Automatic rate calculations for all days of the week or just the working days.';
        }
    }
}

