CLASS zcl_demo_repo_rmr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .  "hace que la clase sea ejecutable

ENDCLASS.



CLASS zcl_demo_repo_rmr IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



"Usamos el loader para obtener la lista
    TRY.
        DATA(lo_loader) = NEW zcl_vehicle_loader_rmr( ).
        DATA(lt_vehicles) = lo_loader->get_all( ).

    "Recorremos la tabla y llammos la método polimórfico.
    LOOP AT lt_vehicles INTO DATA(lo_vehicle).
    out->write( lo_vehicle->get_info( ) ).
    ENDLOOP.

    CATCH zcx_vehicle_error_rmr INTO DATA(lx_vehicle).
        out->write( |Error de vehículo: { lx_vehicle->get_text( ) }| ).


      "CATCH cx_root INTO DATA(lx_root).
        "out->write( |Error inesperado: { lx_root->get_text( ) }| ).

    ENDTRY.

    ENDMETHOD.
ENDCLASS.
