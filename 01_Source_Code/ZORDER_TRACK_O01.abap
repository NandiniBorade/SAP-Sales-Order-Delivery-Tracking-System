*&---------------------------------------------------------------------*
*& Include          ZORDER_TRACK_O01
*&---------------------------------------------------------------------*
 MODULE status_0100 OUTPUT.

   SET PF-STATUS 'MAIN100'.
   SET TITLEBAR 'TITLE100'.
 ENDMODULE.

 MODULE status_0200 OUTPUT.

   SET PF-STATUS 'MAIN100'.
   SET TITLEBAR 'TITLE100'.
 ENDMODULE.

 MODULE status_0300 OUTPUT.

   SET PF-STATUS 'MAIN100'.
   SET TITLEBAR 'TITLE100'.

   CLEAR: gv_posnr,
          gv_matnr,
          gv_kwmeng,
          gv_vrkme,
          gv_posnr_txt,
          gv_item_qty_txt.

   SELECT SINGLE
          posnr,
          matnr,
          kwmeng,
          vrkme
     FROM vbap
     INTO @DATA(ls_item)
     WHERE vbeln = @gv_vbeln.

   IF sy-subrc = 0.
  gv_posnr  = ls_item-posnr.
  gv_matnr  = ls_item-matnr.
  gv_kwmeng = ls_item-kwmeng.
  gv_vrkme  = ls_item-vrkme.

  WRITE ls_item-posnr TO gv_posnr_txt.
  WRITE ls_item-kwmeng TO gv_item_qty_txt.
ENDIF.

 ENDMODULE.

 MODULE status_0400 OUTPUT.

   "MESSAGE |PBO GV_KWMENG: { gv_kwmeng }| TYPE 'I'.
   "gv_kwmeng = '888.88'.

   SET PF-STATUS 'MAIN100'.
   SET TITLEBAR 'TITLE100'.

 ENDMODULE.

 MODULE status_0500 OUTPUT.

   SET PF-STATUS 'MAIN100'.
   SET TITLEBAR 'TITLE100'.
 ENDMODULE.
