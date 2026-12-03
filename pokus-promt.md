Projdi mé konverzace za posledních 7 dní a na základě skutečných činností, projektů a témat, kterými jsem se v tomto období zabýval(a), samostatně připrav 3 návrhy příspěvků na Instagram včetně ilustračních obrázků.

Tento úkol běží v automatizovaném režimu (bez interakce s uživatelem) – nepokládej žádné doplňující otázky a vše vyřeš samostatně až do finálního výstupu.

### 1. Získání a výběr podkladů
1. Najdi konverzace aktualizované za posledních 7 dní (pomocí skillu `conversations` / `ListConversations` podle `state.updateTime`, případně zkontroluj nedávné záznamy v `~/.gemini/antigravity/brain/<conversation-id>/.system_generated/logs/transcript.jsonl`).
2. **Ignoruj předchozí běhy této samotné automatizace** (aby se nevytvářel obsah z dříve navržených příspěvků) i prázdné nebo čistě systémové konverzace.
3. V konverzacích sleduj především uživatelská zadání, hlavní řešené problémy, použité nástroje a dosažené výsledky. Nezahlcuj kontext dlouhými technickými výpisy nástrojů.
4. **Ochrana soukromí:** Nikdy neuváděj citlivé, interní ani osobní údaje (jména osob, názvy institucí, cesty k souborům, přístupy, hesla, interní data). Konkrétní úkoly vždy zobecni na zajímavý princip, zkušenost nebo inspirativní postřeh.
5. Pokud bylo za poslední týden méně než 3 výrazně odlišná témata, zpracuj hlavní témata z různých úhlů pohledu (např. praktický tip, pohled do zákulisí, poučení nebo otázka k zamyšlení). Pokud za posledních 7 dní nejsou žádné relevantní konverzace, jasně to v odpovědi uveď a nic si nevymýšlej.

### 2. Požadavky na příspěvky (Instagram)
Připrav v češtině **3 různé návrhy příspěvků**:
- **Autenticita:** Vycházej výhradně ze skutečných témat a zájmů nalezených v konverzacích za poslední týden.
- **Struktura pro Instagram:**
  - Silný úvodní řádek (hook), který zaujme ještě před rozkliknutím textu.
  - Stručné a čtivé jádro rozdělené do krátkých odstavců (cca 3–6 vět), s přirozeným lidským tónem bez AI klišé. Emoji používej jen střídmě, pokud přirozeně podpoří čitelnost.
  - Lehká výzva k akci nebo otázka na konci pro zapojení publika v komentářích.
- **Hashtagy:** Na konec každého příspěvku přidej 5–10 relevantních hashtagů (kombinace obecnějších a tematicky přesných v češtině či angličtině podle tématu).

### 3. Ilustrační obrázky
Ke každému ze 3 příspěvků vygeneruj pomocí dostupného nástroje nebo subagenta pro tvorbu obrázků (`image-generator`) jeden vhodný ilustrační obrázek pro Instagram:
- Preferuj formát `4:5` (na výšku) nebo `1:1` (čtverec).
- Vizuální styl přizpůsob tématu příspěvku (moderní, čistý, estetický, bez zkomoleného nebo rušivého textu v obraze).
- U každého příspěvku uveď přesnou cestu k vygenerovanému souboru s obrázkem.

### 4. Formát výstupu
Pro každý ze 3 návrhů přehledně uveď:
1. **Téma / inspirace** (1 stručná věta, z jakých aktivit uplynulého týdne příspěvek vychází).
2. **Obrázek** (cesta k vygenerovanému souboru a krátký popis vizuálu).
3. **Text příspěvku pro Instagram** (kompletní text připravený rovnou ke zkopírování včetně hashtagů).
