# frozen_string_literal: true

module BessAI
  module Types
    CreditBalanceResponse = Struct.new(
      :current_balance, :total_credits_added, :total_credits_used,
      :organization_id,
      keyword_init: true
    )

    BalanceCheckResponse = Struct.new(
      :sufficient, :balance, :required, :min_balance, :shortfall,
      keyword_init: true
    )

    CreditLedgerEntry = Struct.new(
      :id, :organization_id, :transaction_type, :amount_usd,
      :balance_before, :balance_after, :description,
      :reference_id, :reference_type, :metadata, :created_at,
      keyword_init: true
    )

    TransactionListResponse = Struct.new(
      :entries, :total, :limit, :offset,
      keyword_init: true
    )

    UsageEvent = Struct.new(
      :id, :organization_id, :event_type, :reference_id, :reference_type,
      :provider, :model, :price_usd, :created_at,
      keyword_init: true
    )

    UsageListResponse = Struct.new(
      :events, :total, :limit, :offset,
      keyword_init: true
    )

    UsageSummaryResponse = Struct.new(
      :organization_id, :period, :total_events, :total_price_usd, :breakdown,
      keyword_init: true
    )

    DailyUsageItem = Struct.new(
      :date, :event_count, :total_price_usd,
      keyword_init: true
    )

    CallUsageResponse = Struct.new(
      :call_id, :events, :total_price_usd,
      keyword_init: true
    )

    ServicePricingResponse = Struct.new(
      :voice_call_pricing, :service_pricing, :credit_config,
      keyword_init: true
    )

    PricingEstimateResponse = Struct.new(
      :total_per_minute, :pricing_type, :components,
      :post_call_analytics_per_execution,
      keyword_init: true
    )
  end
end
