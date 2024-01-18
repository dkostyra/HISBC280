page 5050369 "CRK CopySetupToEmployeeParams"
{
    Caption = 'Transfer to Employee';
    PageType = StandardDialog;

    layout
    {
        area(content)
        {
            field(InstructionalText; InstructionalText)
            {
                ApplicationArea = All;
                Editable = false;
                MultiLine = true;
                ShowCaption = false;
            }
            field(CopyVoucherTypes; CopyVoucherTypes)
            {
                ApplicationArea = All;
                Caption = 'Voucher types';
            }
            field(CopyPeriod; CopyPeriod)
            {
                ApplicationArea = All;
                Caption = 'Formula periodstart and periodend';
            }
            field(CopyDurationCalculation; CopyDurationCalculation)
            {
                ApplicationArea = All;
                Caption = 'Duration calculation';
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        InstructionalText := InstructionalTxt;
    end;

    var
        InstructionalText: Text;
        CopyVoucherTypes: Boolean;
        CopyPeriod: Boolean;
        CopyDurationCalculation: Boolean;
        InstructionalTxt: Label 'Please checkmark the fields that should be transferred from the setup to all employees.';

    [Scope('Internal')]
    procedure GetParameters(var pCopyVoucherTypes: Boolean; var pCopyPeriod: Boolean; var pCopyDurationCalculation: Boolean)
    begin
        pCopyVoucherTypes := CopyVoucherTypes;
        pCopyPeriod := CopyPeriod;
        pCopyDurationCalculation := CopyDurationCalculation;
    end;
}

