REPORT Z_PREVIOUS_MONTH_DATE.

*&---------------------------------------------------------------------*
*& Report Z_PREVIOUS_MONTH_DATE
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*

* Data declarations
DATA: gv_current_date        TYPE sy-datum,
      gv_previous_month_date TYPE sy-datum.

* Set the current date (can be replaced with sy-datum for real-time)
gv_current_date = sy-datum.

* Call the standard function module to subtract one month
CALL FUNCTION 'RP_CALC_DATE_IN_INTERVAL'
  EXPORTING
    date      = gv_current_date
    days      = '00'
    months    = '01'
    signum    = '-'  " Use '-' for subtraction
    years     = '00'
  IMPORTING
    calc_date = gv_previous_month_date
  EXCEPTIONS
    OTHERS    = 1.

* Check if the function call was successful
IF sy-subrc = 0.
  * Write the output to the screen
  WRITE: / 'Current Date:', gv_current_date.
  WRITE: / 'Date from Previous Month:', gv_previous_month_date.
ELSE.
  WRITE: / 'An error occurred during date calculation.'.
ENDIF.
