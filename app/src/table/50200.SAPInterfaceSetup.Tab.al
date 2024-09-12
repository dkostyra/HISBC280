table 50200 "HISSAP Interface Setup"
{
    Caption = 'SAP Interface Setup';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISSAP Interface Setup";
    LookupPageId = "HISSAP Interface Setup";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "SAP Interface active"; Boolean)
        {
            Caption = 'SAP Interface active';

            trigger OnValidate()
            var
                UserSetupLoc: Record "User Setup";
            begin
                UserSetupLoc.Get(UserId);
                UserSetupLoc.TestField("HISSAP Interface Administrator", true);
            end;
        }
        field(3; "Accounting Unit"; Code[10])
        {
            Caption = 'Accounting Unit';
        }
        field(4; "G/L Data Import Jnl. Tmp. Name"; Code[10])
        {
            Caption = 'G/L Data Import Jnl. Tmp. Name';
            TableRelation = "Gen. Journal Template";
        }
        field(5; "G/L Data Import Jnl. Batch"; Code[10])
        {
            Caption = 'G/L Data Import Jnl. Batch';
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("G/L Data Import Jnl. Tmp. Name"));
        }
        field(6; "Jnl. Tmp. Name f. bal. Vend."; Code[10])
        {
            Caption = 'Journal Template Name for balance Vendor Ledger Entries';
            TableRelation = "Gen. Journal Template";
        }
        field(7; "Jnl. Batch f. bal. Vend"; Code[10])
        {
            Caption = 'Journal Batch Name for balance Vendor Ledger Entries';
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Jnl. Tmp. Name f. bal. Vend."));
        }
        field(8; "SAP Source Code"; Code[10])
        {
            Caption = 'SAP Source Code';
            TableRelation = "Source Code";
        }
        field(9; "No. Series Incoming G/L Data"; Code[10])
        {
            Caption = 'No. Series Incoming G/L Data';
            TableRelation = "No. Series";
        }
        field(10; "SAP Payment Method Code"; Code[10])
        {
            Caption = 'SAP Payment Method Code';
            TableRelation = "Payment Method";
        }
        field(11; "Auto close Vend. Ledg. Entry"; Boolean)
        {
            Caption = 'Auto close Vend. Ledg. Entry';
        }
        field(12; "Sanction check active"; Boolean)
        {
            Caption = 'Sanction check active';
        }
        field(13; "S. Check Endpoint Address"; Text[250])
        {
            Caption = 'Sanction Check Endpoint Address';
            ExtendedDatatype = URL;
        }
        field(14; "Sanction Check Username"; Text[50])
        {
            Caption = 'Sanction Check Username';
        }
        field(15; "Sanction Check Password GUID"; Guid)
        {
            Caption = 'Sanction Check Password Guid';
            Editable = false;
        }
        field(16; "Save Response in Database"; Boolean)
        {
            Caption = 'Save Response in Database';
        }
        field(17; "Transation Nos."; Code[20])
        {
            Caption = 'Transation Nos.';
            TableRelation = "No. Series";
        }
        field(18; "Inc. G/L Acc. for TE Postings"; Code[20])
        {
            Caption = 'Incoming G/L Account for Travel Expenses Postings';
            TableRelation = "G/L Account";
            ValidateTableRelation = false;
        }
        field(19; "Clearing account for TE Post."; Code[20])
        {
            Caption = 'Clearing account for Travel Expenses Postings';
            TableRelation = "G/L Account";
        }
        field(20; "S. Check E-Mail Recipient"; Text[250])
        {
            Caption = 'S. Check E-Mail Recipient';
            ExtendedDatatype = EMail;

            trigger OnValidate()
            var
                MailManagementLoc: Codeunit "Mail Management";
            begin
                MailManagementLoc.CheckValidEmailAddresses("S. Check E-Mail Recipient");
            end;
        }
        field(21; "E-Mail Subject"; Text[250])
        {
            Caption = 'E-Mail Subject';
        }
        field(22; "E-Mail Body Text Code"; Code[20])
        {
            Caption = 'E-Mail Body Text Code';
            TableRelation = "Standard Text";
        }
        field(50000; "S. Check Endpoint Address 2"; Text[250])
        {
            Caption = 'S. Check Endpoint Address 2';
            Description = 'DAKO';
        }
        field(50001; "Allow using Pending Status"; Boolean)
        {
            Caption = 'Allow using Pending Status';
            ToolTip = 'If the sanction check has not been performed, the status is pending. If you activate this field, you may use the customer or vendor without completing the sanction check.';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    trigger OnModify()
    var
        UserSetupLoc: Record "User Setup";
    begin
        UserSetupLoc.Get(UserId);
        UserSetupLoc.TestField("HISSAP Interface Administrator", true);
    end;

    /// <summary>
    /// Secret Text is not possible, because the password will be added to a xml.
    /// </summary>
    /// <returns></returns>
    [NonDebuggable]
    internal procedure GetPassword(): Text
    var
        Password: Text;
    begin
        if not IsNullGuid(Rec."Sanction Check Password GUID") then
            if IsolatedStorage.Get(Rec."Sanction Check Password GUID", DataScope::Module, Password) then
                exit(Password);
    end;

    [NonDebuggable]
    internal procedure SetPassword(Password: Text)
    begin
        if IsNullGuid(Rec."Sanction Check Password GUID") then
            Rec."Sanction Check Password GUID" := CreateGuid();

        IsolatedStorage.Set(Rec."Sanction Check Password GUID", Password, DataScope::Module);
    end;
}
