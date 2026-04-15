*&---------------------------------------------------------------------*
*& Include          YEMP_MASTER__DATA_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0001  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0001 INPUT.
  ok_code = sy-ucomm.
  CASE ok_code.
    WHEN 'BACK'.
*      LEAVE SCREEN.
      LEAVE TO SCREEN 0.
    WHEN 'EXIT'.
      LEAVE PROGRAM.
     WHEN 'SAVE'.
       MESSAGE 'it is saved' TYPE 'S'.
     WHEN 'ZPOST'.
       PERFORM POST_EMPLOYEE.
     WHEN 'ZGET'.
       PERFORM GET_EMPLOYEE.
  ENDCASE.

  CLEAR: sy-ucomm, ok_code.
ENDMODULE.