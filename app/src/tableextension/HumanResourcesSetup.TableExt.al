tableextension 50087 "HISHuman Resources Setup" extends "Human Resources Setup"
{

    fields
    {
        field(50000; "HISUse Agiles Workflow"; Boolean)
        {
            Caption = 'Use Agiles Workflow';
            DataClassification = CustomerContent;


            trigger OnValidate()
            begin
                if "HISUse Agiles Workflow" then
                    CheckAWFSetup();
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

        WorkflowSetupLoc.Get();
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
        then
            Error(C_WflIsActivErr, WorkflowSetupLoc.TableCaption, Rec.FieldCaption("HISUse Agiles Workflow"), Rec.TableCaption, Rec."HISUse Agiles Workflow");
    end;
}
