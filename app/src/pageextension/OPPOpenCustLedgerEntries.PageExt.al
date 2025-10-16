pageextension 50316 HISOPPOpenCustLedgerEntries extends "OPP Open Cust. Ledger Entries"
{
    layout
    {
        addafter("External Document No.")
        {
            field("HISKVSPSAJob No."; Rec."KVSPSAJob No.") { ApplicationArea = all; Editable = false; }
            field("HISKVSPSAJob Description"; Rec."KVSPSAJob Description") { ApplicationArea = all; Editable = false; }
        }
    }
}
