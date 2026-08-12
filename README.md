# The Heart App

**Status:** personal prototype · not a hosted service

A single-page couples journal for shared memories, letters, milestones, and a bucket list. It works locally in the browser and can optionally sync through a user-supplied Supabase project.

## Capabilities

- Local-first persistence with IndexedDB and local storage
- Optional Supabase synchronization using a couple code
- Memory, letter, milestone, and bucket-list views
- Client-side image compression and basic input/URL validation

## Run locally

Serve the repository with any static web server and open `index.html`. To enable sync, replace the explicit Supabase placeholders in the file with values from your own project and apply `supabase-setup.sql` only after reviewing its policies.

## Security boundary

The browser client is not a confidential vault. Couple codes are sharing identifiers, not strong authentication. Review the Supabase row-level-security model before storing personal material.

## Limitations

This is a compact browser prototype with CDN-loaded dependencies, no automated test suite, and no verified public deployment.
