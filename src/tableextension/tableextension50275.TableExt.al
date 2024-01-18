tableextension 50275 HIStableextension50275 extends "CRK Voucher Type"
{
    fields
    {
        field(1000; "HISAcc. with Entertainment Rate"; Boolean)
        {
            Caption = 'Accounting with Entertainment Rate';
        }
        field(1001; "HISNo Payment"; Boolean)
        {
            Caption = 'No payment';
        }
        field(1010; HISShowAtDocumentEntry; Boolean)
        {
            Caption = 'Show at document entry';

            trigger OnValidate()
            begin
                Lines.SetRange("Voucher Type", "No.");
                Lines.ModifyAll("Liable To Tax", "Liable To Tax");
            end;
        }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TELedgerEntry.LockTable;

    TELedgerEntry.SetCurrentKey("TE-Voucher Type");
    #4..24
    TEComment.SetRange("Part Account No.",0);
    TEComment.SetRange("Part Account Line No.",0);
    TEComment.DeleteAll;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    OtherTableHooks.ErrorIfStaffCarHasMileageOnDelete(Rec);
    #1..27
    */
    //end;

    procedure LegalVoucherTypeIsPaymentInKind(): Boolean
    begin
        exit(OtherTableHooks.LegalVoucherTypeIsPaymentInKind(Rec));
    end;

    procedure GetLastMileageStaffCar(pPartAccount: Record "CRK Part Account") rMileage: Decimal
    begin
        exit(OtherTableHooks.GetLastMileageStaffCar(Rec, pPartAccount));
    end;

    procedure VoucherTypeIsEntertainment(pVoucherNo: Code[20]): Boolean
    var
        lVoucherType: Record "CRK Voucher Type";
    begin
        if not lVoucherType.Get(pVoucherNo) then
            exit;
        exit(lVoucherType.Category = lVoucherType.Category::Entertainment);
    end;
}

