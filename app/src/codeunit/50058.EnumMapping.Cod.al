codeunit 50058 HISEnumMapping
{
    var
        KVSPSAJobBudgetLineTypeNameTxt: Label 'KVSPSAJobBudgetLineType', Locked = true;
        PurchaseLineTypeNameTxt: Label 'PurchaseLineType', Locked = true;
        UnableToMapErr: Label 'Unable to map enum value types. Tried to map value "%1" of type "%2" to type "%3"', Comment = '%1 = Enum Value, %2 = From Enum Name, %3 = To Enum Name';

    internal procedure PurchaseLineTypeToJobBudgetLineType(PurchaseLineType: Enum "Purchase Line Type") JobBudgetLineType: Enum KVSPSAJobBudgetLineType
    begin
        case PurchaseLineType of
            PurchaseLineType::"G/L Account":
                exit(JobBudgetLineType::"G/L Account");
            PurchaseLineType::Item:
                exit(JobBudgetLineType::Item);
            PurchaseLineType::Resource:
                exit(JobBudgetLineType::Resource);
            else
                Error(UnableToMapErr, PurchaseLineType, PurchaseLineTypeNameTxt, KVSPSAJobBudgetLineTypeNameTxt);
        end;
    end;
}