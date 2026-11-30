# ROUTINE — Persian Offline Wellness App

A Persian (RTL) offline-first lifestyle and wellness app for healthy routines, fitness, nutrition, hydration, sleep, and habit tracking.

## Product vision
- Free and Premium tiers
- Offline-first: core content and tracking work without internet
- Persian UI, right-to-left layout
- Calm, modern visual style: olive/sage green, warm cream, charcoal text
- Optional user profile and local progress tracking

## Planned sections
- Home / today's plan
- Fitness: home workouts and exercise instructions
- Nutrition: healthy recipes and meal ideas
- Habits: hydration, sleep, meditation, daily checklist
- Progress: optional weight and activity tracking
- Premium subscription page
- Profile and settings

## Premium plans (planned; final configuration must be verified in Myket)
- Monthly: 99,000 toman — product ID `routine_premium_1m`
- 6 months: 430,000 toman — product ID `routine_premium_6m`
- Annual: 790,000 toman — product ID `routine_premium_12m`

## Important implementation notes
- No backend is required for core app functionality.
- Keep user data on-device.
- Do not unlock Premium based only on an editable local flag. Verify purchase entitlement using Myket's supported billing flow and cache the verified entitlement for offline access, with reasonable offline-expiry safeguards.
- Auto-renewing subscription availability, product type, and periods must be confirmed in the Myket developer console before implementation.
- Health guidance should be general, safe, and not presented as medical advice. Avoid extreme dieting or unsafe exercise recommendations.

## Development quality checklist
- RTL layout and Persian text rendering
- Offline functionality tested with airplane mode
- Local data persistence and migration tests
- Purchase, restore, renewal, cancellation, and expiration flows tested against Myket's sandbox/test setup if available
- Accessibility: contrast, readable type, touch targets
- Release build and install test on Android devices
