pageextension 50582 HISpageextension50582 extends "EmployeeControlEquipList/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""EmployeeControlEquipList/TM"(Page 5056811)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""EmployeeControlEquipList/TM"(Page 5056811)".

    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify(AttachmentExisting)
        {
            ApplicationArea = All;
        }
        modify(PropertyNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription)
        {
            ApplicationArea = All;
        }
        modify(DimensionFromDate1)
        {
            ApplicationArea = All;
        }
        modify(DimensionToDate1)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription1)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyNo)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyDescr)
        {
            ApplicationArea = All;
        }
        modify(EquipPayManufacturer)
        {
            ApplicationArea = All;
        }
        modify(EquipPayModel)
        {
            ApplicationArea = All;
        }
        modify(EquipPaySerialNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayLicenseNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayInventoryNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayPINCode)
        {
            ApplicationArea = All;
        }
        modify(EquipPayPUKCode)
        {
            ApplicationArea = All;
        }
        modify(EquipPayPINCode2)
        {
            ApplicationArea = All;
        }
        modify(EquipPayPUKCode2)
        {
            ApplicationArea = All;
        }
        modify(EquipPayFixedAssetNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayStatusNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayStatusLineNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayStatusDescr)
        {
            ApplicationArea = All;
        }
        modify(EquipPayExclusiveAssignment)
        {
            ApplicationArea = All;
        }
        modify(EquipPayLocationNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayLocationLineNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayLocationDescr)
        {
            ApplicationArea = All;
        }
        modify(EquipPayPurchaseDate)
        {
            ApplicationArea = All;
        }
        modify(EquipPayWarrantyExpiryDate)
        {
            ApplicationArea = All;
        }
        modify(EquipPayVendorNo)
        {
            ApplicationArea = All;
        }
        modify(EquipPayVendorName)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "EquipPayVendorName(Control 1113500086)".

            ApplicationArea = All;
        }
        modify(EquipPayParkingArea)
        {
            ApplicationArea = All;
        }
        modify(EquipPayIdentKey)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNoHandingOut)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNameHandingOut)
        {
            ApplicationArea = All;
        }
        modify(EquipPayDateOfHandingOut)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNoApprove)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNameApprove)
        {
            ApplicationArea = All;
        }
        modify(EquipPayDateOfApprove)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNoTakeBack)
        {
            ApplicationArea = All;
        }
        modify(EquipPayEmplNameTakeBack)
        {
            ApplicationArea = All;
        }
        modify(EquipPayDateOfTakeBack)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify(DateOfEntry)
        {
            ApplicationArea = All;
        }
        modify(RefEmployeeStatus)
        {
            ApplicationArea = All;
        }
        modify("<GtDropZone>")
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1113500166>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500165>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500254>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500253>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action41>")
        {
            Enabled = GbPermissionEnabled;
        }
        modify("<Action46>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action47>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "TgText061(Variable 1113500127)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText061 : DEU=Die Eingabe von <Dimensionscode> und <Dimensionswert> ist zwingend erforderlich - bitte vervollständigen;ENU=<Dimension Code> and <Dimension Value> are required - please complete;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText061 : DEU=Die Eingabe von <Dimension Code> und <Dimension Wert> ist zwingend erforderlich - bitte vervollständigen;ENU=<Dimension Code> and <Dimension Value> are required - please complete;
    //Variable type has not been exported.

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Modification on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..10
        if LbExit then begin
          Error(TgError997);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..13
        */
        //end;


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..26
        if Rec.DateOfEntry = 0D then begin
          Rec.DateOfEntry := Today;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..29
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056811');

        GrSetupTM.Get('1');

        #5..174
        if GrSetupTM.DropZoneInactive then begin
          GbDropZone := false;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;
        #2..177
        */
        //end;


        //Unsupported feature: Code Modification on "CreateReason(PROCEDURE 1113500014)".

        //procedure CreateReason();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmplControl.Reset;
        GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
        GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Property");
        #4..9
          LiLineNumber := 1;
          GrEmplControl.Reset;
          GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
          if GrEmplControl.Find('+') then begin
            LiLineNumber := GrEmplControl."Line No." + 1;
          end;
          GrEmplControl.Reset;
        #17..25
          GrEmplControl.PropertyLineNo := PiLine;
          GrEmplControl.Modify(true);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12
          if GrEmplControl.FindLast then begin
        #14..28
        */
        //end;
}

