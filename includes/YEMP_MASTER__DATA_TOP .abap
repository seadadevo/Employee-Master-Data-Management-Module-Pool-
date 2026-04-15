*&---------------------------------------------------------------------*
*& Include YEMP_MASTER__DATA_TOP                    - Module Pool      YEMP_MASTER__DATA
*&---------------------------------------------------------------------*
PROGRAM YEMP_MASTER__DATA.

DATA: WA TYPE ZEMPLOYEES,
      wa_family TYPE ZEMP_FAMILY,
      it_family TYPE TABLE OF ZEMP_FAMILY.

DATA: OK_CODE TYPE SY-UCOMM.