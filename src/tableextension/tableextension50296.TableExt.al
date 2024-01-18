tableextension 50296 HIStableextension50296 extends "CRK Account Document"
{
    fields
    {
        field(200; "HISCounter Balance Type"; Option)
        {
            Caption = 'Counter Balance Type';
            OptionCaption = 'Vendor,G/L Account,Payroll,Incoming Invoice,Employee';
            OptionMembers = Vendor,"G/L Account",Payroll,"Incoming Invoice",Employee;
        }
        field(210; "HISCounter Balance No."; Code[20])
        {
            Caption = 'Counter Balance No.';

            trigger OnValidate()
            var
                TempTeDim: Record "CRK Dimension" temporary;
            begin
            end;
        }
    }
}

