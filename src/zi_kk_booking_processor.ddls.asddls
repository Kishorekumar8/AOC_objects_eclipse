@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view for Booking Processor'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZI_KK_BOOKING_PROCESSOR
  //provider contract transactional_query
  as projection on ZI_KK_BOOKING
{
  key TravelId,
  key BookingId,
      BookingDate,
      @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Customer',
                                       entity.element: 'CustomerID' }]
      CustomerId,
      @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Carrier',
                                 entity.element: 'AirlineID'  }]
      //additionalBinding: [{ element: 'ConnectionID' }] }]
      CarrierId,
      @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Connection',
                            entity.element: 'ConnectionID'
                             }]
      ConnectionId,
      FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      FlightPrice,
      CurrencyCode,
      BookingStatus,
      LastChangedAt,
      /* Associations */
      _BookingStatus,
      _BookSuppl : redirected to composition child ZI_KK_BOOKSUPPL_PROCESSOR,
      _Carrier,
      _Connection,
      _Customer,
      _Travel    : redirected to parent ZI_KK_TRAVEL_PROCESSOR
}
