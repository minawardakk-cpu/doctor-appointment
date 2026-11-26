# Doctor's Appointment

## Manual doctor profile publishing
Doctor registration submissions open WhatsApp with the submitted details prefilled. The site does not automatically add these submissions to the public doctor list.

To publish a doctor, edit `app.js` and add the approved profile object in the `sampleDoctors` array near the top of the file. A commented sample object/template is provided there. Remove the surrounding `/* ... */` comment markers from the template, fill the fields, and add further doctor objects separated by commas. Only profiles included in `sampleDoctors` are displayed publicly.

The registration form sends the submitted information to the configured WhatsApp number. The administrator must manually review the submission and add the profile to `sampleDoctors` before it appears on the website.

## Files
- `index.html` — website structure
- `app.js` — profile data, language switching, registration WhatsApp workflow, appointment workflow
- `styles.css` — styling

## Appointment email
The appointment request workflow continues to use EmailJS. Configure the EmailJS service/template/public key as required in `app.js` and your EmailJS dashboard. Avoid collecting sensitive medical details in this front-end demo.
