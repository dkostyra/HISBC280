table 50016 "HISEPlan Mapping"
{
    Caption = 'EPlan Mapping';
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
                WorkPackage: Record "KVSPSAWork Package";
                UnitOfMeasure: Record "Unit of Measure";
                Vendor: Record Vendor;
                WorkPackageList: Page "KVSPSAWork Packages";
                UnitOfMeasureList: Page "Units of Measure";
                VendorList: Page "Vendor List";
            begin
                if Type = Type::BOM then
                    if "Field Index" = 20 then begin
                        WorkPackageList.LookupMode(true);
                        if WorkPackageList.RunModal() = Action::LookupOK then begin
                            WorkPackageList.GetRecord(WorkPackage);
                            "New Field Value" := WorkPackage.Code;
                        end;
                    end;
                if Type = Type::Item then begin
                    if "Field Index" = 6 then begin
                        VendorList.LookupMode(true);
                        if VendorList.RunModal() = Action::LookupOK then begin
                            VendorList.GetRecord(Vendor);
                            "New Field Value" := Vendor."No.";
                        end;
                    end;
                    if "Field Index" = 13 then begin
                        UnitOfMeasureList.LookupMode(true);
                        if UnitOfMeasureList.RunModal() = Action::LookupOK then begin
                            UnitOfMeasureList.GetRecord(UnitOfMeasure);
                            "New Field Value" := UnitOfMeasure.Code;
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
