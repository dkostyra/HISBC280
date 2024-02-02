tableextension 50087 HIStableextension50087 extends "Human Resources Setup"
{
    // #1..33
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     529          new Field "Use Agiles Workflow"
    //                                      New Function added
    fields
    {
        field(50000; "HISUse Agiles Workflow"; Boolean)
        {
            Caption = 'Use Agiles Workflow';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';

            trigger OnValidate()
            begin
                // START KVS001.stw
                if "HISUse Agiles Workflow" then begin
                    CheckAWFSetup;
                end;
                // STOP KVS001.stw
            end;
        }
    }

    local procedure _KVSF_()
    begin
    end;

    procedure CheckAWFSetup()
    var
        WorkflowSetupLoc: Record "aWF - Workflow Setup";
        C_WflIsActivErr: Label 'The fields on the Update Employees tab of the %1 table cannot be set if the %2 in %3 field equals %4.';
    begin
        // START KVS001.stw
        // called also in table hr cockpit
        WorkflowSetupLoc.Get;
        if WorkflowSetupLoc."Update on Insert of Table 13" or
          WorkflowSetupLoc."Update on Modify of Table 13" or
          WorkflowSetupLoc."Update on Delete of Table 13" or
          WorkflowSetupLoc."Update on Rename of Table 13" or
          WorkflowSetupLoc."Update on Insert of Table 5200" or
          WorkflowSetupLoc."Update on Modify of Table 5200" or
          WorkflowSetupLoc."Update on Delete of Table 5200" or
          WorkflowSetupLoc."Update on Rename of Table 5200" or
          WorkflowSetupLoc."Update on Insert of Table 91" or
          WorkflowSetupLoc."Update on Modify of Table 91" or
          WorkflowSetupLoc."Update on Delete of Table 91" or
          WorkflowSetupLoc."Update on Rename of Table 91"
        then begin
            Error(C_WflIsActivErr, WorkflowSetupLoc.TableCaption, Rec.FieldCaption("HISUse Agiles Workflow"), Rec.TableCaption, Rec."HISUse Agiles Workflow");
        end;
        // STOP KVS001.stw
    end;
}

