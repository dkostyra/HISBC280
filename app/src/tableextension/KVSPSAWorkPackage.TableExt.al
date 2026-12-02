tableextension 50207 HISKVSPSAWorkPackage extends "KVSPSAWork Package"
{
    fields
    {
        field(50000; "HISWork Status"; Enum KVSPSAWorkStatusType)
        {
            Caption = 'Work Status';
            DataClassification = CustomerContent;
        }
        field(50001; "HISAdd. Order No. Text"; Text[20])
        {
            Caption = 'Add. Order No. Text';
            DataClassification = CustomerContent;
        }
        field(50002; "HISSales Budget Blocked"; Boolean)
        {
            Caption = 'Sales Budget Blocked';
            DataClassification = CustomerContent;
        }
        field(50003; "HISHierarchy 1"; Text[50])
        {
            Caption = 'Hierarchy 1';
            DataClassification = CustomerContent;
        }
        field(50004; "HISHierarchy 2"; Text[50])
        {
            Caption = 'Hierarchy 2';
            DataClassification = CustomerContent;
        }
        field(50020; "HISDiffer. Budget Calculation"; Boolean)
        {
            Caption = 'Differ. Budget Calculation';
            DataClassification = CustomerContent;
        }
        field(50030; "HISGen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "Gen. Product Posting Group";
        }
        field(50040; HISNoSalesPriceInBudget; Boolean)
        {
            Caption = 'No Sales Price in Budget';
            DataClassification = CustomerContent;
        }
        field(50500; "HISCheckUsageOnClosing Invoice"; Boolean)
        {
            Caption = 'Check Usage On Set Closing Invoice';
            DataClassification = CustomerContent;
        }
        field(50610; HISEffortRangeCode; Code[20])
        {
            Caption = 'Effort Range Code';
            DataClassification = CustomerContent;
            TableRelation = HISEffortRange;
        }
        field(50611; HISAddendum; Boolean)
        {
            Caption = 'Addendum';
            DataClassification = CustomerContent;
        }
        field(50612; HISTransJobEntryToPSATempVis; Boolean)
        {
            Caption = 'Transfer Job Entry to Interface PSA-TempVision';
            DataClassification = CustomerContent;
        }
        field(50613; HISOrderCategoryCode; Code[20])
        {
            Caption = 'Order Category', Comment = 'Auftragskategorie';
            DataClassification = CustomerContent;
            TableRelation = "HISOrder Category";
        }
    }
    keys
    {
        key(HISKey1; "HISCheckUsageOnClosing Invoice") { }
    }

    trigger OnAfterDelete()
    var
        AdditionRate: Record HISAdditionRate;
    begin
        AdditionRate.Reset();
        AdditionRate.SetRange(WorkPackageCode, Rec.Code);
        AdditionRate.DeleteAll(true);
    end;

    trigger OnBeforeRename()
    var
        ExistingAdditionRate, NewAdditionRate : Record HISAdditionRate;
    begin
        ExistingAdditionRate.SetRange(WorkPackageCode, xRec.Code);
        if not ExistingAdditionRate.FindSet(true) then
            exit;
        repeat
            NewAdditionRate := ExistingAdditionRate;
            NewAdditionRate.WorkPackageCode := Rec.Code;
            NewAdditionRate.Insert(false);
        until ExistingAdditionRate.Next() = 0;
        ExistingAdditionRate.DeleteAll(false);
    end;

    internal procedure GetGeneralProductPostingGroup(): Code[20]
    var
        GLAccount: Record "G/L Account";
        Item: Record Item;
        Resource: Record Resource;
    begin
        if (Rec."Invoice Type" = Rec."Invoice Type"::" ") or
           (Rec."Invoice No." = '')
        then
            exit('');

        case Rec."Invoice Type" of
            Rec."Invoice Type"::Item:
                begin
                    Item.Get(Rec."Invoice No.");
                    exit(Item."Gen. Prod. Posting Group");
                end;
            Rec."Invoice Type"::Resource:
                begin
                    Resource.Get(Rec."Invoice No.");
                    exit(Resource."Gen. Prod. Posting Group");
                end;
            Rec."Invoice Type"::"Account (GL)":
                begin
                    GLAccount.Get(Rec."Invoice No.");
                    exit(GLAccount."Gen. Prod. Posting Group");
                end;
        end;
    end;
}
