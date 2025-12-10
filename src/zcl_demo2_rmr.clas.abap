CLASS zcl_demo2_rmr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  " Implementa la misma interfaz que la primera clase
  INTERFACES zif_demo_rmr.


  " Constructor de la clase

  METHODS constructor IMPORTING iv_value TYPE i.


  PROTECTED SECTION.
  PRIVATE SECTION.

  " Atributo interno para almacenar un valor
  DATA mv_value TYPE i.


ENDCLASS.



CLASS zcl_demo2_rmr IMPLEMENTATION.

    METHOD constructor.

        mv_value = iv_value.
    ENDMETHOD.

    METHOD zif_demo_rmr~display_value.

        rv_text = |Clase 2: { mv_value }|.

    ENDMETHOD.







ENDCLASS.
