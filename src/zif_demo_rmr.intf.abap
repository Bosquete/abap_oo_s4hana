INTERFACE zif_demo_rmr
  PUBLIC .

  "Método que cualquier clase que implemnete la interfaz debe definir
  METHODS display_value
  RETURNING VALUE(rv_text) TYPE string.

ENDINTERFACE.
