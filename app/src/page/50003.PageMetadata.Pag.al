page 50003 HISPageMetadata
{
    AdditionalSearchTerms = 'Development';
    ApplicationArea = All;
    Caption = 'Page Metadata for Development';
    Editable = false;
    PageType = List;
    SourceTable = "Page Metadata";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field(ID; Rec.ID) { }
                field(Name; Rec.Name) { }
                field(Caption; Rec.Caption) { }
                field(SourceTable; Rec.SourceTable) { }
                field(Editable; Rec.Editable) { }
                field(PageType; Rec.PageType) { }
                field(CardPageID; Rec.CardPageID) { }
                field("DataCaptionExpr."; Rec."DataCaptionExpr.") { }
                field(RefreshOnActivate; Rec.RefreshOnActivate) { }
                field(APIPublisher; Rec.APIPublisher) { }
                field(APIGroup; Rec.APIGroup) { }
                field(APIVersion; Rec.APIVersion) { }
                field(EntitySetName; Rec.EntitySetName) { }
                field(EntityName; Rec.EntityName) { }
                field(SourceTableView; Rec.SourceTableView) { }
                field(InsertAllowed; Rec.InsertAllowed) { }
                field(ModifyAllowed; Rec.ModifyAllowed) { }
                field(DeleteAllowed; Rec.DeleteAllowed) { }
                field(DelayedInsert; Rec.DelayedInsert) { }
                field(ShowFilter; Rec.ShowFilter) { }
                field(MultipleNewLines; Rec.MultipleNewLines) { }
                field(SaveValues; Rec.SaveValues) { }
                field(AutoSplitKey; Rec.AutoSplitKey) { }
                field(DataCaptionFields; Rec.DataCaptionFields) { }
                field(SourceTableTemporary; Rec.SourceTableTemporary) { }
                field(LinksAllowed; Rec.LinksAllowed) { }
                field(ChangeTrackingAllowed; Rec.ChangeTrackingAllowed) { }
                field(PopulateAllFields; Rec.PopulateAllFields) { }
            }
        }
    }
    var
        UserManagement: Codeunit HISUserManagement;
}
