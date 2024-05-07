tableextension 50044 "HISJob Journal Line" extends "Job Journal Line"
{
    fields
    {
        modify("KVSPSAWork Package Code")
        {
            trigger OnAfterValidate()
            begin
                FillGenProdPostinGroupFromWorkPackage();
            end;
        }
    }

    internal procedure GetObjectName(): Text
    var
        GLAccount: Record "G/L Account";
        Item: Record Item;
        Resource: Record Resource;
    begin
        if Rec."No." = '' then
            exit;
        case Rec.Type of
            Enum::"Job Journal Line Type"::"G/L Account":

                if GLAccount.Get(Rec."No.") then
                    exit(GLAccount.Name);
            Enum::"Job Journal Line Type"::Resource:

                if Resource.Get(Rec."No.") then
                    exit(Resource.Name);
            Enum::"Job Journal Line Type"::Item:

                if Item.Get(Rec."No.") then
                    exit(Item.Description);
        end;
    end;

    local procedure FillGenProdPostinGroupFromWorkPackage()
    var
        KVSPSAWorkPackage: Record "KVSPSAWork Package";
    begin
        if Rec.Type <> Enum::"Job Journal Line Type"::Resource then
            exit;
        if Rec."KVSPSAWork Package Code" = '' then
            exit;
        KVSPSAWorkPackage.Get(Rec."KVSPSAWork Package Code");

        if KVSPSAWorkPackage."HISGen. Prod. Posting Group" <> '' then
            Validate("Gen. Prod. Posting Group", KVSPSAWorkPackage."HISGen. Prod. Posting Group");
    end;
}
