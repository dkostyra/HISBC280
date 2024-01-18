table 5056469 "HISTime Entry FDC/T"
{
    Caption = 'Time Entry FDC';
    Description = 'GrTimeEntryFDC';

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
            TableRelation = "Employee/T"."No.";
        }
        field(2; "Current Date"; Date)
        {
            Caption = 'Current Date';
            NotBlank = true;
        }
        field(10; Name; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD ("Employee No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Time Account No."; Code[10])
        {
            Caption = 'Time Account No.';
            NotBlank = true;
            TableRelation = "Time Account/T"."No.";
        }
        field(21; "Time Account Descr."; Text[10])
        {
            CalcFormula = Lookup ("Time Account/T"."Description 2" WHERE ("No." = FIELD ("Time Account No.")));
            Caption = 'Time Account Descr.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Time Account Symbol"; Text[3])
        {
            CalcFormula = Lookup ("Time Account/T".Symbol WHERE ("No." = FIELD ("Time Account No.")));
            Caption = 'Time Account Symbol';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Time Account Value"; Decimal)
        {
            Caption = 'Time Account Value';
        }
        field(30; "Dimension Type FDC"; Code[20])
        {
            Caption = 'Dimension Type FDC';
        }
        field(40; "Order No."; Code[20])
        {
            Caption = 'Order No.';
        }
        field(45; "Task No."; Code[20])
        {
            Caption = 'Task No.';
        }
        field(50; "Dimension 1"; Code[20])
        {
            Caption = 'Dimension 1';
        }
        field(55; "Dimension 2"; Code[20])
        {
            Caption = 'Dimension 2';
        }
        field(60; "Dimension 3"; Code[20])
        {
            Caption = 'Dimension 3';
        }
        field(65; "Dimension 4"; Code[20])
        {
            Caption = 'Dimension 4';
        }
        field(70; "Dimension 5"; Code[20])
        {
            Caption = 'Dimension 5';
        }
        field(75; "Dimension 6"; Code[20])
        {
            Caption = 'Dimension 6';
        }
        field(80; "Dimension 7"; Code[20])
        {
            Caption = 'Dimension 7';
        }
        field(85; "Dimension 8"; Code[20])
        {
            Caption = 'Dimension 8';
        }
        field(90; "Dimension 9"; Code[20])
        {
            Caption = 'Dimension 9';
        }
        field(95; "Dimension 10"; Code[20])
        {
            Caption = 'Dimension 10';
        }
        field(100; "Dimension 11"; Code[20])
        {
            Caption = 'Dimension 11';
        }
        field(105; "Dimension 12"; Code[20])
        {
            Caption = 'Dimension 12';
        }
        field(110; "Dimension 13"; Code[20])
        {
            Caption = 'Dimension 13';
        }
        field(115; "Dimension 14"; Code[20])
        {
            Caption = 'Dimension 14';
        }
        field(900; "Record protected"; Boolean)
        {
            Caption = 'Record protected';
        }
    }

    keys
    {
        key(Key1; "Employee No.", "Current Date", "Dimension Type FDC", "Order No.", "Task No.", "Dimension 1", "Dimension 2", "Dimension 3", "Dimension 4", "Dimension 5", "Dimension 6", "Dimension 7", "Dimension 8", "Dimension 9", "Dimension 10", "Dimension 11", "Dimension 12", "Dimension 13", "Dimension 14", "Time Account No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

