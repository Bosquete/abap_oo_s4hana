CLASS zcl_demo1_rmr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES zif_demo_rmr.
  METHODS constructor IMPORTING iv_value TYPE i.


  PRIVATE SECTION.
  DATA mv_value TYPE i.

ENDCLASS.



CLASS zcl_demo1_rmr IMPLEMENTATION.

          METHOD constructor.
            mv_value = iv_value.

          ENDMETHOD.

          METHOD zif_demo_rmr~display_value.

            rv_text = |Clase 1: { mv_value }|.
          ENDMETHOD.
ENDCLASS.
