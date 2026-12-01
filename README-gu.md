# Vishva Mitra MVP – Gujarati Starter

આ ZIP માં પ્રારંભિક responsive વેબ પ્રોટોટાઇપ, Supabase database schema અને launch notes છે.

## 1. વેબસાઇટ ચલાવવી
- `public/index.html` ને બ્રાઉઝરમાં ખોલો.
- WhatsApp નંબર સેટ કરવા `public/index.html` માં `WA_NUMBER` શોધો.
- તેમાં દેશકોડ સાથેનો નંબર મૂકો, ઉદાહરણ: `91XXXXXXXXXX` (અસલી નંબરથી બદલો).
- આ ડેમો ફોર્મ WhatsApp મેસેજ તૈયાર કરે છે; તે ડેટાબેઝમાં માહિતી સાચવતું નથી.

## 2. Supabase ડેટાબેઝ
- Supabase પ્રોજેક્ટ બનાવો.
- SQL Editor ખોલો.
- `database/schema.sql` નો કોડ ચલાવો.
- શરૂઆતમાં ગ્રાહકોના સંવેદનશીલ દસ્તાવેજો અપલોડ ન કરાવો જ્યાં સુધી private Storage bucket, RLS અને એડમિન ઍક્સેસ ન ગોઠવાય.

## 3. Hosting
આ સ્ટેટિક પ્રોટોટાઇપને GitHub repository માં મૂકી Vercel અથવા Netlify પર deploy કરી શકાય છે. `public/index.html` ને root `index.html` તરીકે મૂકવું હોય તો deploy settings પ્રમાણે ગોઠવો.

## 4. WhatsApp
પ્રથમ તબક્કે WhatsApp Business App:
- Business profile પૂર્ણ કરો.
- Greeting અને Away message સેટ કરો.
- Quick replies બનાવો: /services, /doctor, /rates, /store.
- Catalog માં માત્ર ચકાસેલા અને કાયદેસર રીતે વેચી શકાય તેવા ઉત્પાદનો ઉમેરો.
- ગ્રાહકની સંમતિ વગર bulk marketing ન કરો.

Cloud API/n8n પછી ઉમેરો. API automation માટે WhatsApp Business Platform account, Meta app, verified webhook, templates (જ્યાં જરૂરી હોય) અને સંમતિ વ્યવસ્થા જરૂરી છે.

## 5. MVP માં હજી બાકી રહેલું
- વાસ્તવિક OTP authentication
- Supabase frontend integration
- ખાનગી દસ્તાવેજ storage
- Admin dashboard અને role-based access
- Payment gateway server-side verification
- WhatsApp Cloud API webhook
- live mandi/weather data source
- audit log, backup અને privacy policy

## 6. સુરક્ષા અને કાયદાકીય નોંધ
- OTP, પાસવર્ડ, Aadhaar OTP અથવા બેંક વિગતો WhatsApp પર ક્યારેય ન માગો.
- સરકારી દસ્તાવેજ સેવા અધિકૃત પોર્ટલ/પરવાનગી મુજબ જ આપો.
- ખાતર, બિયારણ અને જંતુનાશક વેચાણ પહેલાં લાગુ લાઇસન્સ/નિયમો તપાસો.
- દેશી ઘી વેચાણ પહેલાં FSSAI અને લેબલિંગ નિયમો તપાસો.
- બજાર ભાવને તારીખ, સમય અને સ્રોત સાથે જ બતાવો.
- આ starter production-ready નથી; launch પહેલાં સુરક્ષા સમીક્ષા જરૂરી છે.
