# REBLL Capital — website starter

Dit pakket bevat een responsieve publieke website in Nederlands en Engels, plus een startpagina voor de ledenomgeving. De website gebruikt geen betaalde websitebouwer.

## Inhoud
- `index.html` — publieke Nederlandstalige website
- `en.html` — publieke Engelstalige website
- `leden.html` — ledenlogin-placeholder (niet actief)
- `assets/style.css` — REBLL-styling
- `assets/site.js` — navigatie en jaartal
- `supabase/schema.sql` — startdatabase-schema met Row Level Security

## Eerst aanpassen
1. Controleer alle namen, rollen en teksten.
2. Vervang `info@rebll.eu` door het echte contactadres (of verwijder het adres).
3. Controleer of `rebll.eu` al jullie domein is en of DNS-toegang beschikbaar is.
4. Voeg vóór publicatie een privacyverklaring en cookie-/trackingbeleid toe indien jullie analytics, formulieren of tracking activeren.
5. Laat de juridische formulering en de geplande financiële activiteiten nakijken door een Belgische professional.

## Gratis publiceren met Cloudflare Pages
1. Maak een gratis account op https://dash.cloudflare.com/
2. Maak een GitHub-account op https://github.com/ als je dat nog niet hebt.
3. Maak in GitHub een nieuwe repository, bijvoorbeeld `rebll-capital-website`.
4. Upload alle bestanden en mappen uit dit pakket naar de repository (de bestanden moeten in de hoofdmap staan).
5. In Cloudflare: **Workers & Pages → Create → Pages → Connect to Git**.
6. Koppel GitHub en selecteer `rebll-capital-website`.
7. Kies bij framework preset **None**. Laat build command leeg. Stel output directory in op `/` of de repository-root (Cloudflare Pages gebruikt de root voor statische HTML).
8. Klik **Save and Deploy**. Je krijgt een gratis `*.pages.dev` adres.
9. Test de NL- en EN-pagina op desktop en mobiel.

## Eigen domein
Voor `rebll.eu`: Cloudflare Pages → project → Custom domains → Set up a domain. Volg de DNS-stappen. Het domein zelf is niet gratis als je het moet registreren of verlengen. Verander DNS pas nadat je weet waar e-mail (MX-records) gehost wordt; verwijder geen bestaande mailrecords.

## Ledenomgeving — belangrijk
`leden.html` is momenteel bewust alleen een placeholder. Het is NIET beveiligd en er is geen werkende login of dashboard. Gebruik het niet voor echte financiële gegevens.

Voor echte toegang:
1. Maak een Supabase-project aan op https://supabase.com/.
2. Voer `supabase/schema.sql` uit in de SQL Editor.
3. Maak vijf gebruikers aan via Supabase Auth en voeg voor elk de juiste `member_profiles`-rij toe met exact dezelfde Auth user UUID.
4. Controleer RLS en test met twee verschillende testaccounts dat leden alleen de bedoelde gegevens kunnen lezen.
5. Bouw pas daarna het dashboard en de veilige functies voor bijdragen, documenten en portefeuilledata. Bewaar nooit de Supabase `service_role`-sleutel in browsercode. Alleen de publieke anon/publishable key mag in clientcode, met RLS correct ingesteld.
6. Voor documenten: gebruik een private Storage bucket en policies; deel geen openbare bestandslinks voor notulen of financiële documenten.

Het SQL-bestand is een beginpunt, geen volledige productiebeveiligingsaudit. De vereniging moet bepalen wie bijdragen mag invoeren, wie documenten mag beheren en welke gegevens elk lid mag zien. Laat dit controleren vóór gebruik.

## Kosten en beperkingen
De statische website kan binnen de gratis limieten van Cloudflare Pages gehost worden. `rebll.eu` blijft een mogelijke domeinkost. Supabase heeft een gratis niveau met limieten; gratis projecten kunnen bij inactiviteit gepauzeerd worden. Controleer de actuele voorwaarden van beide aanbieders.
