tableextension 50137 "HISKVSPSAJobTeamSetup" extends "KVSPSAJob Team Setup"
{
    fields
    {
        modify("Resource No.")
        {
            trigger onaftervalidate()
            var
                Resource: Record Resource;
            begin
                if Rec."Resource No." <> '' then begin
                    Resource.Get(Rec."Resource No.");
                    Rec.Validate("HISResource Group Code", Resource."Resource Group No.");
                end;
            end;
        }
        field(50000; "HISResource Group Code"; Code[20])
        {
            Caption = 'Resource Group Code';
            DataClassification = CustomerContent;
            TableRelation = "Resource Group";

            trigger Onvalidate()
            begin
                Rec.CalcFields("HISResource Group Name");
            end;
        }
        field(50001; "HISResource Group Name"; Text[50])
        {
            CalcFormula = lookup("Resource Group".Name where("No." = field("HISResource Group Code")));
            Caption = 'Resource Group Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
