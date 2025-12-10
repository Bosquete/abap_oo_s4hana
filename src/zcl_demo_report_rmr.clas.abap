CLASS zcl_demo_report_rmr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS zcl_demo_report_rmr IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    " Creamos una tabla interna de refrrencias a la interfaz
    DATA lt_objects TYPE StaNDARD TABLE OF REF TO zif_demo_rmr.

    " Insertamos instancias de mabas clases en la tabla
    APPEND NEW zcl_demo1_rmr( 10 ) to lt_objects.
    APPEND NEW zcl_demo2_rmr( 20 ) to lt_objects.

    " Recorremos la tabla y llamamos al método polomórfico.

    LOOP At  lt_objects INTO DATA(lo_obj).

        out->write( lo_obj->display_value( ) ).
    ENDLOOP.


  ENDMETHOD.

ENDCLASS.
