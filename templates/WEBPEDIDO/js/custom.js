Shopify = window.Shopify || {};
ShopifyExperiments = window.ShopifyExperiments || {};
ShopifyPay = window.ShopifyPay || {};

if (window.opener) {
	window.opener.postMessage(JSON.stringify({"current_checkout_page": "\/checkout\/contact_information"}), "*");
}

Shopify.Checkout = Shopify.Checkout || {};
Shopify.Checkout.Autocomplete = true;
Shopify.Checkout.apiHost = "schutique-shoes.myshopify.com";
Shopify.Checkout.assetsPath = "\/\/cdn.shopify.com\/s";
Shopify.Checkout.DefaultAddressFormat = "{firstName}{lastName}_{company}_{address1}_{address2}_{city}_{country}{province}{zip}_{phone}";
Shopify.Checkout.geolocatedAddress = {"lat":16.7354,"lng":-93.1367};
Shopify.Checkout.i18n = {"orders":{"order_updates":{"title":"Actualizaciones del pedido"},"complete_order":"Finalizar el pedido","pay_now":"Pagar ahora"},"shipping_line":{"pickup_in_store_label":"Retiro","no_pickup_location":"Tu pedido no está disponible para retiro. Introduce tu dirección de envío.","shipping_label":"Envíos","shipping_default_value":"Calculado en el siguiente paso","shipping_free_value":"Gratis"},"continue_button":{"continue_to_shipping_method":"Continuar con envíos","continue_to_payment_method":"Continuar con el pago"}};
Shopify.Checkout.locale = "es";
Shopify.Checkout.normalizedLocale = "es";
Shopify.Checkout.moneyFormat = "$ {{amount}}";
Shopify.Checkout.page = "show";
Shopify.Checkout.releaseStage = "production";
Shopify.Checkout.requiresShipping = true;
Shopify.Checkout.step = "contact_information";
Shopify.Checkout.token = "09d615addbcc517298e0e429108c52e6";
Shopify.Checkout.currency = "MXN";
Shopify.Checkout.estimatedPrice = 799.00;
Shopify.Checkout.dynamicCheckoutPaymentInstrumentsConfig = {"paymentInstruments":{"accessToken":"493759ea2f514e7a6cd9d1c1847d00ca","amazonPayConfig":null,"applePayConfig":null,"checkoutConfig":{"domain":"schutiqueshoes.com","shopId":21231605},"shopifyPayConfig":null,"currency":"MXN","googlePayConfig":null,"locale":"es","paypalConfig":{"domain":"schutiqueshoes.com","environment":"production","merchantId":"WYVXS7K6V5MBC","buttonVersion":"v3","venmoSupported":false,"locale":"es_ES","shopId":21231605},"offsiteConfigs":null,"supportsDiscounts":true,"supportsGiftCards":true,"checkoutDisabled":false}};
ShopifyExperiments.AutocompleteServiceApiHost = "https:\/\/autocomplete-service.shopifycloud.com";
ShopifyExperiments.googleAutocompleteAllCountries = false;

ShopifyPay.enabled = false;
ShopifyPay.apiHost = "pay.shopify.com";
ShopifyPay.apiToken = "TkVXSlhPSzBmTFBKaGJFSHcvZ05mZGR2d0dYQjdsdEFaT05oYnZxYi9SdjVJRkNXSk5MMEVySE83M1FJWUpFWi0tZlRXTlJyK2ZaRmN1bDk4enNPSEp0UT09--c998be762a2c6a2fb5e191ed18ec35ce2885db75";
ShopifyPay.transactionParams = null;
ShopifyPay.signUpButtonEnabled = false;