codeunit 50124 "HISExt. PSA Job Account Entry"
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
    procedure GetGenProdPostingGrp(var PSAJobAccountEntryVar: Record "PSA Job Account Entry"): Code[20]
    var
        GLAccountLoc: Record "G/L Account";
        ResourceGroupLoc: Record "Resource Group";
        ResourceLoc: Record Resource;
        ItemLoc: Record Item;
        WorkPackageLoc: Record "Work Package";
        ExtWorkPackageLoc: Codeunit "Ext. Work Package";
    begin
        if PSAJobAccountEntryVar."No." = '' then begin
            exit;
        end;
        case PSAJobAccountEntryVar.Type of
            PSAJobAccountEntryVar.Type::"Account (G/L)":
                begin
                    GLAccountLoc.Get(PSAJobAccountEntryVar."No.");
                    GLAccountLoc.TestField("Gen. Prod. Posting Group");
                    exit(GLAccountLoc."Gen. Prod. Posting Group");
                end;
            PSAJobAccountEntryVar.Type::"Group (Resource)":
                begin
                    ResourceGroupLoc.Get(PSAJobAccountEntryVar."No.");
                    ResourceGroupLoc.TestField("Gen. Product Posting Group");
                    exit(ResourceGroupLoc."Gen. Product Posting Group");
                end;
            PSAJobAccountEntryVar.Type::Resource:
                begin
                    ResourceLoc.Get(PSAJobAccountEntryVar."No.");
                    ResourceLoc.TestField("Gen. Prod. Posting Group");
                    exit(ResourceLoc."Gen. Prod. Posting Group");
                end;
            PSAJobAccountEntryVar.Type::Item:
                begin
                    ItemLoc.Get(PSAJobAccountEntryVar."No.");
                    ItemLoc.TestField("Gen. Prod. Posting Group");
                    exit(ItemLoc."Gen. Prod. Posting Group");
                end;
            PSAJobAccountEntryVar.Type::"Work Package":
                begin
                    WorkPackageLoc.Get(PSAJobAccountEntryVar."No.");
                    exit(ExtWorkPackageLoc.GetProductPostingGrp(WorkPackageLoc));
                end;
            else begin
                    PSAJobAccountEntryVar.FieldError(Type);
                end;
        end;
    end;
}

