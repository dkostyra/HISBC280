table 50016 "HISEPlan Mapping"
{
    Caption = 'HISEPlan Mapping';
    DataClassification = CustomerContent;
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
                    "Source Table No." := Database::"HISEPlan Item Im-/Export";
                if Type = Type::BOM then
                    "Source Table No." := Database::"HISEPlan BOM Import";
            end;
        }
        field(3; "Field Index"; Integer)
        {
            Caption = 'Field Index';
            TableRelation = Field."No." where(TableNo = field("Source Table No."));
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
                rWorkPack: Record "KVSPSAWork Package";
                rUoM: Record "Unit of Measure";
                rVendor: Record Vendor;
                pWorkPackList: Page "KVSPSAWork Packages";
                pUOM: Page "Units of Measure";
                pVendor: Page "Vendor List";
            begin
                if Type = Type::BOM then
                    if "Field Index" = 20 then begin
                        pWorkPackList.LookupMode(true);
                        if pWorkPackList.RunModal() = Action::LookupOK then begin
                            pWorkPackList.GetRecord(rWorkPack);
                            "New Field Value" := rWorkPack.Code;
                        end;
                    end;
                if Type = Type::Item then begin
                    if "Field Index" = 6 then begin
                        pVendor.LookupMode(true);
                        if pVendor.RunModal() = Action::LookupOK then begin
                            pVendor.GetRecord(rVendor);
                            "New Field Value" := rVendor."No.";
                        end;
                    end;
                    if "Field Index" = 13 then begin
                        pUOM.LookupMode(true);
                        if pUOM.RunModal() = Action::LookupOK then begin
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
}
