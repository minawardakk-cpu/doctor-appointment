AFGHANDOT SUPABASE CONNECTION - SETUP NOTES

1) Run SUPABASE_SETUP.sql in Supabase SQL Editor.
2) Create the administrator Auth account:
   - Supabase Dashboard > Authentication > Users > Add user
   - Email: wardakmeena5@gmail.com
   - Set a password, and confirm the user/email if prompted.
   - Use a strong, unique password and keep it private.
3) Upload the updated index.html and app.js to the website host, replacing those two files.
   Upload all contents of this ZIP folder preserving the assets/ folder and styles.css.
4) Clear/reload the website (Ctrl+Shift+R).
5) Submit a test doctor registration. It should save to Supabase and open WhatsApp.
6) Click the site's Admin button and log in with the Auth email and password.
7) Approve the test registration and confirm it appears on the public website.

The Supabase publishable key is embedded in app.js. This is intended for browser use;
security is enforced through the SQL Row Level Security policies. Do not add the secret key.
The existing appointments/email workflow and design are not modified by this patch.
