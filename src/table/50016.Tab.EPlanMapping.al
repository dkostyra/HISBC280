table 50016 "HISEPlan Mapping"
{

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(2; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Item,BOM';
            OptionMembers = Item,BOM;

            trigger OnValidate()
            begin
                if Type = Type::Item then
                    "Source Table No." := DATABASE::"HISEPlan Item Im-/Export";
                if Type = Type::BOM then
                    "Source Table No." := DATABASE::"HISEPlan BOM Import";
            end;
        }
        field(3; "Field Index"; Integer)
        {
            Caption = 'Field Index';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Source Table No."));
        }
        field(4; "Field Value"; Text[250])
        {
            Caption = 'Field Value';
        }
        field(5; "New Field Value"; Text[250])
        {
            Caption = 'New Field Value';

            trigger OnLookup()
            var
                pWorkPackList: Page "KVSPSAWork Packages";
                rWorkPack: Record "KVSPSAWork Package";
                pVendor: Page "Vendor List";
                rVendor: Record Vendor;
                pUOM: Page "Units of Measure";
                rUoM: Record "Unit of Measure";
            begin
                if Type = Type::BOM then begin
                    if "Field Index" = 20 then begin
                        pWorkPackList.LookupMode(true);
                        if pWorkPackList.RunModal = ACTION::LookupOK then begin
                            pWorkPackList.GetRecord(rWorkPack);
                            "New Field Value" := rWorkPack.Code;
                        end;
                    end;
                end;
                if Type = Type::Item then begin
                    if "Field Index" = 6 then begin
                        pVendor.LookupMode(true);
                        if pVendor.RunModal = ACTION::LookupOK then begin
                            pVendor.GetRecord(rVendor);
                            "New Field Value" := rVendor."No.";
                        end;
                    end;
                    if "Field Index" = 13 then begin
                        pUOM.LookupMode(true);
                        if pUOM.RunModal = ACTION::LookupOK then begin
                            pUOM.GetRecord(rUoM);
                            "New Field Value" := rUoM.Code;
                        end;
                    end;
                end;
            end;
        }
        field(6; "Source Table No."; Integer)
        {
            Caption = 'Source Field No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

