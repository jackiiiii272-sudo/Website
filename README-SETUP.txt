JACK PANG WEBSITE — VIDEO SHOWCASE SETUP

WHAT'S INCLUDED
- index.html: your public website with a horizontally swipeable video showcase.
- admin.html: private sign-in page to add, edit, publish/unpublish, reorder and delete videos.
- supabase-setup.sql: database table and Row Level Security policies.
- jack.webp: your existing portrait asset.

IMPORTANT SECURITY MODEL
Visitors can only read published video rows. Only a Supabase Auth user whose UUID is explicitly inserted into public.site_admins can create, edit, publish/unpublish or delete videos. The admin allowlist table is not readable or writable from the browser. Never put a Supabase service_role key in either HTML file. The anon/public key is designed for browser use when RLS is enabled.

SETUP — ONE-TIME
1. Create a NEW project at https://supabase.com/dashboard (separate from your CRM project).
2. Open SQL Editor in that project, paste all of supabase-setup.sql, and run it.
3. In Project Settings → API, copy the Project URL and anon/public key. Do NOT copy the service_role key.
4. Project URL and publishable key have already been configured in index.html and admin.html. Do not replace them unless you rotate your project key.
5. In Supabase Authentication → Users, create/invite your own admin user. Use an email/password you control.
6. Copy that user's UUID from Authentication → Users. In SQL Editor run this, replacing the UUID:
   insert into public.site_admins (user_id) values ('PASTE-ADMIN-USER-UUID-HERE');
   Do not add any other user to site_admins.
7. Upload index.html, admin.html and jack.webp to the same GitHub Pages repository/folder and deploy. Keep admin.html in the same directory as index.html.
8. Open https://YOUR-WEBSITE-DOMAIN/admin.html and sign in. Add a video URL, title, optional description/thumbnail, and choose Published. Visitors will see published videos on the main page.

USING IT AFTER SETUP
- Open /admin.html from any device, sign in, then add or edit videos.
- Use Published checkbox or Publish/Unpublish to control visibility immediately.
- Set Display order to control carousel order (smaller numbers first).
- YouTube, TikTok video links and direct MP4 URLs are supported. For best reliability use a standard YouTube video URL or direct MP4 URL.

PROTECTING THE WEBSITE
- Do not share your GitHub repository write access. Enable 2-factor authentication and review collaborators/tokens.
- RLS protects the video database; it does not protect the GitHub repository itself. A visitor cannot change the website through the public page, but anyone with GitHub write/deploy access can change its code.
- The admin URL is not the security boundary. Supabase Auth plus the site_admins allowlist and RLS are the security boundary.
- If you ever suspect compromise, remove the user UUID from site_admins and revoke/reset that user's Supabase Auth access.

NOTES
- This bundle is prepared but not connected to a live Supabase project. You must complete the one-time setup above before video management works.
- The website uses the Supabase anon/public key in the browser. This is expected; never expose service_role or database passwords.
