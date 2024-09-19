tableextension 50036 "HISResource Group" extends "Resource Group"
{
    fields
    {

        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = HISEffortType;
            trigger OnValidate()
            var
                ResourceLoc: Record Resource;
                UpdateEffTypesInResQst: Label 'Do you want to change in all ressources in this group field %1 to %2?';
            begin
                if xRec."HISEffort Type Code" = Rec."HISEffort Type Code" then
                    exit;

                ResourceLoc.Reset();
                ResourceLoc.SetRange("Resource Group No.", Rec."No.");
                ResourceLoc.SetRange("HISEffort Type Code", xRec."HISEffort Type Code");
                if not ResourceLoc.IsEmpty then
                    if Confirm(UpdateEffTypesInResQst, false, Rec.FieldCaption("HISEffort Type Code"), Rec."HISEffort Type Code") then
                        ResourceLoc.ModifyAll("HISEffort Type Code", Rec."HISEffort Type Code", false);
            end;
        }
    }

}
