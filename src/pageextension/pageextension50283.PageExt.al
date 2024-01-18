pageextension 50283 HISpageextension50283 extends "CRK Employee List"
{
    layout
    {
        addafter("Search Name")
        {
            field("HISTEVoucherType.Description"; TEVoucherType.Description)
            {
                ApplicationArea = All;
                Caption = 'Staff Car';
                Editable = false;
                Visible = false;
            }
        }
    }

    var
        TEVoucherType: Record "CRK Voucher Type";


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalcFields("Employee Authorization");
        CalcFields("Group Authorization");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CalcFields("Employee Authorization");
        CalcFields("Group Authorization");
        Clear(TEVoucherType);
        if "Staff Car" <> '' then
          if TEVoucherType.Get("Staff Car") then;
        */
        //end;
}

