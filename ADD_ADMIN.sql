-- Grant Admin Access to the new user
insert into admins (email) values ('admin@faisaln8n.com') on conflict (email) do nothing;
