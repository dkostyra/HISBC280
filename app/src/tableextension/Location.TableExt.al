tableextension 50003 HISLocation extends Location
{
    fields
    {
        field(50000; "HISResponsible No."; Code[20])
        {
            Caption = 'Responsible No.';
            DataClassification = CustomerContent;
            TableRelation = Resource;

            trigger OnValidate()
            begin
                Rec.CalcFields("HISResponsible Name");
            end;
        }
        field(50001; "HISResponsible Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISResponsible No.")));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50002; "HISWhse. Clerk No."; Code[20])
        {
            Caption = 'Warehouse Clerk No.';
            DataClassification = CustomerContent;
            TableRelation = Resource;

            trigger OnValidate()
            var
                Equipment: Record HISEquipment;
            begin
                Rec.CalcFields("HISWhse. Clerk Name");

                Equipment.SetRange("Location Code", Rec.Code);
                Equipment.SetRange(Responsible, xRec."HISWhse. Clerk No.");
                Equipment.SetRange(Status, Enum::HISEquipmentStatus::Ready);
                if not Equipment.IsEmpty() then
                    Equipment.ModifyAll("Location Code", Rec.Code);
            end;
        }
        field(50003; "HISWhse. Clerk Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISWhse. Clerk No.")));
            Caption = 'Warehouse Clerk Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    //Unsupported feature: Variable Insertion (Variable: lBin) (VariableCollection) on "WMSCheckWarehouse(PROCEDURE 7300)".

    //Unsupported feature: Code Modification on "WMSCheckWarehouse(PROCEDURE 7300)".

    //procedure WMSCheckWarehouse();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ItemLedgerEntry.SetRange("Location Code",Code);
    ItemLedgerEntry.SetRange(Open,true);
    if not ItemLedgerEntry.IsEmpty then
    #4..29

    Zone.SetRange("Location Code",Code);
    Zone.DeleteAll;
    Bin.SetRange("Location Code",Code);
    Bin.DeleteAll;
    BinContent.SetRange("Location Code",Code);
    BinContent.DeleteAll;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..32
    lBin.SetRange("Location Code",Code);
    lBin.DeleteAll;
    BinContent.SetRange("Location Code",Code);
    BinContent.DeleteAll;
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: lText000) (VariableCollection) on "GetRequirementText(PROCEDURE 6)".

    //Unsupported feature: Code Modification on "GetRequirementText(PROCEDURE 6)".

    //procedure GetRequirementText();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    case FieldNumber of
      FieldNo("Require Shipment"):
        exit(SelectStr(1,Text000));
      FieldNo("Require Receive"):
        exit(SelectStr(2,Text000));
      FieldNo("Require Pick"):
        exit(SelectStr(3,Text000));
      FieldNo("Require Put-away"):
        exit(SelectStr(4,Text000));
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    case FieldNumber of
      FieldNo("Require Shipment"):
        exit(SelectStr(1,lText000));
      FieldNo("Require Receive"):
        exit(SelectStr(2,lText000));
      FieldNo("Require Pick"):
        exit(SelectStr(3,lText000));
      FieldNo("Require Put-away"):
        exit(SelectStr(4,lText000));
    end;
    */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "WMSCheckWarehouse(PROCEDURE 7300).Bin(Variable 1006)".

    //Unsupported feature: Deletion (VariableCollection) on "GetRequirementText(PROCEDURE 6).Text000(Variable 1002)".
}
