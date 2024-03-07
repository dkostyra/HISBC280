codeunit 50123 "HISExt. Work Package"
{
    internal procedure GetProductPostingGrp(var WorkPackageVar: Record "KVSPSAWork Package"): Code[20]
    var
        GLAccountLoc: Record "G/L Account";
        ItemLoc: Record Item;
        ResourceLoc: Record Resource;
    begin
        if (WorkPackageVar."Invoice Type" = WorkPackageVar."Invoice Type"::" ") or
           (WorkPackageVar."Invoice No." = '')
        then
            exit('');

        case WorkPackageVar."Invoice Type" of
            WorkPackageVar."Invoice Type"::Item:
                begin
                    ItemLoc.Get(WorkPackageVar."Invoice No.");
                    exit(ItemLoc."Gen. Prod. Posting Group");
                end;
            WorkPackageVar."Invoice Type"::Resource:
                begin
                    ResourceLoc.Get(WorkPackageVar."Invoice No.");
                    exit(ResourceLoc."Gen. Prod. Posting Group");
                end;
            WorkPackageVar."Invoice Type"::"Account (GL)":
                begin
                    GLAccountLoc.Get(WorkPackageVar."Invoice No.");
                    exit(GLAccountLoc."Gen. Prod. Posting Group");
                end;
        end;
    end;
}
