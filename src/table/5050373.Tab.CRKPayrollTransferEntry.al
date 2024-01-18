table 5050373 "HISCRK Payroll Transfer Entry"
{
    Caption = 'TE-Payroll Transfer Entry';

    fields
    {
        field(1; "Entry No."; BigInteger)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            NotBlank = true;
        }
        field(1000; "Payroll Version"; Option)
        {
            Caption = 'Payroll Version';
            OptionCaption = ',Napa,Others,None';
            OptionMembers = ,Napa,Others,"None";
        }
        field(1010; "Employee-No."; Code[20])
        {
            Caption = 'Employee-No.';
            TableRelation = "CRK Employee";
        }
        field(1015; "Employee-No. Payroll"; Code[20])
        {
            Caption = 'Employee-No. Payroll';
        }
        field(1020; "Posted Account No."; Code[20])
        {
            Caption = 'Posted Account No.';
            NotBlank = false;
            TableRelation = "CRK Posted Account";
        }
        field(1030; "Account Date"; Date)
        {
            Caption = 'Account Date';
        }
        field(1040; "M-Certificate Transferred"; Integer)
        {
            Caption = 'M-Certificate Transferred';
        }
        field(2000; "Transfer Date"; Date)
        {
            Caption = 'Transfer Date';
        }
        field(2010; "Transfer Time"; Time)
        {
            Caption = 'Transfer Time';
        }
        field(2020; TransferTimestamp; DateTime)
        {
            Caption = 'TransferTimestamp';
        }
        field(2030; "Transferred by"; Code[50])
        {
            Caption = 'Transferred by';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Employee-No.", "Payroll Version", "M-Certificate Transferred", "Transfer Date")
        {
        }
        key(Key3; "Payroll Version", "Posted Account No.", "Transfer Date")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Transfer Date" := Today();
        "Transfer Time" := Time();
        TransferTimestamp := CurrentDateTime();
        "Transferred by" := CopyStr(UserId(), 1, MaxStrLen("Transferred by"));
    end;

    [Scope('Internal')]
    procedure InsertNewEntry(pPayrollVersion: Option ,Napa,Others,"None"; pPostedAccountNo: Code[20]; pNoOfMCertificateTransferred: Integer)
    var
        lOtherTableHooks: Codeunit "CRK Other Table Hooks";
    begin
        lOtherTableHooks.InsertPayrollTransferEntry(pPayrollVersion, pPostedAccountNo, pNoOfMCertificateTransferred);
    end;
}

