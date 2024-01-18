table 5408927 "HISDocument Property"
{

    fields
    {
        field(10; "Fieldmapping No."; Integer)
        {
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(20; "Property Name"; Text[246])
        {
        }
        field(30; Value; Text[250])
        {
        }
        field(40; Persistent; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Fieldmapping No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    [Scope('Internal')]
    procedure Func(EntryNo: Integer; TableID: Integer; RecPosition: Text[1024]; "Object": Option Index,"Report",Scan,File,Image,Tray,"Print Document"; ECMBridgeAction: Option Archive,"Query"; FileName: Text[250]; BatchCode: Code[10]; var FieldArray: array[4, 1024] of Variant; FieldCount: Integer; var ReturnValue: Variant)
    begin

        case Value of
            '[TEST]':
                begin
                    ReturnValue := SYSTEM.Time;
                end;
        end;
    end;
}

