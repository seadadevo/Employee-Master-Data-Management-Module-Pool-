*&---------------------------------------------------------------------*
*& Include          YEMP_MASTER__DATA_F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form POST_EMPLOYEE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM post_employee .
  select SINGLE MAX( EMP_ID ) FROM zemployees INTO @DATA(COUNTER).
  IF COUNTER IS INITIAL.
    wa-emp_id = 1.
  ELSE.
    wa-emp_id = COUNTER + 1.
    wa_family-emp_id = wa-emp_id.
  ENDIF.

  MODIFY zemployees from wa.

  LOOP AT it_family into wa_family.
    wa_family-emp_id = wa-emp_id.

    MODIFY zemp_family from wa_family.
    MODIFY it_family from wa_family.
  ENDLOOP.
  if sy-subrc = 0.
    MESSAGE 'EMPLOYEE POSTED SUCCESSFULLY' TYPE 'S'.
    CLEAR wa.
    REFRESH it_family.
  else.
    MESSAGE 'EMPLOYEE NOT SAVED' TYPE 'E'.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form GET_EMPLOYEE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM get_employee .
  DATA(LV_SEARCH_ID) = wa-emp_id.
  CLEAR wa.
  CLEAR it_family.
  wa-emp_id = LV_SEARCH_ID.

  SELECT SINGLE * from zemployees
    WHERE emp_id = @wa-emp_id
    INTO CORRESPONDING FIELDS OF @WA.


  IF sy-subrc = 0.

    SELECT * from ZEMP_FAMILY
    WHERE emp_id = @wa-emp_id
    INTO CORRESPONDING FIELDS OF Table @it_family.

    MESSAGE 'EMPLOYEE RETURNED' TYPE 'S'.
  else.
    MESSAGE 'EMPLOYEE NOT FOUND' TYPE 'E'.
  ENDIF.
ENDFORM.