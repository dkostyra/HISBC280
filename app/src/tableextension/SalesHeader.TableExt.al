tableextension 50011 "HISSales Header" extends "Sales Header"
{
    fields
    {
        modify(KVSKBASalesOrderType)
        {
            trigger OnAfterValidate()
            var
                SalesOrderType: Record KVSKBASalesOrderType;
            begin
                if Rec.KVSKBASalesOrderType <> '' then begin
                    SalesOrderType.Get(Rec.KVSKBASalesOrderType);
                    Rec.Validate(GSG_OrderType, SalesOrderType.HISHandymanOrderType);
                end;
            end;
        }
        modify("KVSPSAEfficiency Period")
        {
            // TODO: Translation: DEU=Liefer- / Leistungsdatum
            Caption = 'Efficiency Period', Comment = 'DEU=Liefer- / Leistungsdatum';
        }
        modify("KVSPSAJob No.")
        {
            TableRelation = Job."No." where(Blocked = filter(" "),
            Status = filter(<> Completed));
            trigger OnAfterValidate()
            var
                JobsSetup: Record "Jobs Setup";
                Job: Record Job;
                SalesOrderType: Record KVSKBASalesOrderType;
            begin
                JobsSetup.Get();
                if Job.Get(Rec."KVSPSAJob No.") then begin

                    if JobsSetup.HISUseJobSalespersonSales then
                        if Job."KVSPSASalesperson Code" <> '' then
                            Rec.Validate("Salesperson Code", Job."KVSPSASalesperson Code");
                    SalesOrderType.SetRange(HISKVSPSAJobType, Job."KVSPSAJob Type");
                    if SalesOrderType.FindFirst() then
                        Rec.Validate(KVSKBASalesOrderType, SalesOrderType.Code);
                end;

            end;
        }
        modify("Posting Date")
        {
            trigger OnAfterValidate()
            var
                JobPostingApprovalMgt: Codeunit HISJobPostingApprovalMgt;
            begin
                if not Rec.IsTemporary and
                   (Rec."Posting Date" <> 0D) and
                   (Rec."KVSPSAJob No." <> '')
                then
                    JobPostingApprovalMgt.IsJobDeactivated(Rec."KVSPSAJob No.");
            end;
        }
        field(50000; "HISFinish Entry"; Boolean)
        {
            Caption = 'Finish Entry';
            DataClassification = CustomerContent;
            trigger OnValidate()
            var
                KVSKBAMandatoryFieldsLib: Codeunit KVSKBAMandatoryFieldsLib;
            begin
                if "HISFinish Entry" then
                    if not KVSKBAMandatoryFieldsLib.CheckMandatoryFieldsSalesDoc(Rec, true) then
                        Rec."HISFinish Entry" := xRec."HISFinish Entry";

            end;
        }
        field(50010; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
        }
        field(50011; "HISCompany Location Code"; Code[20])
        {
            Caption = 'Company Location Code';
            DataClassification = CustomerContent;
            TableRelation = "HISCompany Location".Code;
        }
        field(50023; "HISShipping Contact"; Text[100])
        {
            Caption = 'Shipping Contact ';
            DataClassification = CustomerContent;
        }
        field(95000; "HISUnpDocument to archive ECM"; Boolean)
        {
            Caption = 'Unp. Document to archive in ECM';
            DataClassification = CustomerContent;
        }
    }
}
