page 5408950 "HISECMBridge Delete Documents"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBridge
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2018-07-04  kha               Page created

    Caption = 'ECMBridge delete document';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    ShowFilter = false;
    SourceTable = "ECMBridge Setup";

    layout
    {
        area(content)
        {
            group(Dokumentauswahl)
            {
                field(Category; Category)
                {
                    Caption = 'Category';
                    TableRelation = "ECMBridge Schema".Name WHERE ("Schema Type" = CONST (ECMBridge));
                }
            }
            group(Datumsbegrenzung)
            {
                field(UseSystemDate; UseSystemDate)
                {
                    Caption = 'use archive date';

                    trigger OnValidate()
                    begin
                        DateFieldEnabled := not UseSystemDate;
                    end;
                }
                field(RefDateField; DateField)
                {
                    Caption = 'reference date field';
                    Enabled = DateFieldEnabled;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SchemaFieldLoc: Record "ECMBridge Schema Field";
                        SchemaFieldListLoc: Page "ECMBridge Schema Field";
                    begin
                        SchemaFieldLoc.Reset;
                        SchemaFieldLoc.SetRange("Schema Name", Category);
                        SchemaFieldLoc.SetRange("Schema Type", SchemaFieldLoc."Schema Type"::ECMBridge);
                        SchemaFieldLoc.SetRange(Type, 'DateTime');
                        Clear(SchemaFieldListLoc);
                        SchemaFieldListLoc.SetTableView(SchemaFieldLoc);
                        SchemaFieldListLoc.LookupMode(true);

                        if (SchemaFieldListLoc.RunModal = ACTION::LookupOK) then begin
                            SchemaFieldListLoc.GetRecord(SchemaFieldLoc);
                            DateField := SchemaFieldLoc.Name;
                        end;
                    end;
                }
                field(DateValue; DateValue)
                {
                    Caption = 'reference date';
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field(FilterFieldName; FilterField)
                {
                    Caption = 'filter field';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SchemaFieldLoc: Record "ECMBridge Schema Field";
                        SchemaFieldListLoc: Page "ECMBridge Schema Field";
                    begin
                        SchemaFieldLoc.Reset;
                        SchemaFieldLoc.SetRange("Schema Name", Category);
                        SchemaFieldLoc.SetRange("Schema Type", SchemaFieldLoc."Schema Type"::ECMBridge);
                        SchemaFieldLoc.SetRange(Type, 'String');
                        Clear(SchemaFieldListLoc);
                        SchemaFieldListLoc.SetTableView(SchemaFieldLoc);
                        SchemaFieldListLoc.LookupMode(true);

                        if (SchemaFieldListLoc.RunModal = ACTION::LookupOK) then begin
                            SchemaFieldListLoc.GetRecord(SchemaFieldLoc);
                            FilterField := SchemaFieldLoc.Name;
                        end;
                    end;
                }
                field(FilterValue; FilterValue)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("delete documents")
            {
                Caption = 'delete documents';
                Image = DeleteExpiredComponents;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    [RunOnClient]
                    BuilderLoc: DotNet ParameterBuilder;
                    [RunOnClient]
                    QueryLoc: DotNet Query;
                    DocCountLoc: Decimal;
                    FactorLoc: Decimal;
                    EcmBridge: Codeunit ECMBridge;
                    ConfirmDelete: Label 'Please confirm deletion of documents in category %1';
                    ConfirmCount: Label 'Please confirm deletion of %1 documents in DMS';
                    WindowLoc: Dialog;
                    Progress: Label '#1###### Dokumente werden gelöscht\\@2@@@@@@@@@@';
                    DeletedLoc: Decimal;
                    DateFilter: Text[20];
                    ErrorDelete: Label 'Error while deleting document with id %1.\Delete job aborted.';
                    PleaseWait: Label 'documents will be aquired - please wait';
                begin
                    BuilderLoc := BuilderLoc.ParameterBuilder;
                    BuilderLoc.Category := Category;
                    if DateValue <> 0D then begin
                        DateFilter := Format(DateValue + 1);
                        if UseSystemDate then begin
                            BuilderLoc.AddField('$CreateDate', '..' + DateFilter, true, true, 2, true, 'DateTime');
                        end else begin
                            BuilderLoc.AddField(DateField, '..' + DateFilter, true, true, 1, true, 'DateTime');
                        end;
                    end;
                    if FilterValue <> '' then begin
                        BuilderLoc.AddField(FilterField, FilterValue, true, true, 2, true, 'String');
                    end;

                    //Abfrage ob löschen ok
                    if not Confirm(ConfirmDelete, false, Category) then
                        exit;

                    // bitte warten - das dauert jetzt...
                    WindowLoc.Open(PleaseWait);
                    QueryLoc := QueryLoc.Query(EcmBridge.InitECMBridge());
                    QueryLoc.SetFieldValues(BuilderLoc.GetParameterString());
                    DocCountLoc := QueryLoc.Search();
                    WindowLoc.Close;

                    if not Confirm(ConfirmCount, false, DocCountLoc) then
                        exit;

                    // löschen
                    if DocCountLoc > 0 then begin
                        WindowLoc.Open(Progress);
                        FactorLoc := 9999 / DocCountLoc;
                        WindowLoc.Update(1, DocCountLoc);
                        repeat
                            if QueryLoc.Delete() = false then begin
                                WindowLoc.Close;
                                Error(ErrorDelete, QueryLoc.GetValue('$id'));
                            end;
                            DeletedLoc += 1;
                            WindowLoc.Update(1, (DeletedLoc * FactorLoc) div 1);
                        until QueryLoc.Next() = false;
                        WindowLoc.Close;
                    end;
                end;
            }
        }
    }

    trigger OnInit()
    begin
        DateFieldEnabled := true;
    end;

    var
        Category: Text[250];
        UseSystemDate: Boolean;
        DateField: Text[250];
        DateValue: Date;
        FilterField: Text[250];
        FilterValue: Text;
        DateFieldEnabled: Boolean;
}

