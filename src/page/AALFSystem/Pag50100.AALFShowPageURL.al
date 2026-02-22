// namespace AALFBC.AALFBC;

// page 50149 AALFShowPageURL
// {
//     Extensible = false;
//     ApplicationArea = All;
//     Caption = 'AALFShowPageURL';
//     PageType = Card;
//     Editable = false;
    
//     layout
//     {
//         area(content)
//         {
//             group(General)
//             {
//                 ShowCaption = false;
//             }
//             usercontrol(WebPageViewer; "Microsoft.Dynamics.Nav.Client.WebPageViewer")
//             {
//                 ApplicationArea = All;

//                 trigger ControlAddInReady(callbackUrl: Text)
//                 begin
//                     CurrPage.WebPageViewer.Navigate(URL);
//                 end;

//                 trigger Callback(data: Text)
//                 begin
//                     CurrPage.Close();
//                 end;
//             }
//         }
//     }
//     var
//     URL: Text;

//     procedure SetURL(NavigateToURL: Text)
//     begin
//         URL := NavigateToURL;
//     end;
// }
