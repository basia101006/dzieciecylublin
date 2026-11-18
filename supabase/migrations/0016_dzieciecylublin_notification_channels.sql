-- Notifications are delivered either in the app or not at all. E-mail is no
-- longer a supported channel, so existing rows are normalised before the
-- constraint is added: "both" keeps in-app delivery, "email" becomes "off".

update public.dzieciecylublin__notification_preferences
set messages_channel = case
    when messages_channel = 'both' then 'inApp'
    when messages_channel = 'email' then 'off'
    when messages_channel in ('inApp', 'off') then messages_channel
    else 'inApp'
  end,
  listings_channel = case
    when listings_channel = 'both' then 'inApp'
    when listings_channel = 'email' then 'off'
    when listings_channel in ('inApp', 'off') then listings_channel
    else 'inApp'
  end,
  watched_channel = case
    when watched_channel = 'both' then 'inApp'
    when watched_channel = 'email' then 'off'
    when watched_channel in ('inApp', 'off') then watched_channel
    else 'inApp'
  end,
  reservations_channel = case
    when reservations_channel = 'both' then 'inApp'
    when reservations_channel = 'email' then 'off'
    when reservations_channel in ('inApp', 'off') then reservations_channel
    else 'inApp'
  end
where messages_channel not in ('inApp', 'off')
   or listings_channel not in ('inApp', 'off')
   or watched_channel not in ('inApp', 'off')
   or reservations_channel not in ('inApp', 'off');

alter table public.dzieciecylublin__notification_preferences
  alter column messages_channel set default 'inApp',
  alter column listings_channel set default 'inApp',
  alter column watched_channel set default 'inApp',
  alter column reservations_channel set default 'inApp';

alter table public.dzieciecylublin__notification_preferences
  drop constraint if exists dzieciecylublin__notification_preferences_channels_check;

alter table public.dzieciecylublin__notification_preferences
  add constraint dzieciecylublin__notification_preferences_channels_check
  check (
    messages_channel in ('inApp', 'off')
    and listings_channel in ('inApp', 'off')
    and watched_channel in ('inApp', 'off')
    and reservations_channel in ('inApp', 'off')
  );
