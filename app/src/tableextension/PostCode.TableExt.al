tableextension 50046 "HISPost Code" extends "Post Code"
{
    LookupPageId = HISDistricts;
    fields
    {
        field(50000; HISDistrict; Code[20])
        {
            Caption = 'District Code';
            DataClassification = CustomerContent;
            TableRelation = HISDistrict.Code;
            trigger OnValidate()
            var
                District: Record HISDistrict;
                ConfLabel: Label 'Do you want to overwrite Field %1 value %2 with value %3?';
            begin
                if (Rec.HISDistrict <> '') and (District.Get(Rec.HISDistrict)) then
                    if Rec.County = '' then
                        Rec.County := District.County
                    else
                        if District.County <> '' then
                            if District.County <> Rec.County then
                                if Confirm(ConfLabel, true, FieldCaption(County), Rec.County, District.County) then
                                    Rec.County := District.County;

            end;
        }
        field(50001; "HISDistrict Name"; Text[100])
        {
            CalcFormula = lookup(HISDistrict.Name where(Code = field(HISDistrict)));
            Caption = 'District Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
