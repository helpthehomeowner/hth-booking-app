-- The 15-minute call offered at the end of the Let Go Workshop registration
-- (hth-signup-widget, /let-go-workshop, for the Close Chapter Seller). It used
-- to reuse 'already-listed-workshop'; it now has its own event type so its
-- bookings, AC tags and reporting are kept apart from the Already Listed
-- workshop. Booked on Rene's existing calendar/availability.
insert into event_types (slug, name, duration_min, host_id, buffer_min, headline, call_purpose)
values (
  'let-go-workshop-call',
  'Let Go Workshop Call',
  15,
  '00000000-0000-0000-0000-000000000001',
  15,
  'Book Your 15-Minute Call with Rene',
  'This call is to go over your situation with the house and talk through your options. No pressure, no obligation.'
)
on conflict (slug) do nothing;
