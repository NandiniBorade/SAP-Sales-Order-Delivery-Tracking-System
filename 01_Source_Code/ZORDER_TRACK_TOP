*&---------------------------------------------------------------------*
*& Include          ZORDER_TRACK_TOP
*&---------------------------------------------------------------------*
DATA : gv_ok_code TYPE sy-ucomm,
       gv_save_ok TYPE sy-ucomm.

DATA : gs_track TYPE zsd_track_log,
       gt_track TYPE STANDARD TABLE OF zsd_track_log.

DATA : gv_vbeln     TYPE vbak-vbeln,
       gv_erdat     TYPE vbak-erdat,
       gv_auart     TYPE vbak-auart,
       gv_kunnr     TYPE vbak-kunnr,
       gv_cust_name TYPE kna1-name1.

DATA : gv_posnr        TYPE vbap-posnr,
       gv_posnr_txt    TYPE char6,
       gv_item_qty_txt TYPE char20,
       gv_matnr        TYPE vbap-matnr,
       gv_kwmeng       TYPE vbap-kwmeng,
       gv_order_qty    TYPE vbap-kwmeng,
       gv_vrkme        TYPE vbap-vrkme.

DATA : gv_delivery        TYPE likp-vbeln,
       gv_del_date        TYPE likp-erdat,
       gv_del_qty         TYPE lips-lfimg,
       gv_pending_qty     TYPE vbap-kwmeng,
       gv_del_status      TYPE char20,
       gv_order_qty_txt   TYPE char20,
       gv_del_qty_txt     TYPE char20,
       gv_pending_qty_txt TYPE char20.

DATA: gt_fieldcat TYPE lvc_t_fcat,
      gs_fieldcat TYPE lvc_s_fcat.

DATA: go_container TYPE REF TO cl_gui_custom_container,
      go_alv       TYPE REF TO cl_gui_alv_grid.

DATA: gt_report TYPE STANDARD TABLE OF zsd_track_log.

DATA : gv_alv_initialized TYPE char1.
