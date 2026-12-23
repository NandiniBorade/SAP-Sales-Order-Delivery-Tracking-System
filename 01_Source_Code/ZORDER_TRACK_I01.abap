*&---------------------------------------------------------------------*
*& Include          ZORDER_TRACK_I01
*&---------------------------------------------------------------------*
MODULE user_command_0100 INPUT.

  CASE sy-ucomm.

    WHEN 'ORDER'.
      CALL SCREEN 0200.

    WHEN 'DETAIL'.
      CALL SCREEN 0200.

    WHEN 'DELIVERY'.
      CALL SCREEN 0400.

    WHEN 'REPORT'.
      CALL SCREEN 0500.

    WHEN 'PRINT'.
       CALL SCREEN 0500.

    WHEN 'EXIT'.
      LEAVE PROGRAM.

  ENDCASE.
ENDMODULE.

MODULE user_command_0200 INPUT.

  CASE sy-ucomm.

    WHEN 'SEARCH'.

      CLEAR : gv_erdat, gv_auart, gv_kunnr, gv_cust_name.

      IF gv_vbeln IS INITIAL.

        MESSAGE 'Please Enter Sale Order Number' TYPE 'I'.

      ELSE.

        SELECT SINGLE vbeln,erdat,auart,kunnr FROM vbak INTO @DATA(ls_vbak)
        WHERE vbeln = @gv_vbeln.

        IF sy-subrc = 0.

          SELECT SINGLE name1 FROM kna1 INTO @gv_cust_name
          WHERE kunnr = @ls_vbak-kunnr.

          gv_erdat = ls_vbak-erdat.
          gv_auart = ls_vbak-auart.
          gv_kunnr = ls_vbak-kunnr.

          MESSAGE 'Sales Order Found Successfully' TYPE 'S'.
        ELSE.
          MESSAGE 'Sales Order Not Found' TYPE 'I'.
        ENDIF.
      ENDIF.

    WHEN 'CLEAR'.
      CLEAR : gv_erdat, gv_auart, gv_kunnr, gv_cust_name.

      MESSAGE 'All Fields cleared Successfully' TYPE 'S'.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

    WHEN 'DETAIL'.
      IF gv_vbeln IS INITIAL.
        MESSAGE 'Please Search Sales Order Details' TYPE 'I'.
      ELSE.
        CALL SCREEN 0300.
      ENDIF.

  ENDCASE.
ENDMODULE.

MODULE user_command_0300 INPUT.

  CASE sy-ucomm.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0200.

    WHEN 'EXIT'.
      LEAVE PROGRAM.

  ENDCASE.
ENDMODULE.

MODULE user_command_0400 INPUT.

  CASE sy-ucomm.

    WHEN 'SEARCH'.

      IF gv_vbeln IS INITIAL.

        MESSAGE 'Please Enter Sales Order Number' TYPE 'I'.

      ELSE.

        PERFORM get_delivery_details.

        IF gv_del_status = 'Invalid Order'.

          MESSAGE 'Invalid Sales Order Number' TYPE 'I'.

        ELSE.

          MESSAGE 'Order Tracking Details Found' TYPE 'S'.

        ENDIF.

      ENDIF.


    WHEN 'CLEAR'.

      CLEAR: gv_vbeln,
             gv_kunnr,
             gv_kwmeng,
             gv_order_qty_txt,
             gv_delivery,
             gv_del_date,
             gv_del_qty,
             gv_pending_qty,
             gv_del_qty_txt,
             gv_pending_qty_txt,
             gv_del_status.

      MESSAGE 'All Fields Cleared' TYPE 'S'.


    WHEN 'BACK'.

      LEAVE TO SCREEN 0100.

  ENDCASE.

ENDMODULE.

MODULE user_command_0500 INPUT.

  CASE sy-ucomm.

    WHEN 'SEARCH'.
      PERFORM display_alv.

    WHEN 'REFRESH'.
      CLEAR gv_vbeln.
      PERFORM display_alv.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

    WHEN 'EXIT'.
      LEAVE PROGRAM.

  ENDCASE.

ENDMODULE.
