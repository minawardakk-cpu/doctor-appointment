# Doctor's Appointment — Updated package

Files: `index.html`, `app.js`, `styles.css`, `SUPABASE_SETUP.sql`, and the setup notes.

## Deployment
1. Upload/replace the files together on your hosting or GitHub repository.
2. Keep your `assets/` folder (especially `doctor-appointment-logo.png`) in its existing relative location. This package does not include the asset folder because it was not supplied in the upload.
3. Run `SUPABASE_SETUP.sql` in Supabase SQL Editor if you need to apply the refreshed RLS policies.
4. Confirm your Supabase Auth administrator account is `wardakmeena5@gmail.com`.
5. Reload with Ctrl+Shift+R.

The public registration workflow saves pending entries in Supabase and opens WhatsApp. The administrator approves them; approved profiles appear on the public site. Appointment email is still sent through EmailJS using the existing IDs in `app.js`.

## Note
This package contains the uploaded site files. Preserve the existing assets folder when deploying.
