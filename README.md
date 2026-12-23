**// SAP Sales Order & Delivery Tracking System //**

**Project Overview**

The SAP Sales Order & Delivery Tracking System is an SAP ABAP-based project developed using Module Pool Programming and ALV Grid Report in SAP S/4HANA.

The main purpose of this project is to search sales orders, display order details, track delivery information, and maintain tracking status and remarks using a custom SAP table.

**Technologies Used**

- SAP ABAP
- SAP S/4HANA
- Module Pool Programming
- ALV Grid Display
- Data Dictionary (DDIC)
- Open SQL
- Standard SAP Tables
- Custom Table

Standard SAP Tables Used

Table| Description
VBAK| Sales Order Header Data
VBAP| Sales Order Item Data
KNA1| Customer Master Data
VBEP| Sales Order Schedule Line Data
LIKP| Delivery Header Data
LIPS| Delivery Item Data
MARA| Material Master Data
MAKT| Material Description

**Custom Table**

ZSD_TRACK_LOG

**Used to store sales order tracking information, including:**

- Tracking ID
- Sales Order Number
- Customer Number
- Tracking Status
- Remarks
- Created Date
- Created By

**Project Features**

1. Main Menu – Provides navigation to different project functions.
2. Sales Order Search – Searches sales orders and displays customer information.
3. Order Details – Displays sales order item and material details.
4. Delivery Tracking – Displays order quantity, delivered quantity, pending quantity, requested delivery date, and delivery status.
5. ALV Report – Displays tracking records in ALV Grid format.
6. Search and Refresh – Filters tracking records by sales order number and refreshes the ALV display.

**Transaction Code**

"ZSD_ORDER_TRACK"

**Project Structure**

SAP-Sales-Order-Delivery-Tracking-System
│
├── 01_Source_Code
│   ├── ZSD_ORDER_TRACKING.abap
│   ├── ZORDER_TRACK_TOP.abap
│   ├── ZORDER_TRACK_O01.abap
│   ├── ZORDER_TRACK_I01.abap
│   └── ZORDER_TRACK_F01.abap
│
├── 02_Screen_Screenshots
│
├── 03_Database_Backup
│
├── 04_Testing_Evidence
│
└── 05_Project_Documentation

**Learning Outcomes**

- Practical experience with Module Pool Programming.
- Working with standard and custom SAP tables.
- Implementing PBO and PAI modules.
- Using Open SQL statements.
- Displaying data using ALV Grid.
- Implementing screen navigation and user commands.

**Developed By**

Nandini Namdev Borade.

SAP ABAP Developer | SAP S/4HANA
