*&---------------------------------------------------------------------*
*& Include          ZORDER_TRACK_F01
*&---------------------------------------------------------------------*
FORM get_delivery_details.

  DATA: lv_order_qty TYPE vbap-kwmeng,
        lv_del_qty   TYPE lips-lfimg.

  CLEAR: gv_kunnr,
         gv_kwmeng,
 gv_order_qty,
 gv_order_qty_TXT,
         gv_delivery,
         gv_del_date,
         gv_del_qty,
         gv_pending_qty,
        gv_del_qty_txt,
         gv_pending_qty_txt,
         gv_del_status,
         lv_order_qty,
         lv_del_qty.

  "Get Customer Number
  SELECT SINGLE kunnr
    FROM vbak
    INTO @gv_kunnr
    WHERE vbeln = @gv_vbeln.

  IF sy-subrc <> 0.
    gv_del_status = 'Invalid Order'.
    RETURN.
  ENDIF.

  "Get Total Order Quantity
  SELECT SUM( kwmeng )
    FROM vbap
    INTO @lv_order_qty
    WHERE vbeln = @gv_vbeln.

  gv_kwmeng = lv_order_qty.
  gv_order_qty = lv_order_qty.

  WRITE  lv_order_qty TO  gv_order_qty_txt.
  "MESSAGE |gv_kwmeng: { gv_kwmeng }| TYPE 'I'.

  "Temporary Testing Message
  "MESSAGE |Order Quantity: { lv_order_qty }| TYPE 'I'.

  "Get Requested Delivery Date
  SELECT MIN( edatu )
    FROM vbep
    INTO @gv_del_date
    WHERE vbeln = @gv_vbeln.

  "Get Delivery Details
  SELECT SINGLE lips~vbeln
    FROM lips
    INNER JOIN likp
      ON likp~vbeln = lips~vbeln
    INTO @gv_delivery
    WHERE lips~vgbel = @gv_vbeln.

  IF sy-subrc = 0.

    SELECT SUM( lfimg )
      FROM lips
      INTO @lv_del_qty
      WHERE vgbel = @gv_vbeln.

    gv_del_qty = lv_del_qty.

  ELSE.

    CLEAR: gv_delivery,
           gv_del_qty.

  ENDIF.
  WRITE lv_del_qty TO gv_del_qty_txt.

  "Calculate Pending Quantity
  gv_pending_qty = lv_order_qty - lv_del_qty.
  WRITE gv_pending_qty TO gv_pending_qty_txt.

  "Delivery Status
  IF lv_del_qty = 0.
    gv_del_status = 'Not Delivered'.
  ELSEIF lv_del_qty < lv_order_qty.
    gv_del_status = 'Partial'.
  ELSE.
    gv_del_status = 'Delivered'.
  ENDIF.

ENDFORM.

FORM display_alv.

  IF go_container IS INITIAL.

    CREATE OBJECT go_container
      EXPORTING
        container_name = 'CC_ALV'.

    CREATE OBJECT go_alv
      EXPORTING
        i_parent = go_container.

  ENDIF.

  CLEAR gt_report.

IF gv_vbeln IS INITIAL.

  SELECT *
    FROM zsd_track_log
    INTO CORRESPONDING FIELDS OF TABLE @gt_report.

ELSE.

  SELECT *
    FROM zsd_track_log
    INTO CORRESPONDING FIELDS OF TABLE @gt_report
    WHERE vbeln = @gv_vbeln.

ENDIF.

  IF gv_alv_initialized IS INITIAL.

    CALL METHOD go_alv->set_table_for_first_display
      EXPORTING
        i_structure_name = 'ZSD_TRACK_LOG'
      CHANGING
        it_outtab = gt_report.

    gv_alv_initialized = 'X'.

  ELSE.

    CALL METHOD go_alv->refresh_table_display.

  ENDIF.

ENDFORM.
