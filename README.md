SafeMe – Personal Safety Companion
Stay Connected. Stay Prepared. Stay Safe.
SafeMe is a responsive personal safety web application designed for students, women, travellers, senior citizens, and everyday commuters. It brings SOS emergency alerts, permission-gated live location sharing, trusted contact management, Safe Journey ETA tracking, scheduled safety check-ins, and real-time nearby emergency support into one unified platform.
Key Features
Authentication & Emergency Profile: User registration, email/password login, password recovery, Quick Demo Login, and configurable emergency preferences.
Home Dashboard: Personalized welcome banner, prominent red SOS button, permission-gated current location display, trusted contacts summary, Safe Journey status, quick check-in trigger, nearby services, and recent activity feed.
SOS Emergency Alert: Cancellable countdown (3s, 5s, or 10s), optional GPS coordinate attachment, one-tap 112 emergency dialer, Emergency Alert History, and explicit distinction between Simulated Demo Mode and configured external webhook delivery.
Live Location Sharing: Interactive Leaflet map with keyless ArcGIS street tiles, trusted contact multi-select, configurable sharing durations (15m, 30m, 1h, 2h) with automatic expiration, and Start/Stop Sharing controls.
Trusted Circle: Full CRUD management for trusted contacts (name, phone number, relationship, and primary emergency contact designation).
Safe Journey: Start/destination entry, expected arrival time (ETA), trusted contact selection, journey status tracking, shareable journey summary, I'm Safe completion button, and overdue reminder alerts.
Safety Check-In: Scheduled check-in timers, countdown display, I'm Safe confirmation, cancellation, and overdue contact notification options.
Nearby Help: Interactive map querying real hospitals, police stations, and pharmacies within a 5 km radius via the OpenStreetMap Overpass API, paired with verified India emergency helplines (112, 100, 108, 1091, 14567). Never invents placeholder locations.
Notification Centre & Privacy Controls: Read/unread notification filtering, explicit location permission toggles, sharing restrictions, Privacy Policy modal, and account logout.
Tech Stack
Frontend: HTML5, Tailwind CSS 3.4.17, Lucide Icons 0.460.0, React 18 + TypeScript types (safeme.ts)
Maps & Location: Leaflet 1.9.4, ArcGIS World Street Map tiles, Browser Geolocation API, OpenStreetMap Overpass API
Backend & Security: Supabase Auth, PostgreSQL (7-table schema with Row-Level Security auth.uid() = user_id), Deno Edge Functions
Project Structure
safeme/
├── frontend/
│   ├── safeme_frontend.html   # Complete standalone web application
│   └── safeme.ts              # TypeScript interfaces for SafeMe entities
├── backend/
│   ├── safeme_backend.sql     # 7-table Supabase PostgreSQL + RLS schema
│   └── supabase.ts            # Supabase JS client configuration
└── README.md                  # Project documentation & setup guide
Supabase Database Tables (RLS Enabled)
user_profiles
trusted_contacts
emergency_alerts
safe_journeys
safety_check_ins
notifications
location_sharing_sessions
Quick Start & Deployment
1. Run Locally
Open frontend/safeme_frontend.html directly in any modern browser and click Quick Demo Login to explore all features. (An active internet connection is required for Tailwind, Leaflet, Lucide CDNs, and Overpass API map queries; HTTPS is required for browser Geolocation in production.)
2. Deploy to Netlify Drop
Upload the safeme-netlify-deploy.zip archive directly to Netlify Drop for instant HTTPS hosting.
3. Deploy to GitHub Pages
Push index.html, supabase_schema.sql, .nojekyll, and .github/workflows/deploy.yml to the main branch of a GitHub repository.
Open Settings → Pages and set Source to GitHub Actions.
The workflow automatically publishes your live HTTPS site.
4. Configure Supabase Backend (Optional for Cloud Sync)
Create a project at Supabase.
Run backend/safeme_backend.sql in the Supabase SQL Editor to create all 7 tables and RLS policies.
Configure VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY in your environment for backend/supabase.ts.
Privacy & Integrity Commitments
Permission-Gated Location: Browser GPS is never accessed without explicit user consent.
Honest Alert Delivery: SafeMe clearly separates Simulated Demo Mode from real external webhook delivery and never displays fake SMS success statuses.
Verified Nearby Help: Nearby facilities are fetched dynamically from OpenStreetMap Overpass API; if GPS or Overpass is unavailable, verified emergency helplines are shown instead of invented places.
