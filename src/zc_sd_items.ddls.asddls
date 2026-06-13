@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view SD items'
@Metadata.ignorePropagatedAnnotations: true
@ Metadata.allowExtensions: true
define view entity ZC_SD_ITEMS as projection on ZI_SD_ITEMS
{
    key Vbeln,
    key Posnr,
    Matnr,
    @Semantics.quantity.unitOfMeasure: 'Vrkme'
    Kwmeng,
    @ObjectModel.text.element: [ 'UnitOfMeasureName' ]
    Vrkme,
    @Semantics.text: true
    _Uom._Text.UnitOfMeasureName as UnitOfMeasureName:localized,
    @Semantics.amount.currencyCode: 'Waers'
    Netwr,
    @ObjectModel.text.element: [ 'CurrencyName' ]
    Waers,
     @Semantics.text: true
    _currency._Text.CurrencyName as CurrencyName: localized,
    /* Associations */
    _currency,
    _Header: redirected to parent ZC_SD_HDR,
    _Uom
}
