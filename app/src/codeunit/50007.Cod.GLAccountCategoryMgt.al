codeunit 50007 HISGLAccountCategoryMgt
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"G/L Account Category Mgt.", OnBeforeCheckGLAccount, '', false, false)]
    local procedure FixStandardCheckAccountWithEmptyCategory(var AccountCategory: Option)
    begin
        if AccountCategory = -1 then
            AccountCategory := 0;
    end;
}