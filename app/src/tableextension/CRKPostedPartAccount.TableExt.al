tableextension 50284 "HISCRK Posted Part Account" extends "CRK Posted Part Account"
{
    // #1..17
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-20  stw     1594         Implemented ECM Back Again
    fields
    {
        // field(18; "HISVoucher Type Boarding Dep."; Code[20])
        // {
        //     Caption = 'Vouch Type Boarding Dep.';
        //     TableRelation = "CRK Voucher Type";
        // }
        // field(19; "HISVoucher Type Lodging Dep."; Code[20])
        // {
        //     Caption = 'Vouch Type Lodging Dep.';
        //     TableRelation = "CRK Voucher Type";
        // }
        // field(20; "HISVoucher Type Driving Dep."; Code[20])
        // {
        //     Caption = 'Voucher Type Driving Dep.';
        //     TableRelation = "CRK Voucher Type";
        // }
        // field(21; HISVouchTypeDrivingChangedMan; Boolean)
        // {
        //     Caption = 'Voucher Type Driving changed manually';
        //     Description = 'Über die Page 5050287';
        // }
        field(95000; HISBarcode; Text[30])
        {
            Caption = 'Bar Code';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}
