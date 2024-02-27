tableextension 50021 "HISGeneral Ledger Setup" extends "General Ledger Setup"
{
    // #1..14
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-05  stw     712          new Field "Don't Update Doc. Date Auto."
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS317  21-09-08    DAKO    200053195    New Fields "Guarantee Statement Nos.", "Guarantor Nos."
    // 002 HIS     22-03-11    DAKO                 New Field "Equipment Nos."
    fields
    {
        field(50000; "Don't Update Doc. Date Auto."; Boolean)
        {
            Caption = 'Don''t update Document Date automatically';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50010; "HISGuarantee Statement Nos."; Code[20])
        {
            Caption = 'Guarantee Statement Nos.';
            DataClassification = CustomerContent;
            Description = 'HIS317.DAKO';
            TableRelation = "No. Series";
        }
        field(50011; "HISGuarantor Nos."; Code[20])
        {
            Caption = 'Guarantor Nos.';
            DataClassification = CustomerContent;
            Description = 'HIS317.DAKO';
            TableRelation = "No. Series";
        }
        field(50012; "HISEquipment Nos."; Code[10])
        {
            Caption = 'Equipment No. Series';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "No. Series";
        }
    }
}
