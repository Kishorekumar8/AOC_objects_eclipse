@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Header root view'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_SD_HDR
  as select from zvsdhdr
  composition [1..*] of ZI_SD_ITEMS as _Items
  association [1..1] to ZI_SD_CUST  as _customer on $projection.Kunnr = _customer.CustomerId
  association [1..1] to I_Currency  as _currency on $projection.Waers = _currency.Currency
{
  key vbeln                  as Vbeln,
      vkorg                  as Vkorg,
      vtweg                  as Vtweg,
      spart                  as Spart,
      kunnr                  as Kunnr,
      @Semantics.amount.currencyCode: 'Waers'
      netwr                  as Netwr,
      waers                  as Waers,
      ordst                  as Ordst,
      cast(
      case
      when ordst = 'A'
       then 'Approved'
      when ordst = 'R'
      then 'Rejected'
      else
       'Inprocess'
      end as abap.char(20) ) as StatusText,
      case
      when ordst = 'A'
       then 3
      when ordst = 'R'
      then 1
      else 2
      end                    as StatusCriticality,
      @Semantics.systemDateTime.createdAt: true
      erdat                  as Erdat,
      @Semantics.user.createdBy: true
      ernam                  as Ernam,
      @Semantics.systemDateTime.lastChangedAt: true
      aedtm                  as Aedtm,
      @Semantics.user.lastChangedBy: true
      aenam                  as Aenam,

      _Items,
      _customer,
      _currency
}
