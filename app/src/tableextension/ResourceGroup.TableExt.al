tableextension 50036 HISResourceGroup extends "Resource Group"
{
    fields
    {
        field(50610; HISEffortTypeCode; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = HISEffortType;
            trigger OnValidate()
            var
                ResourceLoc: Record Resource;
                UpdateEffTypesInResQst: Label 'Do you want to change in all ressources in this group field %1 to %2?';
            begin
                if xRec.HISEffortTypeCode = Rec.HISEffortTypeCode then
                    exit;

                ResourceLoc.Reset();
                ResourceLoc.SetRange("Resource Group No.", Rec."No.");
                ResourceLoc.SetRange(HISEffortTypeCode, xRec.HISEffortTypeCode);
                if not ResourceLoc.IsEmpty then
                    if Confirm(UpdateEffTypesInResQst, false, Rec.FieldCaption(HISEffortTypeCode), Rec.HISEffortTypeCode) then
                        ResourceLoc.ModifyAll(HISEffortTypeCode, Rec.HISEffortTypeCode, false);
            end;
        }
    }
}
