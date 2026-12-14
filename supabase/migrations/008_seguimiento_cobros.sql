-- Orion CRM — chat de Instagram, siguiente mensaje, link de la propuesta y cobros de cada cliente
-- Pégalo en Supabase → SQL Editor → New query → Run (solo una vez).

alter table public.clients
  add column if not exists ig_thread text,       -- link del chat de Instagram (https://www.instagram.com/direct/t/…)
  add column if not exists next_message text,    -- texto exacto del siguiente mensaje que toca mandar
  add column if not exists proposal_url text,    -- link de la propuesta (Claude Design, PDF…)
  add column if not exists paid numeric(12,2),   -- cobrado de la página cuando no hay ticket (si hay tickets, mandan los tickets)
  add column if not exists maint_price numeric(12,2), -- mantenimiento mensual (ej. 199) o anual (ej. 1990)
  add column if not exists maint_period text check (maint_period in ('mes', 'año')),
  add column if not exists maint_next date;      -- próxima fecha de cobro del mantenimiento
