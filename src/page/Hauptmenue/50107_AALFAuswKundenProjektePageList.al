page 50107 AuswKundeProjekte
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'AALF-Projekte';
    PageType = ListPart;
    SourceTable = Job;
    CardPageId = AALFNGProjekteCard;
    Editable = false;
    RefreshOnActivate = true;
    SourceTableView = sorting (AALFLastDateModified) order (descending) where("Status" = const(Open));
    //QueryCategory = 'Customer List';
    //AnalysisModeEnabled = true;
    

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Projekt';
                }
                field("Sell-to Name"; Rec."Bill-to Name")
                {
                    Caption = 'Kunde';
                }
                field("Status"; Rec.Status)
                {
                    Caption = 'Status';
                }
                field("Datum"; rec.AALFLastDateModified)
                {
                    Caption = 'Datum letzte Änderung';
                    Editable = false;
                    
                }
                field("LeBewTg"; "_LeBewTg")
                {
                    Caption = 'Letztze Bewegung/Tage';
                    // fieldclass =
                    //editable = false;
                    //CalcFormula = Count("Sales Header"
                            //where("Document Type" = const(Invoice), "Sell-to Customer No." = field("Bill-to Customer No."), "AALFProjektNr" = field("No.")));
                    Editable = false;
                    DecimalPlaces = 0 : 0;
                    
                }
                field("Anzahl AN"; Rec."Anzahl KundenAngebote")
                {
                    Caption = 'Anzahl AN';
                }
                field("Anzahl AB"; Rec."Anzahl KundenAuftrag")
                {
                    Caption = 'Anzahl AB';
                }  
                field("Anzahl LF"; Rec."Anzahl KundenLFLeistung")
                {
                    Caption = 'Anzahl LF';
                }  
                field("Anzahl FA"; Rec."Anzahl KundenRechnung")
                {
                    Caption = 'Anzahl FA';
                }                
            }
        }
    }
    actions
    {
        area(Processing)
        {
           action("OpenCard")
            {
                Caption = 'OpenCard';
                ApplicationArea = All;
                Image = NewToDo;
                scope = Repeater;
                ShortcutKey = 'Return';
                RunObject = page "AALFNGProjekteCard";
                RunPageLink = "No." = FIELD("No.");
                RunPageMode = View;
            }

            // action("AALFShowFilter")
            // {
            //     Caption = 'AALF: Filter Kunde Projekte ...';
            //     ApplicationArea = All;
            //     Image = Filter;
            //     //ShowFilter = false;
            // }
        }
    }    

    // views
    // {
    //     view(KundeProjekte)
    //         {
    //             Caption = 'AALF: Suche Kunde Projekte ...';
    //             Filters = where("Sell-to Customer Name" = filter ('*'), "Description" = filter('*'));
    //         }
    // }

    trigger OnAfterGetRecord()
    var
        DiffTage: Duration;
        InputString: Text[1024];
        StringList: List of [Text];
        _AALFLastDateModified: Date;
    begin

        if rec.AALFLastDateModified = 0D then begin
               _AALFLastDateModified := Today();
                DiffTage := Today() - Today();
        end else begin
            _AALFLastDateModified := rec.AALFLastDateModified;
            DiffTage := Today() - rec.AALFLastDateModified;
        end;

        //DiffTage:= Today() - rec.AALFLastDateModified;
        //Message(Format(DiffTage));
        InputString := Format(DiffTage);
        StringList := InputString.Split(' ');
        _LwBewTgTxt := StringList.Get(1);

        //_LeBewTg := difftage / 86400000;
        _LeBewTg := difftage / 1;
        //evaluate(_LeBewTg,_LwBewTgTxt);

    end;

var
    _LeBewTg: Decimal;
    _LwBewTgTxt: Text;

}
