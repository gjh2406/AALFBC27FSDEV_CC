
tableextension 50101 JobHeader extends Job
{
    DrillDownPageId = "AALFNGProjekte";

    fields
    {
        modify ("No.")
        {
            trigger OnAfterValidate()
            var
                //_job : Record Job;
            begin
                //_job.get("No.");
                Rec.AALFProjektNr := rec."No.";
            end;
        }

        modify (Description)
        {
            trigger OnAfterValidate()
           
            begin
                Rec.AALFProjektNr := rec."No.";
                SetPrNr.SPN(Rec."No.");
            end;
        }

        field(50501; AALFProjektNr; Code[20])
        {
            Caption = 'AALFProjektNr';
            DataClassification = ToBeClassified;
             trigger OnValidate()
            begin
                //AALFProjektNr := rec."No.";
            end;
        }

       // Hier die Definietion zur Anzeige bei Kunden
        field(50103; "Anzahl KundenProjekte"; Integer)
        {
            CalcFormula = Count("Job"
                            where("Bill-to Customer No." = field("Bill-to Customer No.")));
            FieldClass = FlowField;
        }
        // Hier die Anzahl der AN, AB, LS, FA
        field(50104; "Anzahl KundenAngebote"; Integer)
        {
            CalcFormula = Count("Sales Header"
                            where("Document Type" = const(Quote), "Sell-to Customer No." = field("Bill-to Customer No."), "AALFProjektNr" = field("No.")));
            FieldClass = FlowField;
        }
        field(50105; "Anzahl KundenAuftrag"; Integer)
        {
            CalcFormula = Count("Sales Header"
                            where("Document Type" = const(Order), "Sell-to Customer No." = field("Bill-to Customer No."), "AALFProjektNr" = field("No.")));
            FieldClass = FlowField;
        }
        field(50106; "Anzahl KundenLFLeistung"; Integer)
        {
            CalcFormula = Count("Sales Header"
                            where("Document Type" = const(LFLeistung), "Sell-to Customer No." = field("Bill-to Customer No."), "AALFProjektNr" = field("No.")));
            FieldClass = FlowField;
        }
        field(50107; "Anzahl KundenRechnung"; Integer)
        {
            CalcFormula = Count("Sales Header"
                            where("Document Type" = const(Invoice), "Sell-to Customer No." = field("Bill-to Customer No."), "AALFProjektNr" = field("No.")));
            FieldClass = FlowField;
        }
        field(50108; "AALFLastDateModified"; Date)
        {

        }
 
    }

    keys
    {
        
        key(AALFLastDateModified; AALFLastDateModified)
        {
        }

    }

    var
        SetPrNr: Codeunit SetGetPrNr;

     local procedure GetFilterCustNo(): Code[20]
    begin
        if GetFilter("Sell-to Customer No.") <> '' then
            if GetRangeMin("Sell-to Customer No.") = GetRangeMax("Sell-to Customer No.") then
                exit(GetRangeMax("Sell-to Customer No."));
    end;

    procedure SetCustomerFromFilter()
    begin
        if GetFilterCustNo() <> '' then
            Validate("Sell-to Customer No.", GetFilterCustNo());
    end;

}

tableextension 50105 JobTask extends "Job Task"
{
    fields
    {
        field(50101; "AALFBudget"; Decimal)
            {

             CalcFormula = sum("Sales Line".Amount where("Job No." = field("Job No."),
                                                        "Job Task No." = field("Job Task No."),
                                                        "Document Type" = const(Order)));                                  
                                                                           // Type = const(SItem)));
            Caption = 'Budget (Total Costs)';
            //Editable = false;
            FieldClass = FlowField;
            }

        field(50102; "AALFVerbrauch"; Decimal)
            {

             CalcFormula = sum("Sales Line".Amount where("Job No." = field("Job No."),
                                                        "Job Task No." = field("Job Task No."),
                                                        "Document Type" = const(LFLeistung)));                                  
                                                                           // Type = const(SItem)));
            Caption = 'Budget (Total Verbraucht)';
            //Editable = false;
            FieldClass = FlowField;
            }

        field(50103; "AALFFakturiert"; Decimal)
            {
             CalcFormula = sum("Sales Line".Amount where("Job No." = field("Job No."),
                                                        "Job Task No." = field("Job Task No."),
                                                        "Document Type" = const(Invoice)));                                  
                                                                           // Type = const(SItem)));
            Caption = 'Budget (Total Fakturiert)';
            //Editable = false;
            FieldClass = FlowField;
            }
    }

    var 
        JobTaskNumber: Code[20];

}

pageextension 50105 JobTaskLineSubform extends "Job Task Lines Subform"
{

  layout
    {
        modify("Job Task Type")
        {
          Editable = false;
        }
        modify("Start Date")
        {
          Visible = false;
        }
        modify("End Date")
        {
          Visible = false;
        }
       modify("Schedule (Total Cost)")
        {
          Visible = false;
        }
       modify("Schedule (Total Price)")
        {
          Visible = false;
        }
       modify("Usage (Total Cost)")
        {
          Visible = false;
        }
       modify("Contract (Total Price)")
        {
          Visible = false;
        }
       modify("Contract (Invoiced Price)")
        {
          Visible = false;
        }


        addafter("Schedule (Total Cost)")
        {
            field(AALFBudget; Rec.AALFBudget)
            {
                Caption = 'AALF-Budget';
                ApplicationArea = All;
                Editable = false;
            }
         field(AALFVerbrauch; Rec.AALFVerbrauch)
            {
                Caption = 'AALF-Verbrauch';
                ApplicationArea = All;
                Editable = false;
            }
         field(AALFFakturiert; Rec.AALFFakturiert)
            {
                Caption = 'AALF-Fakturiert';
                ApplicationArea = All;
                Editable = false;
            }

        }

    }

}
