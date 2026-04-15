*&---------------------------------------------------------------------*
*& Include          YEMP_MASTER__DATA_O01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_0001 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0001 OUTPUT.
 SET PF-STATUS 'ZSTANDARD'.
 SET TITLEBAR 'TITLE'.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module TRANSACTION_LAYOUT OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE transaction_layout OUTPUT.
IF sy-tcode = 'ZPOST__EMP'.
  LOOP AT SCREEN.
    IF screen-name = 'WA-EMP_ID'.
      screen-input = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.
ELSEIF sy-tcode = 'ZGET__EMP'.
  LOOP AT SCREEN.
    IF  screen-name <> 'WA-EMP_ID' .
        screen-input = 0.
        MODIFY SCREEN.
    ENDIF.
  ENDLOOP.
ENDIF.
ENDMODULE.