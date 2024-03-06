tableextension 50143 "HISKVSPSAHR Cockpit" extends "KVSPSAHR Cockpit"
{
    // #1..55
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw                  Extensions:
    //                         59           Effort Type Inserted
    //                         54           Moved Filling of Gen. Prod. Grp before Filling Direct Unit Cost
    //                         Mail         Transfer Birthdate, Entry Date to TV
    //                         131          Functions added:
    //                                       - HideInsertConfirm
    //                                       - InsertWithoutConfrim
    //                                       - CheckSAPInterfaceActive
    //                                       Code added in:
    //                                       - OnInsert
    //                                       - checkEmptyField
    //                                       - upsertTables
    //                                       - Employee No. - OnValidate()
    //                         193          Fill both mail-address fields in TE-Employee
    //                         208          create TV Employee
    //                         529          new Fields:
    //                                       - "Create aWF Employee"
    //                                       - "aWF Employee No."
    //                                       Code added to handle agiles workflow employee in base functionality
    //                         711          Fill Shortcutdim. on upsert resource
    //                         906          New Field: "Company Location Code"; upsert to user setup
    //                         1400         Update Vendor Always, not only on creation
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS011  2019-10-04  DAKO                 New Field "Vendor Background Release"
    // 002 HIS240  2021-04-22  DAKO    100060867    No TESTFIELD on Field "Superior No. 2"
    // 003 HIS240  2021-04-22  DAKO    100061265    New prim. Key Field "Employee Type"
    // 004 HIS     2022-11-16  DAKO                 Organization Values Table Relation Filter Removed
    // 005 HIS     2022-11-16  DAKO                 New Fields "Administration Project No." + "E-Mail Purchaser/Salespers."
    fields
    {
        modify("Employee No.")
        {
            Description = 'KVS: Changed Tablerelation';
            TableRelation = if ("HISEmployee Type" = const(Internal)) Employee
            else
            if ("HISEmployee Type" = const(External)) Resource;
        }
        // modify("Organization Value from 1")
        // {
        //     TableRelation = "Org-Form/T";
        // }
        // modify("Organization Value to 1")
        // {
        //     TableRelation = "Org-Form/T";
        // }
        modify("Resource No.")
        {
            Description = 'KVS: Changed Tablerelation';
            TableRelation = if ("HISEmployee Type" = const(Internal)) Resource where(Type = filter(Person))
            else
            if ("HISEmployee Type" = const(External)) Resource where(Type = filter(KVSPSAExtern));
        }

        //Unsupported feature: Code Modification on ""Employee No."(Field 1).OnValidate".

        //trigger "(Field 1)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetSetups;

        if EmployeeLoc.Get("Employee No.") then begin
          Type := Type::Update;
          InitExistingEmployee;
        end else begin
          Type := Type::New;
          if "Employee No." <> xRec."Employee No." then begin
            NoSeriesMgt.TestManual(HRSetup."Employee Nos.");
            "No. Series" := '';
          end;
          InitNewEmployee;
          InsertDimensionValueRecord;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GetSetups;

        // START KVS001.stw
        case "Employee Type" of
          "Employee Type"::Internal:
            begin
        // STOP KVs001.stw
              if EmployeeLoc.Get("Employee No.") then begin
                Type := Type::Update;
                InitExistingEmployee;
              end else begin
                Type := Type::New;
                if "Employee No." <> xRec."Employee No." then begin
                  NoSeriesMgt.TestManual(HRSetup."Employee Nos.");
                  "No. Series" := '';
                end;
                InitNewEmployee;
                InsertDimensionValueRecord;
              end;
        // START KVS001.stw
            end;
          "Employee Type"::External:
            begin
              if ResourceLoc.Get("Employee No.") then begin
                InitExistingEmployee;
              end else begin
                Type := Type::New;
                CheckSAPInterfaceActive;
                if "Employee No." <> xRec."Employee No." then begin
                  NoSeriesMgt.TestManual(HRSetup."Employee Nos.");
                  "No. Series" := '';
                end;
                InitNewEmployee;
                InsertDimensionValueRecord;
              end;
            end;
          else begin
            FieldError("Employee Type");
          end;
        end;
        // STOP KVS001.stw
        */
        //end;

        //Unsupported feature: Code Modification on ""Create Resource"(Field 90).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "Create Resource" then begin
          "Resource No." := '';
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if "Create Resource" then begin
          //HIS240.DAKO++
          TestField("Employee Type","Employee Type"::Internal);
          //HIS240.DAKO--
          // START KVS001.stw
          // "Resource No." := '';
          "Resource No." := "Employee No.";
          // STOP KVS001.stw
        end;
        */
        //end;

        //Unsupported feature: Code Insertion on ""Vacation Expired Days"(Field 806)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        // HIS.DAKO++
        if "Vacation Expired Days" > 0 then
          "Vacation Expired Days" := "Vacation Expired Days" * (-1);
        // HIS.DAKO--
        */
        //end;
        field(50000; "HISCreate aWF Employee"; Boolean)
        {
            Caption = 'Create aWF Employee';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50001; "HISaWF Employee No."; Code[50])
        {
            Caption = 'aWF Employee No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "aWF - Employee";
        }
        field(50002; "HISCompany Location Code"; Code[20])
        {
            Caption = 'Company Location Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "HISCompany Location";
        }
        field(50010; "HISVendor Background Release"; Boolean)
        {
            Caption = 'Vendor Background Release';
            DataClassification = CustomerContent;
            Description = 'HIS011.DAKO';
        }
        field(50100; "HISEmployee Type"; Option)
        {
            Caption = 'Employee Type';
            DataClassification = CustomerContent;
            Description = 'HIS240.DAKO';
            OptionCaption = 'Internal,External';
            OptionMembers = Internal,External;
        }
        field(50110; "HISAdministration Project No."; Code[20])
        {
            Caption = 'Administration Project No.';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = Job."No.";

            trigger OnValidate()
            var
                rJob: Record Job;
                rRespCenter: Record "Responsibility Center";
                DimMgt: Codeunit DimensionManagement;
            begin
                // HIS.DAKO++
                if rJob.Get("HISAdministration Project No.") then
                    if rRespCenter.Get(rJob."KVSPSAResponsibility Center") then begin
                        DimMgt.ValidateDimValueCode(1, rRespCenter."Global Dimension 1 Code");
                        DimMgt.SaveDefaultDim(Database::"KVSPSAHR Cockpit", "Employee No.", 1, rRespCenter."Global Dimension 1 Code");
                        Rec.Modify();
                        //Rec.ValidateShortcutDimCode(1, rRespCenter."Global Dimension 1 Code");
                    end;
                // HIS.DAKO--
            end;
        }
        field(50111; "HISE-Mail Purchaser/Salespers."; Text[100])
        {
            Caption = 'E-Mail Purchaser/Salespers.';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "HISEffort Type";
        }
    }

    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetSetups;

    if "Employee No." = '' then begin
      // START PSA003.stw
      if Confirm(C_PSA_CreateUserQst,false) then begin
      // STOP PSA003.stw
        Type := Type::New;
        HRSetup.TestField("Employee Nos.");
        NoSeriesMgt.InitSeries(HRSetup."Employee Nos.",xRec."No. Series",0D,"Employee No.","No. Series");
        InitNewEmployee;
        InsertDimensionValueRecord;
      // START PSA003.stw
      end else begin
        Validate("Employee No.",ChooseEmployee);
      end;
      // STOP PSA003.stw
    end;

    "Record Creation Date" := Today;
    "Record Creation UserID" := UserId;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
      // START KVS001.stw
      if HideInsertConfirm then begin
        InsertWithoutConfirm;
      end else begin
        if "Employee Type" = "Employee Type"::Internal then begin  // HIS240.DAKO++
      // STOP KVS001.STW
          // START PSA003.stw
          if Confirm(C_PSA_CreateUserQst,false) then begin
          // STOP PSA003.stw
            Type := Type::New;
            // START KVS001.STW
            CheckSAPInterfaceActive;
            // STOP KVS001.STW
            HRSetup.TestField("Employee Nos.");
            NoSeriesMgt.InitSeries(HRSetup."Employee Nos.",xRec."No. Series",0D,"Employee No.","No. Series");
            InitNewEmployee;
            InsertDimensionValueRecord;
            // START KVS001.stw
            CheckSAPInterfaceActive;
            // STOP KVS001.stw
          // START PSA003.stw
          end else begin
            Validate("Employee No.",ChooseEmployee);
          end;
          // STOP PSA003.stw
      // START KVS001.stw
        end;
      end;
      // STOP KVS001.stw
    #17..20
    */
    //end;

    //Unsupported feature: Code Modification on "AssistEdit(PROCEDURE 5025850)".

    //procedure AssistEdit();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetSetups;
    with HRCockpitLoc do begin
      HRCockpitLoc := Rec;
      HRSetup.TestField("Employee Nos.");
      if NoSeriesMgt.SelectSeries(HRSetup."Employee Nos.",HRCockpitPar."No. Series","No. Series") then begin
        HRSetup.TestField("Employee Nos.");
        NoSeriesMgt.SetSeries("Employee No.");
        Rec := HRCockpitLoc;
        exit(true);
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
      // START KVS001.stw
      case "Employee Type" of
        "Employee Type"::Internal:
          begin
      // STOP KVS001.stw
            HRSetup.TestField("Employee Nos.");
            if NoSeriesMgt.SelectSeries(HRSetup."Employee Nos.",HRCockpitPar."No. Series","No. Series") then begin
              HRSetup.TestField("Employee Nos.");
              NoSeriesMgt.SetSeries("Employee No.");
              Rec := HRCockpitLoc;
              exit(true);
            end;
      // START KVS001.stw
          end;
        "Employee Type"::External:
          begin
            ResSetup.TestField("Resource Nos.");
            if NoSeriesMgt.SelectSeries(ResSetup."Resource Nos.",ResSetup."Resource Nos.","No. Series") then begin
              NoSeriesMgt.SetSeries("Employee No.");
              Rec := HRCockpitLoc;
              exit(true);
            end;
          end;
        else begin
          FieldError("Employee Type");
        end;
      end;
      // STOP KVS001.stw
    end;
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: SalesPurchPersLoc) (VariableCollection) on "InitExistingEmployee(PROCEDURE 5025857)".

    //Unsupported feature: Code Modification on "InitExistingEmployee(PROCEDURE 5025857)".

    //procedure InitExistingEmployee();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetSetups;

    if "Employee No." = '' then begin
      Error(C_PSA_EnterFieldErr,FieldCaption("Employee No."));
    end;

    if HRSetup."Dimension Integration" <> '' then begin
      CheckEmployeeDimension;
    end;

    OldRecLoc := Rec;
    Init;
    "Record Creation Date" := OldRecLoc."Record Creation Date";
    "Record Creation UserID" := OldRecLoc."Record Creation UserID";
    "Employee Creation Date" := OldRecLoc."Employee Creation Date";
    "Employee Creation UserID" := OldRecLoc."Employee Creation UserID";
    "Create Resource" := false;
    "Create SalesPerson" := false;

    EmployeeLoc.Get("Employee No.");
    Type := Type::Update;

    UserSetupLoc.Reset;
    UserSetupLoc.SetRange("Employee No.","Employee No.");
    if UserSetupLoc.Count <> 1 then begin
      Error(C_PSA_UserSetupNotUniqueErr,UserSetupLoc.Count);
    end;
    UserSetupLoc.FindFirst;
    "User ID" := UserSetupLoc."User ID";
    //start psa012.mr
    UserLoc.SetRange("User Name","User ID");
    if UserLoc.FindFirst then begin
      "Authentication Email O365" := UserLoc."Authentication Email";
    end;
    //stop psa012.mr

    // Which Master Data Records exist?
    // Resource
    if EmployeeLoc."Resource No." <> '' then begin
      ResourceLoc.Get(EmployeeLoc."Resource No.");
      "Resource No." := ResourceLoc."No.";
    end else begin
      ResourceLoc.Init;
      "Resource No." := '';
    end;

    // Salesperson
    "Salesperson Code" := UserSetupLoc."Salespers./Purch. Code";
    if "Salesperson Code" = '' then begin
      "Salesperson Code" := EmployeeLoc."Salespers./Purch. Code";
    end;

    if (ResourceLoc."No." <> '') and
       (UserSetupLoc."Resource No." <> ResourceLoc."No.")
    then begin
      Error(C_PSA_UserSetupResNotConsistentErr,UserSetupLoc."Resource No.");
    end;

    FillFieldsFromEmployee;
    FillFieldsFromResource(ResourceLoc);

    "Last Collect User" := UserId;
    "Last Collect Date" := Today;

    CopyDefaultDim(DATABASE::Employee,"Employee No.",DATABASE::"HR Cockpit","Employee No.");

    "Project Manager" := ExistsJobJnlBatch;

    // START PSA026.stw
    OnInitExistingEmployee(Rec,CreateHRSetup);
    // STOP PSA026.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..19
    // HIS240.DAKO++
    "Employee Type" := OldRecLoc."Employee Type";

    if "Employee Type" = "Employee Type"::Internal then begin
    //HIS240.DAKO--
      EmployeeLoc.Get("Employee No.");
      Type := Type::Update;
    //HIS240.DAKO++
    // HIS.DAKO++
      if ResourceLoc.Get("Employee No.") then begin
        "Resource No." := ResourceLoc."No.";
    // HIS.DAKO--
        if "Vendor No." = '' then
          Validate("Vendor No.", ResourceLoc."Vendor No.");
      // HIS.DAKO++
      end else begin
        if ResourceLoc.Get(EmployeeLoc."Resource No.") then
          "Resource No." := EmployeeLoc."Resource No.";
        if "Vendor No." = '' then
          Validate("Vendor No.", ResourceLoc."Vendor No.");
      end;
      // HIS.DAKO--
    end else begin
      ResourceLoc.Get("Employee No.");
      "Resource No." := ResourceLoc."No.";
      if ResourceLoc."Vendor No." <> '' then
        Validate("Vendor No.",ResourceLoc."Vendor No.");
      if "Vendor No." <> '' then
        Type := Type::Update;
    end;
    // HIS240.DAKO--

    UserSetupLoc.Reset;
    // HIS240.DAKO++
    case "Employee Type" of
      "Employee Type"::Internal:
        begin
    // HIS240.DAKO--
          UserSetupLoc.SetRange("Employee No.","Employee No.");
    // HIS240.DAKO++
        end;
      "Employee Type"::External:
        begin
          UserSetupLoc.SetRange("Resource No.","Employee No.");
        end;
      else begin
        FieldError("Employee Type");
      end;
    end;
    // HIS240.DAKO--
    #25..38
    {
    // HIS240.DAKO++
    CASE "Employee Type" OF
      "Employee Type"::Internal:
        BEGIN
    // HIS240.DAKO--
          IF EmployeeLoc."Resource No." <> '' THEN BEGIN
            ResourceLoc.GET(EmployeeLoc."Resource No.");
            "Resource No." := ResourceLoc."No.";
          END ELSE BEGIN
            ResourceLoc.INIT;
            "Resource No." := '';
          END;
    // HIS240.DAKO++
        END;
      "Employee Type"::External:
        BEGIN
          ResourceLoc.GET("Employee No.");
          "Resource No." := ResourceLoc."No.";
        END;
      ELSE BEGIN
        FIELDERROR("Employee Type");
      END;
    END;
    // HIS240.DAKO--
    }
    // Salesperson
    "Salesperson Code" := UserSetupLoc."Salespers./Purch. Code";
    // HIS.DAKO++
    if SalesPurchPersLoc.Get("Salesperson Code") then
      "E-Mail Purchaser/Salespers." := SalesPurchPersLoc."E-Mail";
    // HIS240.DAKO++
    if "Employee Type" = "Employee Type"::Internal then
    // HIS240.DAKO
      if "Salesperson Code" = '' then begin
        "Salesperson Code" := EmployeeLoc."Salespers./Purch. Code";
      end;
    #52..58
    // HIS240.DAKO++
    if "Employee Type" = "Employee Type"::Internal then
    // HIS240.DAKO--
      FillFieldsFromEmployee;
    #60..64
    // HIS240.DAKO++
    if "Employee Type" = "Employee Type"::Internal then
    // HIS240.DAKO
      CopyDefaultDim(DATABASE::Employee,"Employee No.",DATABASE::"HR Cockpit","Employee No.")
    // HIS240.DAKO++
    else
      CopyDefaultDim(DATABASE::Resource,"Resource No.",DATABASE::"HR Cockpit","Employee No.");
    // HIS240.DAKO
    #66..71
    */
    //end;

    //Unsupported feature: Code Modification on "CheckEmptyField(PROCEDURE 5025872)".

    //procedure CheckEmptyField();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if not (ContentPar in ['','0']) then begin
      exit;
    end;

    if not Confirm(StrSubstNo(C_PSA_FieldEmptyQst,FieldCaptionPar),false) then begin
      Error(C_PSA_CancellationErr);
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    // START KVS001.stw
    if not HideInsertConfirm then begin
    // STOP KVS001.stw
      if not Confirm(StrSubstNo(C_PSA_FieldEmptyQst,FieldCaptionPar),false) then begin
        Error(C_PSA_CancellationErr);
      end;
    // START KVS001.stw
    end;
    // STOP KVS001.stw
    */
    //end;

    //Unsupported feature: Code Modification on "CheckNecessaryFields(PROCEDURE 5025873)".

    //procedure CheckNecessaryFields();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    OnBeforeCheckNecessaryFields(Rec,HandledLoc);
    if HandledLoc then begin
      OnCheckNecessaryFields(Rec);
      exit;
    end;

    // Register 1 General
    TestField("Employee No.");
    TestField("User ID");
    TestField(Abbreviation);
    TestField(Sex);
    TestField("First Name");
    TestField("Last Name");
    TestField(Address);
    TestField("Post Code");
    TestField(City);

    // Register 2 Communication
    TestField("Phone No. Business");
    CheckEmptyField(Format("Phone No. Privat"),FieldCaption("Phone No. Privat"));
    CheckEmptyField(Format("Mobile Phone No."),FieldCaption("Mobile Phone No."));
    TestField("E-Mail Business");
    CheckEmptyField(Format("E-Mail Privat"),FieldCaption("E-Mail Privat"));

    // Register 3 Employee
    CheckEmptyField(Format("Job Title"),FieldCaption("Job Title"));
    TestField("Employment Date");

    // Register 4 Administration

    // Register 5 Resource
    //start psa028.mr
    if CreateHRSetup."Res. Prices Mandatory" then begin
      TestField("Direct Unit Cost");
      TestField("Unit Price");
    end;
    //stop psa028.mr
    TestField("Gen. Prod. Posting Group");

    // START PSA021.stw
    if "Create Capacity" then begin
      TestField("Working Hour Template");
      TestField("Base Calendar Code");
      TestField("Starting Date Capacity");
      TestField("Ending Date Capacity");
    end;
    // STOP PSA021.stw

    // START PSA026.stw
    OnCheckNecessaryFields(Rec);
    // STOP PSA026.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..8
    // HIS240.DAKO++
    if "Employee Type" = "Employee Type"::Internal then
    // HIS240.DAKO--
      TestField("User ID");
    TestField(Abbreviation);
    // HIS240.DAKO++
    if "Employee Type" = "Employee Type"::Internal then
    // HIS240.DAKO--
      TestField(Sex);
    #12..19
    // Entfernt aus Datenschutzgründen
    // HIS240.DAKO++
    //IF "Employee Type" = "Employee Type"::Internal THEN BEGIN
    // HIS240.DAKO--
    //  CheckEmptyField(FORMAT("Phone No. Privat"),FIELDCAPTION("Phone No. Privat"));
    // HIS240.DAKO++
    //END;
    // HIS240.DAKO--
    CheckEmptyField(Format("Mobile Phone No."),FieldCaption("Mobile Phone No."));
    TestField("E-Mail Business");
    // HIS240.DAKO++
    //IF "Employee Type" = "Employee Type"::Internal THEN BEGIN
    // HIS240.DAKO--
    //  CheckEmptyField(FORMAT("E-Mail Privat"),FIELDCAPTION("E-Mail Privat"));
    // HIS240.DAKO++
    //END;
    // HIS240.DAKO--

    // Register 3 Employee
    // HIS240.DAKO++
    if "Employee Type" = "Employee Type"::Internal then begin
    // HIS240.DAKO--
      CheckEmptyField(Format("Job Title"),FieldCaption("Job Title"));
      TestField("Employment Date");
    // HIS240.DAKO++
    end;
    // HIS240.DAKO--
    #29..51
    */
    //end;

    //Unsupported feature: Code Modification on "UpsertTables(PROCEDURE 5025879)".

    //procedure UpsertTables();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetSetups;

    // START PSA033.stw
    #4..8
    if Type = Type::New then begin
      CheckExistingEmployee;
    end else begin
      if not Confirm(StrSubstNo(C_PSA_StartUpdateQst),false) then begin
        Error(C_PSA_CancellationErr);
      end;
      Clear(ShowWarningArr);
    end;

    UpsertSalesPerson;
    UpsertResource;
    UpsertEmployee(EmployeeLoc);
    UpsertUserSetup;

    UpsertJobTimeJnlBatch;
    UpsertJobJnlBatch;

    // START PSA026.stw
    OnUpsertData(Rec,EmployeeLoc);
    // STOP PSA026.stw

    if Type = Type::New then begin
      "Employee Creation Date" := Today;
      "Employee Creation UserID" := UserId;
    #33..59
      OnAfterCreatedButNotDeletedRecords(Rec);
      // STOP PSA026.stw
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..11
      // START KVS001.stw
      if not HideInsertConfirm then begin
      // STOP KVS001.stw
        if not Confirm(StrSubstNo(C_PSA_StartUpdateQst),false) then begin
          Error(C_PSA_CancellationErr);
        end;
      // START KVS001.stw
      end;
      // STOP KVS001.stw
    #15..19
    // HIS240.DAKO++
    if "Employee Type" = "Employee Type"::Internal then
    // HIS240.DAKO--
      UpsertEmployee(EmployeeLoc);
    #21..28
    //UpsertResource;  // HIS.DAKO Moved
    #30..62
    */
    //end;

    //Unsupported feature: Code Modification on "HandleConfirm(PROCEDURE 5025853)".

    //procedure HandleConfirm();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // START PSA031.stw
    OnBeforeHandleConfirm(Rec,ConfirmedLoc,HandledLoc);
    if HandledLoc then begin
      exit(ConfirmedLoc);
    end;

    exit(Confirm(C_PSA_DeleteRecordSuccessQst,false,"Employee No.",GetFullName(0)));
    // STOP PSA031.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..6
    // START KVS001.stw
    if HideInsertConfirm then begin
      exit(true);
    end;
    //Stop KVS008.LUDU

    exit(Confirm(C_PSA_DeleteRecordSuccessQst,false,"Employee No.",GetFullName(0)));
    // STOP PSA031.stw
    */
    //end;

    //Unsupported feature: Code Modification on "UpsertResource(PROCEDURE 5025889)".

    //procedure UpsertResource();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if Type = Type::New then begin
      if not "Create Resource" and ("Resource No." = '') then begin
        exit;
    #4..14
      ResSetup.TestField("Resource Nos.");
      ResSetup.TestField("Resources Base Unit of Measure");

      if "Resource No." = '' then begin
        NoSeriesMgt.InitSeries(ResSetup."Resource Nos.",ResourceLoc."No. Series",0D,"Resource No.",ResourceLoc."No. Series");
      end;
      if "Create Resource" then begin
        ResourceLoc.Init;
        ResourceLoc."No." := "Resource No.";
        ResourceLoc.Insert(true);  // incl. Base UnitofMeasure
      end else begin
        ResourceLoc.Get("Resource No.");
      end;
    #28..48
    ResourceLoc.Validate("Product Comm. Grp. Code","Product Commission Code");
    ResourceLoc.Validate("Working Hour Template","Working Hour Template");
    ResourceLoc.Validate("Social Security No.","Social Security No.");
    ResourceLoc."Price/Profit Calculation" := ResourceLoc."Price/Profit Calculation"::"Profit=Price-Cost";
    ResourceLoc.Validate("Direct Unit Cost","Direct Unit Cost");
    ResourceLoc.Validate("Unit Price","Unit Price");
    ResourceLoc.Validate("Gen. Prod. Posting Group","Gen. Prod. Posting Group");
    ResourceLoc.Validate("Use Time Sheet",not Blocked);
    ResourceLoc.Blocked := Blocked;
    // START PSA025.stw
    #59..70
    // START PSA021.stw
    CreateCapacityEntry;
    // STOP PSA021.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..17
      // START KVS001.stw
      // HIS240.DAKO++
      if CreateHRSetup."Use No. from Employee/Res." or
         ("Employee Type" = "Employee Type"::External)
      then begin
      // HIS240.DAKO--
        "Resource No." := "Employee No.";
      end else begin
      // STOP KVS001.stw
        if "Resource No." = '' then begin
          NoSeriesMgt.InitSeries(ResSetup."Resource Nos.",ResourceLoc."No. Series",0D,"Resource No.",ResourceLoc."No. Series");
        end;
      // START KVS001.stw
      end;
      // STOP KVS001.stw
    #21..23
        // HIS240.DAKO++
        if "Employee Type" = "Employee Type"::External then
          ResourceLoc.Type := ResourceLoc.Type::Extern;
        // HIS240.DAKO--
        ResourceLoc.Insert(true);  // incl. Base UnitofMeasure
        "Resource No." := ResourceLoc."No.";  // HIS.DAKO++
    #25..51
    // START KVS001.stw
    ResourceLoc.Validate("Gen. Prod. Posting Group","Gen. Prod. Posting Group");
    // STOP KVS001.stw
    #52..54
    // START KVS001.stw
    // Moved position
    // ResourceLoc.VALIDATE("Gen. Prod. Posting Group","Gen. Prod. Posting Group");
    // STOP KVS001.stw
    #56..73
    */
    //end;

    local procedure _KVSF_()
    begin
    end;

    local procedure HideInsertConfirm(): Boolean
    var
        SAPSingleInstaceMgtLoc: Codeunit "HISSAP Single Instance Mgt";
    begin
        // Start KVS008.LUDU
        exit(SAPSingleInstaceMgtLoc.GetHideHRCockpitInsertConfirm());
        // Stop KVS008.LUDU
    end;

    // local procedure InsertWithoutConfirm()
    // begin
    //     // Start KVS008.LUDU
    //     HRSetup.TestField("Employee Nos.");
    //     NoSeriesMgt.InitSeries(HRSetup."Employee Nos.", xRec."No. Series", 0D, "Employee No.", "No. Series");
    //     InitNewEmployee;
    //     InsertDimensionValueRecord;
    //     // Stop KVS008.LUDU
    // end;

    local procedure CheckSAPInterfaceActive(): Boolean
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
    begin
        // Start KVS008.LUDU
        if not HideInsertConfirm() then begin
            SAPInterfaceSetupLoc.Get();
            if SAPInterfaceSetupLoc."SAP Interface active" then
                Error(C_KVS_NotAllowedToInsertRec);
        end;
        // Stop KVS008.LUDU
    end;

    internal procedure HISAssistEdit(HRCockpit: Record "KVSPSAHR Cockpit"): Boolean
    var
        HRCockpit2: Record "KVSPSAHR Cockpit";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        HRCockpit2 := Rec;
        HumanResourcesSetup.TestField("Employee Nos.");
        if NoSeriesManagement.SelectSeries(HumanResourcesSetup."Employee Nos.", HRCockpit."No. Series", HRCockpit2."No. Series") then begin
            HumanResourcesSetup.TestField("Employee Nos.");
            NoSeriesManagement.SetSeries(HRCockpit2."Employee No.");
            Rec := HRCockpit2;
            exit(true);
        end;
    end;

    var
        C_KVS_NotAllowedToInsertRec: Label 'You cannot insert records because the SAP interface is active.';
}
