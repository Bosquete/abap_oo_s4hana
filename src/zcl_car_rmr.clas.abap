CLASS zcl_car_rmr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES zif_vehicle_rmr.
  " Constructor: inicializa marca y modelo
  METHODS constructor IMPORTING iv_brand TYPE string
                                iv_model TYPE string
                     RAISING   zcx_vehicle_error_rmr.





  PROTECTED SECTION.
  PRIVATE SECTION.
  " ATributo sinternos (encapsulados)
  DATA: mv_brand TYPE string,
        mv_model TYPE string.

ENDCLASS.



CLASS zcl_car_rmr IMPLEMENTATION.


METHOD constructor.
IF iv_brand IS INITIAL OR iv_model IS INITIAL.
      RAISE EXCEPTION TYPE zcx_vehicle_error_rmr.

    ENDIF.
    mv_brand = iv_brand.
    mv_model = iv_model.
ENDMETHOD.


METHOD zif_vehicle_rmr~get_info.

    rv_text = |Coche: {  mv_brand } { mv_model }|.
 ENDMETHOD.


ENDCLASS.
