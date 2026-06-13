@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Header projection view'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_SD_HDR
  provider contract transactional_query
  as projection on ZI_SD_HDR
{
  key Vbeln,
      Vkorg,
      Vtweg,
      Spart,
      @Consumption.valueHelpDefinition: [{
                         entity.name: 'ZI_SD_CUST',
                         entity.element: 'CustomerId' }]
      @ObjectModel.text.element: [ 'FirstName' ]
      Kunnr,
      @Semantics.text: true
      _customer.FirstName          as FirstName,
      @Semantics.amount.currencyCode: 'Waers'
      Netwr,
      @ObjectModel.text.element: [ 'CurrencyName' ]
      Waers,
      @Semantics.text: true
      _currency._Text.CurrencyName as CurrencyName : localized,
      @ObjectModel.text.element: [ 'StatusText' ]
      Ordst,
      @Semantics.text: true
      StatusText,
      StatusCriticality,
      Erdat,
      Ernam,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      Aedtm,
      Aenam,
      _customer.FirstName          as CustomerFirstName,
      _customer.LastName           as CustomerLastName,
      _customer.CustomerId         as CustomerId,
      _customer.CountryCode        as CustomerCountry,
      _customer.City               as CustomerCity,
      _customer.Street             as CustomerStreet,
      _customer.PostalCode         as CustomerPcode,
      _customer.PhoneNumber        as CustomerPhone,

      /* Associations */
      _currency,
      _customer,
      _Items : redirected to composition child ZC_SD_ITEMS
}
