@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Suppliment of Child view'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_KK_BOOKSUPPL as select from /dmo/booksuppl_m
association to parent ZI_KK_BOOKING as _Booking on $projection.BookingId = _Booking.BookingId and
                                                   $projection.TravelId = _Booking.TravelId
//association to parent ZI_KK_TRAVEL as _Travel on $projection.TravelId = _Travel.TravelId
association[1] to ZI_KK_TRAVEL as _Travel on $projection.TravelId = _Travel.TravelId
association[1] to /DMO/I_Supplement as _Supplement on $projection.SupplementId = _Supplement.SupplementID
association[1..*] to /DMO/I_SupplementText as _SupplementText on $projection.SupplementId = _SupplementText.SupplementID
                                                     
{

key travel_id as TravelId,
key booking_id as BookingId,
key booking_supplement_id as BookingSupplementId,
supplement_id as SupplementId,
@Semantics.amount.currencyCode: 'CurrencyCode'
price as Price,
currency_code as CurrencyCode,
@Semantics.systemDateTime.lastChangedAt: true
last_changed_at as LastChangedAt,
_Travel,
_Supplement,
_SupplementText,
_Booking
}
