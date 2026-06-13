@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Child entity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_KK_BOOKING
  as select from /dmo/booking_m
  composition [1..*] of ZI_KK_BOOKSUPPL       as _BookSuppl
  association     to parent ZI_KK_TRAVEL          as _Travel    on  $projection.TravelId = _Travel.TravelId
  association [1] to /DMO/I_Customer          as _Customer      on  $projection.CustomerId = _Customer.CustomerID
  association [1] to /DMO/I_Carrier           as _Carrier       on  $projection.CarrierId = _Carrier.AirlineID
  association [1] to /DMO/I_Connection        as _Connection    on  $projection.CarrierId    = _Connection.AirlineID
                                                                and $projection.ConnectionId = _Connection.ConnectionID
  association [1] to /DMO/I_Booking_Status_VH as _BookingStatus on  $projection.BookingStatus = _BookingStatus.BookingStatus
{
  key travel_id       as TravelId,
  key booking_id      as BookingId,
      booking_date    as BookingDate,
      @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Customer',
                                           entity.element: 'CustomerID' }]
      customer_id     as CustomerId,
      @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Carrier',
                                     entity.element: 'AirlineID' }]
                                    // additionalBinding: [{ element: 'ConnectionID' }] }]
      carrier_id      as CarrierId,
      @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Connection',
                                entity.element: 'ConnectionID'
                                 }]
      connection_id   as ConnectionId,
      flight_date     as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      flight_price    as FlightPrice,
      currency_code   as CurrencyCode,
          @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Booking_Status_VH',
                                entity.element: 'BookingStatus'
                                 }]
      booking_status  as BookingStatus,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at as LastChangedAt,

      _Travel,
      _Customer,
      _Carrier,
      _Connection,
      _BookingStatus,
      _BookSuppl

}
