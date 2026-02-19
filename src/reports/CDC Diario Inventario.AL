// using Microsoft.Inventory.Ledger;
report 50608 "CDC Diario Inventario"
{
    //LS-03.AD++
    ApplicationArea = All;
    Caption = 'CDC Diario Inventario';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layouts/CDCDiarioInventario.rdlc';
    AdditionalSearchTerms = 'motivo, contable, cdc, diario, inventario';

    dataset
    {
        dataitem("Value Entry"; "Value Entry")
        {
            DataItemTableView = SORTING("Posting Date", "Document No.", "Item No.");
            RequestFilterFields = "Posting Date", "Location Code", "Reason Code", "Document No.";
            column(COMPANYNAME; CompanyName)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(GETFILTERS; GetFilters)
            {
            }
            column(Posting_Date; "Posting Date")
            {
            }
            // Tipo de Movimiento
            column(Item_Ledger_Entry_Type; "Item Ledger Entry Type")
            {
            }
            column(Document_No; "Document No.")
            {
            }

            column(Item_No; "Item No.")
            {
            }
            column(Description; Description)
            {
            }
            column(Reason_Code; "Reason Code")
            {
            }
            //Usuario que ejecuta la acción
            column(User_ID; "User ID")
            {
            }
            //No Movimiento
            column(Item_Ledger_Entry_No_; "Item Ledger Entry No.")
            {
            }
            //Cantidad
            column(Item_Ledger_Entry_Quantity; "Item Ledger Entry Quantity")
            {
            }
            column(Location_Code; "Location Code")
            {
            }

            dataitem(Item_Ledger_Entry; "Item Ledger Entry")
            {
                DataItemLink = "Entry No." = field("Item Ledger Entry No."), "Item No." = field("Item No.");
                column(Unit_of_Measure_Code;"Unit of Measure Code")
                {
                }
            }
        }
    }
}