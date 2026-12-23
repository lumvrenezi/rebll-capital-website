// This page intentionally does not simulate authentication.
// Configure Supabase only after applying the SQL in ../supabase/schema.sql and enabling RLS.
const btn=document.getElementById('loginBtn');
btn?.addEventListener('click',()=>{document.getElementById('loginMessage').textContent='De beveiligde login is nog niet geconfigureerd. Volg de installatiehandleiding in README.md.';});
