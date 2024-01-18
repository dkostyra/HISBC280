codeunit 50123 "HISExt. Work Package"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     54           Get Product Group By Invoicing Type/No.


    trigger OnRun()
    begin
    end;

    [Scope('Internal')]
    procedure GetProductPostingGrp(var WorkPackageVar: Record "Work Package"): Code[20]
    var
        ItemLoc: Record Item;
        ResourceLoc: Record Resource;
        GLAccountLoc: Record "G/L Account";
    begin
        if (WorkPackageVar."Invoice Type" = WorkPackageVar."Invoice Type"::" ") or
           (WorkPackageVar."Invoice No." = '')
        then begin
            exit('');
        end;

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

