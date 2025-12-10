CLASS zcl_vehicle_test_rmr DEFINITION
PUBLIC
FOR TESTING
DURATION SHORT
RISK LEVEL HARMLESS.


  PRIVATE SECTION.

  METHODS:
    test_car_ok FOR TESTING,
    test_invalid_brand FOR TESTING,
    test_polymorphism FOR TESTING,
    test_exception_msg FOR TESTING.

ENDCLASS.



CLASS zcl_vehicle_test_rmr IMPLEMENTATION.

    METHOD test_car_ok.
    DATA(lo_car) = NEW zcl_car_rmr( iv_brand = 'Seat' iv_model = 'Ibiza' ).
    cl_abap_unit_assert=>assert_not_initial( lo_car ).
  ENDMETHOD.

  METHOD test_invalid_brand.
    TRY.
        NEW zcl_car_rmr( iv_brand = '' iv_model = 'Ibiza' ).
        cl_abap_unit_assert=>fail( 'No lanzó excepción' ).
      CATCH zcx_vehicle_error_rmr.
    ENDTRY.
  ENDMETHOD.

  METHOD test_polymorphism.
    DATA(lo_vehicle) = NEW zcl_trucks_rmr( iv_brand = 'Mercedes' iv_model = 'RV-Truck' ).
    cl_abap_unit_assert=>assert_not_initial( lo_vehicle ).
  ENDMETHOD.

  METHOD test_exception_msg.
    TRY.
        NEW zcl_bike_rmr( iv_brand = '' iv_model = 'Test' ).
        cl_abap_unit_assert=>fail( 'Excepción no lanzada' ).
      CATCH zcx_vehicle_error_rmr.
    ENDTRY.
  ENDMETHOD.



ENDCLASS.
