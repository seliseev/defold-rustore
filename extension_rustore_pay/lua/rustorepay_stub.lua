-- Stub for Defold Editor (autocomplete + diagnostics).
-- Runtime module is provided by native extension via luaL_register(MODULE_NAME, Module_methods).
-- Do not require this file.

---@class rustorepay
local M = {}

--- Запросить статус авторизации пользователя.
--- Результат придёт асинхронно (через ваш механизм событий/коллбеков на стороне расширения).
function M.get_user_authorization_status() end

--- Проверить доступность покупок.
--- Результат придёт асинхронно.
function M.get_purchase_availability() end

--- Запросить список продуктов по их id.
--- @param product_ids string[] @Lua-массив строк: {"id1","id2",...}
function M.get_products(product_ids) end

---@class rustorepay.GetPurchasesParams
---@field productType string|nil @RuStorePayEnums.ProductType.* (например RuStorePayEnums.ProductType.SUBSCRIPTION)
---@field purchaseStatus string|nil @Один из статусов: RuStorePayEnums.ProductPurchaseStatus.* / RuStorePayEnums.SubscriptionPurchaseStatus.* (в зависимости от типа)
---@field acknowledgementState string|nil @RuStorePayEnums.AcknowledgementState.* (например RuStorePayEnums.AcknowledgementState.PENDING)

--- Запросить покупки с фильтрами.
--- @param params rustorepay.GetPurchasesParams|nil
function M.get_purchases(params) end

--- Запросить покупку по product_id.
--- @param product_id string
function M.get_purchase(product_id) end

--- Совершить покупку.
---
--- @param params_json string @JSON-строка параметров покупки
--- @param preferred_purchase_type string @RuStorePayEnums.PreferredPurchaseType.* (рекомендуется)
--- @param sdk_theme string|nil @RuStorePayEnums.SdkTheme.* (например RuStorePayEnums.SdkTheme.DARK)
--- @param enable_purchase_event_listener boolean|nil @включить PurchaseEventListener
function M.purchase(params_json, preferred_purchase_type, sdk_theme, enable_purchase_event_listener) end

--- Покупка в два шага.
---
--- @param params_json string @JSON-строка параметров покупки
--- @param sdk_theme string|nil @RuStorePayEnums.SdkTheme.* (например RuStorePayEnums.SdkTheme.DARK)
--- @param enable_purchase_event_listener boolean|nil @включить PurchaseEventListener
function M.purchase_two_step(params_json, sdk_theme, enable_purchase_event_listener) end

--- Подтвердить двухшаговую покупку.
--- @param purchase_id string
--- @param developer_payload string|nil
function M.confirm_two_step_purchase(purchase_id, developer_payload) end

--- Отменить двухшаговую покупку.
--- @param purchase_id string
function M.cancel_two_step_purchase(purchase_id) end

--- Обновить состояние подтверждения покупки.
--- @param purchase_id string
--- @param state string @RuStorePayEnums.AcknowledgementState.* (например RuStorePayEnums.AcknowledgementState.ACKNOWLEDGED)
--- @param developer_payload string|nil
function M.update_acknowledgement_state(purchase_id, state, developer_payload) end

--- Получить список подписок, оформленных в SDK Billing Client.
function M.get_billing_subscriptions() end

---@class rustorepay.GetPromotionsParams
---@field statuses string[]|nil @RuStorePayEnums.PromotionStatus.*
---@field startDateFrom string|nil @UTC or ISO 8601 date
---@field endDateTo string|nil @UTC or ISO 8601 date

--- Запросить акции приложения. productCodes отсутствует в списке акций.
--- @param params rustorepay.GetPromotionsParams|nil
function M.get_promotions(params) end

--- Запросить акцию по коду, включая productCodes.
--- @param promotion_code string
function M.get_promotion(promotion_code) end

---@class rustorepay.GetCouponGeneratorsParams
---@field couponProductScopes string[]|nil @RuStorePayEnums.CouponProductScope.*
---@field firstPurchaseOnly boolean|nil @nil disables this filter; false is an explicit filter
---@field deepLinkDateIntervalStart string|nil @UTC or ISO 8601 date
---@field deepLinkDateIntervalEnd string|nil @UTC or ISO 8601 date

--- Запросить генераторы купонов приложения.
--- @param params rustorepay.GetCouponGeneratorsParams|nil
function M.get_coupon_generators(params) end

---@class rustorepay.GetUserCouponsInfoParams
---@field couponProductScopes string[]|nil @RuStorePayEnums.CouponProductScope.*
---@field firstPurchaseOnly boolean|nil
---@field couponUserStatuses string[]|nil @RuStorePayEnums.CouponUserStatus.*
---@field couponDateIntervalStart string|nil @UTC or ISO 8601 date
---@field couponDateIntervalEnd string|nil @UTC or ISO 8601 date

--- Запросить купоны текущего пользователя.
--- @param params rustorepay.GetUserCouponsInfoParams|nil
function M.get_user_coupons_info(params) end

-- Responses arrive as JSON strings via rustore_pay_on_<method>_success.
-- Decode with json.decode. Failures use rustore_pay_on_<method>_failure.
-- Value wrappers are flattened to strings/numbers; optional null fields are omitted.
-- Response dates use "MMM dd, yyyy h:mm:ss a" in UTC, e.g. "Oct 21, 2026 12:00:00 PM".

---@class rustorepay.PromotionDiscountType
---@field simpleName "PercentDiscount"|"PromoCost"
---@field percents number|nil @PercentDiscount
---@field value number|nil @PromoCost, minor currency units
---@field currency string|nil @PromoCost, ISO 4217

---@class rustorepay.Promotion
---@field code string
---@field name string
---@field discountType rustorepay.PromotionDiscountType
---@field status string @RuStorePayEnums.PromotionStatus.*
---@field startDate string
---@field endDate string|nil
---@field productCodes string[]|nil @Only get_promotion returns product codes

---@class rustorepay.PromotionInfo
---@field code string
---@field name string
---@field type string @RuStorePayEnums.PromotionType.*
---@field basePrice number
---@field discountValue number
---@field discountValueLabel string
---@field startDate string
---@field endDate string|nil

---@class rustorepay.DateInterval
---@field startDate string
---@field endDate string

---@class rustorepay.IntervalCouponType
---@field simpleName "Fixed"|"Relative"
---@field duration number|nil @Relative duration in days

---@class rustorepay.CouponGenerator
---@field deepLink string
---@field deepLinkDateInterval rustorepay.DateInterval
---@field couponName string
---@field couponProductScope string @RuStorePayEnums.CouponProductScope.*
---@field firstPurchaseOnly boolean
---@field couponShortDescription string
---@field couponFullDescription string
---@field couponDeveloperDescription string|nil
---@field intervalCouponType rustorepay.IntervalCouponType
---@field couponNominal number @Minor currency units
---@field couponMaxQuantity number
---@field minProductPrice number|nil @Minor currency units

---@class rustorepay.UserCouponInfo: rustorepay.CouponGenerator
---@field couponId string|nil
---@field couponDateInterval rustorepay.DateInterval|nil
---@field couponUserStatus string @RuStorePayEnums.CouponUserStatus.*

---@class rustorepay.PurchaseDiscountItem
---@field simpleName "PromotionDiscount"|"CouponDiscount"|"UnknownDiscount"
---@field discountValue number
---@field code string|nil @PromotionDiscount only

---@class rustorepay.PurchaseDiscount
---@field basePrice number
---@field discounts rustorepay.PurchaseDiscountItem[]

-- Product.promotionInfo: rustorepay.PromotionInfo|nil
-- ProductPurchase.discount / SubscriptionPurchase.discount: rustorepay.PurchaseDiscount|nil

---@type rustorepay
rustorepay = rustorepay
