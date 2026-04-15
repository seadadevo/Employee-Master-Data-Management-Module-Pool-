*&---------------------------------------------------------------------*
*& Include YEMP_MASTER_TC_I01
*&---------------------------------------------------------------------*

*&SPWIZARD: INPUT MODULE FOR TC 'TC_FAMILY'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: MODIFY TABLE
MODULE TC_FAMILY_MODIFY INPUT.
*  MODIFY IT_FAMILY
*    FROM WA_FAMILY
*    INDEX TC_FAMILY-CURRENT_LINE.
  APPEND WA_FAMILY TO IT_FAMILY.
ENDMODULE.

*&SPWIZARD: INPUT MODUL FOR TC 'TC_FAMILY'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: MARK TABLE
MODULE TC_FAMILY_MARK INPUT.
  DATA: g_TC_FAMILY_wa2 like line of IT_FAMILY.
    if TC_FAMILY-line_sel_mode = 1
    and WA_FAMILY-MARK = 'X'.
     loop at IT_FAMILY into g_TC_FAMILY_wa2
       where MARK = 'X'.
       g_TC_FAMILY_wa2-MARK = ''.
       modify IT_FAMILY
         from g_TC_FAMILY_wa2
         transporting MARK.
     endloop.
  endif.
  MODIFY IT_FAMILY
    FROM WA_FAMILY
    INDEX TC_FAMILY-CURRENT_LINE
    TRANSPORTING MARK.
ENDMODULE.

*&SPWIZARD: INPUT MODULE FOR TC 'TC_FAMILY'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: PROCESS USER COMMAND
MODULE TC_FAMILY_USER_COMMAND INPUT.
  OK_CODE = SY-UCOMM.
  PERFORM USER_OK_TC USING    'TC_FAMILY'
                              'IT_FAMILY'
                              'MARK'
                     CHANGING OK_CODE.
  SY-UCOMM = OK_CODE.
ENDMODULE.