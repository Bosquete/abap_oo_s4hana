CLASS zcl_vehicle_loader_rmr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  " Definimos un tipo de tabla específico
  TYPES tt_vehicle TYPE STANDARD TABLE OF REF TO zif_vehicle_rmr WITH DEFAULT KEY.
  "Usamos ese tipo  en el returning
  METHODS get_all RETURNING VALUE(rt_vehicles) TYPE tt_vehicle
  RAISING   zcx_vehicle_error_rmr.

ENDCLASS.



CLASS zcl_vehicle_loader_rmr IMPLEMENTATION.

METHOD get_all.
    "Creamos un atabla de cehículos
    DATA lt_vehicles TYPE STANDARD TABLE OF REF TO zif_vehicle_rmr.

    "Insertamos varios objetos
    APPEND NEW zcl_car_rmr( iv_brand = 'Seat' iv_model = 'Ibiza' ) TO lt_vehicles.
    APPEND NEW zcl_car_rmr( iv_brand = 'Toyota' iv_model = 'RAV' ) TO lt_vehicles.
    APPEND NEW zcl_bike_rmr( iv_brand = 'SCHWIN' iv_model = 'Spnning' ) TO lt_vehicles.
    APPEND NEW zcl_bike_rmr( iv_brand = 'Decathlon' iv_model = 'Roma' ) TO lt_vehicles.
    APPEND NEW zcl_trucks_rmr( iv_brand = 'Mercedes' iv_model = 'RV-Truck' ) TO lt_vehicles.
    APPEND NEW zcl_trucks_rmr( iv_brand = 'Mann' iv_model = 'Double Truck' ) TO lt_vehicles.

    rt_vehicles = lt_vehicles.

    ENDMETHOD.
ENDCLASS.
