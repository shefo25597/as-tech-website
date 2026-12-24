# AS Tech connected website
This updated website uses your existing Supabase project and the existing `public.apps` table.

Files:
- `index.html`: dynamic public app catalog.
- `app.html`: dynamic app details (`?slug=...`).
- `admin.html`: protected admin dashboard.
- `admin.js`: Supabase Auth, admin allow-list, app CRUD and Storage uploads.
- `supabase-config.js`: public project URL/key, WhatsApp and bucket settings.
- `SUPABASE-SETUP.sql`: sample Storage/RLS policies.
- `styles.css`, `admin.css`, `app.js`.

Setup:
1. Review `SUPABASE-SETUP.sql` against existing RLS policies before running. It drops/recreates only policies with the exact names shown.
2. Create your email/password user in Supabase Authentication.
3. Copy its UUID and run the final commented INSERT in the SQL Editor with your UUID.
4. Ensure the `app-assets` bucket and policies exist.
5. Deploy the entire folder, not only changed files.
6. Open `/admin.html` and sign in.

Uses existing columns: name, slug, description_ar/en, platform, download_url, website_url, icon_url, is_published, sort_order, screenshots, page_title_ar/en, long_description_ar/en, features_ar/en, price_text_ar/en, requirements_ar/en, video_url, hero_image_url.
Features are newline-separated text. Screenshots are a Postgres text array.
Only the publishable key is included. Never add service_role or secret keys to browser code.
