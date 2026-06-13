@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SD items view'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_SD_ITEMS as select from zvsditm
association to parent ZI_SD_HDR as _Header on $projection.Vbeln = _Header.Vbeln
association [1..1] to I_Currency as _currency on $projection.Waers = _currency.Currency
association [1..1] to I_UnitOfMeasure as _Uom on $projection.Vrkme = _Uom.UnitOfMeasure
{
    key vbeln as Vbeln,
    key posnr as Posnr,
    matnr as Matnr,
    @Semantics.quantity.unitOfMeasure: 'Vrkme'
    kwmeng as Kwmeng,
    vrkme as Vrkme,
    @Semantics.amount.currencyCode: 'Waers'
    netwr as Netwr,
    waers as Waers,
    
    _Header,
    _currency,
    _Uom
}
