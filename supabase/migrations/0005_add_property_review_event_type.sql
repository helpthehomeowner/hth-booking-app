-- The 15-minute call offered by the "Relist, Renew, or Walk Away" quiz in
-- hth-signup-widget: Rene reviews the seller's listing and names the biggest
-- thing standing in the way that they have the power to change. Booked on
-- Rene's existing calendar/availability, same as the other event types.
insert into event_types (slug, name, duration_min, host_id, buffer_min, headline, call_purpose)
values (
  'property-review',
  'Property Review with Rene',
  15,
  '00000000-0000-0000-0000-000000000001',
  15,
  'Your 15-Minute Property Review with Rene',
  'Rene reviews the seller''s listing and names the biggest thing standing in its way that the seller has the power to change.'
)
on conflict (slug) do nothing;
