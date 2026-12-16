WINCHEN WEBSITE UPDATE
======================

Included:
- Updated luxury black / champagne-gold website.
- Four completed-project photos supplied earlier, optimized for web.
- Filterable project gallery (All / Christmas / Permanent) and photo lightbox.
- Improved quote request form, with online submission support when Supabase is connected.
- Private admin dashboard at /admin/ for adding, captioning, categorizing, and deleting portfolio photos.
- Admin dashboard also displays recent quote requests.

IMPORTANT: GitHub Pages is static hosting. It cannot securely store quote submissions or provide a private upload dashboard by itself.
The private admin and direct online quote submission are built to use Supabase's FREE tier. Until Supabase is connected:
- The four included portfolio photos display normally.
- The quote form opens a pre-filled email to benwchenn@gmail.com.
- /admin/ shows that backend setup is still required.

PUBLISHING THE WEBSITE
----------------------
Upload the contents of this ZIP to the ROOT of your existing GitHub repository:
  benwchenn/winchen-website-

Keep the folder structure:
  index.html
  site-config.js
  images/
  admin/
  supabase-setup.sql
  README-SETUP.txt

On GitHub, replace the existing index.html and add the other files/folders. Do not upload the outer WINCHEN-site-update folder itself; upload its contents.

CONNECT THE PRIVATE ADMIN + ONLINE QUOTE INBOX (FREE SUPABASE)
--------------------------------------------------------------
1. Create a free project at https://supabase.com/.
2. In Supabase, open Authentication > Users and create the admin user:
   benwchenn@gmail.com
   Use a strong password. Do not share it with anyone.
3. Disable public sign-ups in Authentication settings.
4. Open Storage and create a bucket named: portfolio
   Set the bucket to PUBLIC so portfolio photos can be viewed on the public website.
5. Open SQL Editor and run the complete contents of supabase-setup.sql.
6. In Project Settings > API, copy the Project URL and anon/public key.
7. Open site-config.js in the GitHub repository and replace the empty values:
   supabaseUrl: "YOUR_PROJECT_URL"
   supabaseAnonKey: "YOUR_ANON_PUBLIC_KEY"
   Never use the service_role key in website code.
8. Save/commit site-config.js.

ADMIN USE
---------
Visit:
  https://winchenlighting.com/admin/

Sign in using the Supabase admin user. Choose a photo, category, and caption, then tap Upload & publish. Published photos appear on the public gallery. Use Delete to remove a photo. The admin page also shows recent quote requests.

QUOTE FORM
----------
Once Supabase is connected, quote requests are saved to the quote_requests table and appear in the private admin page. Before that, the form falls back to a pre-filled email message.

NOTES
-----
- No electrical services are advertised.
- The site uses your contact details: (617) 549-8549 and benwchenn@gmail.com.
- The four gallery images are the four uploaded completed-job photos included in this package.
- The included Supabase SQL restricts photo management and quote inbox viewing to the admin email above. Public visitors can only view portfolio photos and submit quote requests.
