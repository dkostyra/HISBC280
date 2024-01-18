report 50092 "HISTEMP BC Update Stuff"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/TEMPBCUpdateStuff.rdlc';

    dataset
    {
        dataitem(Company; Company)
        {

            trigger OnAfterGetRecord()
            var
                DocTextTrans: Record "Document Text Translation";
                DACHRepSel: Record "DACH Report Selections";
                CSVPorts: Record "OPP CSV Port";
                FieldMapLine: Record "Fieldmapping Line";
                CRKSetup: Record "CRK Setup";
                CurrServ: Record "Curr. Exch. Rate Update Setup";
                TimeAcc: Record "Time Account/T";
                FielmappingLine: Record "Fieldmapping Line";
            begin
                DocTextTrans.ChangeCompany(Company.Name);
                if DocTextTrans.FindSet(true) then
                    repeat
                        DocTextTrans."Neutral Efficiency Date Text" := DocTextTrans."Efficiency Date Text";
                        DocTextTrans.Modify;
                    until DocTextTrans.Next = 0;

                DACHRepSel.ChangeCompany(Company.Name);
                DACHRepSel.SetRange(Usage, DACHRepSel.Usage::"Sales VAT Acc. Proof");
                DACHRepSel.SetRange(Sequence, '1');
                if DACHRepSel.FindFirst then begin
                    DACHRepSel."Report ID" := 11;
                    DACHRepSel.Modify;
                end;

                CSVPorts.ChangeCompany(Company.Name);
                if CSVPorts.FindSet(true) then
                    repeat
                        if CSVPorts.Separator = '' then begin
                            CSVPorts.Separator := ';';
                            CSVPorts."OnValidate-Trigger" := true;
                            CSVPorts.Modify;
                        end;
                    until CSVPorts.Next = 0;

                FieldMapLine.ChangeCompany(Company.Name);
                FieldMapLine.SetFilter("Table ID", '38|122');
                FieldMapLine.SetRange("Schema Field No.", 1);
                FieldMapLine.SetRange("NAV Field No.", 5048900);
                if FieldMapLine.FindSet(true) then
                    repeat
                        FieldMapLine."NAV Field No." := 95002;
                        FieldMapLine.Modify;
                    until FieldMapLine.Next = 0;

                FieldMapLine.Reset;
                FieldMapLine.ChangeCompany(Company.Name);
                FieldMapLine.SetFilter("Table ID", '5050265|5050254');
                FieldMapLine.SetRange("Schema Field No.", 1);
                FieldMapLine.SetRange("NAV Field No.", 502850);
                if FieldMapLine.FindSet(true) then
                    repeat
                        FieldMapLine."NAV Field No." := 95000;
                        FieldMapLine.Modify;
                    until FieldMapLine.Next = 0;

                CRKSetup.ChangeCompany(Company.Name);
                if CRKSetup.FindFirst then begin
                    CRKSetup."Mail Client" := CRKSetup."Mail Client"::SMTP;
                    CRKSetup.Modify;
                end;

                CurrServ.ChangeCompany(Company.Name);
                CurrServ.SetRange(Code, 'YAHOO-WECHSELKURSE');
                if CurrServ.FindFirst then
                    CurrServ.Delete;

                if StrPos(Company.Name, 'Kommunik') <> 0 then begin
                    TimeAcc.ChangeCompany(Company.Name);
                    if TimeAcc.FindSet(true) then
                        repeat
                            TimeAcc."Absent Day anonymous Active" := true;
                            TimeAcc.Modify;
                        until TimeAcc.Next = 0;
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

