@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view for BookingSupply Processor'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZI_KK_BOOKSUPPL_PROCESSOR 
//provider contract transactional_query
as projection on ZI_KK_BOOKSUPPL
{
    key TravelId,
    key BookingId,
    key BookingSupplementId,
    SupplementId,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    Price,
    CurrencyCode,
    LastChangedAt,
    /* Associations */
    _Booking: redirected to parent ZI_KK_BOOKING_PROCESSOR,
    _Supplement,
    _SupplementText,
    _Travel: redirected to ZI_KK_TRAVEL_PROCESSOR
}
