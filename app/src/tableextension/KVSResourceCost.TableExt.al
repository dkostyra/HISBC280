#pragma warning disable AL0432 // TODO: - New Pricelogic
tableextension 50067 HISKVSResourceCost extends "Resource Cost"
#pragma warning restore AL0432 // TODO: - New Pricelogic
{
    fields
    {
        modify(Code)
        {
            Trigger OnAfterValidate()
            begin
                if Rec."Direct Unit Cost" <> 0 then
                    Rec.Validate("KVSPSAIndirect Cost %");
            end;
        }
        modify(Type)
        {
            Trigger OnAfterValidate()
            begin
                if Rec."Direct Unit Cost" <> 0 then
                    Rec.Validate("KVSPSAIndirect Cost %");
            end;
        }
        modify("KVSPSAStarting Date")
        {
            Trigger OnAfterValidate()
            begin
                if Rec."Direct Unit Cost" <> 0 then
                    Rec.Validate("KVSPSAIndirect Cost %");
            end;
        }


        modify("KVSPSAIndirect Cost %")
        {

            trigger OnBeforeValidate()
            var
                ResourceLoc: Record Resource;
                ResourceGroupLoc: Record "Resource Group";
                GenProductPostingGrpLoc: Code[10];
                AdditionManagement: Codeunit HISAdditionManagement;
                TypeAllErr: Label '%1 %2 must not be used, else no addition can be found (Missing Gen. Product Posting Group).';
            begin
                case Rec.Type of
                    Rec.Type::All:
                        Error(TypeAllErr, Rec.FieldCaption(Type), Rec.Type);
                    Rec.Type::"Group(Resource)":
                        begin
                            Rec.TestField(Code);
                            ResourceGroupLoc.Get(Rec.Code);
                            GenProductPostingGrpLoc := ResourceGroupLoc.KVSPSAGenProductPostingGroup;
                        end;
                    Rec.Type::Resource:
                        begin
                            Rec.TestField(Code);
                            ResourceLoc.Get(Rec.Code);
                            GenProductPostingGrpLoc := ResourceLoc."Gen. Prod. Posting Group";
                        end;
                end;

                Rec."KVSPSAIndirect Cost %" := AdditionManagement.GetAdditionLevel1('', GenProductPostingGrpLoc, Rec."KVSPSAStarting Date", false);
            end;
        }
    }
}
