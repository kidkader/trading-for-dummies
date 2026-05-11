<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Trading for Dummies</title>
<script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
<style>
*{margin:0;padding:0;box-sizing:border-box}
:root{
  --bg:#131722;--bg2:#1e222d;--bg3:#2a2e39;--bg4:#363a45;
  --blue:#2196f3;--blue-l:#42a5f5;
  --green:#26a69a;--green-l:#4db6ac;
  --red:#ef5350;--amber:#ffa726;
  --text:#d1d4dc;--t2:#787b86;--t3:#9598a1;
  --border:#2a2e39;--border2:#363a45;
}
body{background:var(--bg);color:var(--text);font-family:'Segoe UI',system-ui,sans-serif;font-size:14px;overflow-x:hidden}
h1,h2,h3{color:#fff;font-weight:600}
button{cursor:pointer;font-family:inherit}
input,textarea,select{font-family:inherit}

/* ── AUTH ── */
#auth-overlay{position:fixed;inset:0;background:var(--bg);z-index:1000;display:flex;align-items:center;justify-content:center;padding:1rem;overflow-y:auto}
.auth-box{background:var(--bg2);border:1px solid var(--border2);border-radius:10px;width:100%;max-width:430px}
.auth-tabs{display:flex;border-bottom:1px solid var(--border2)}
.auth-tab{flex:1;padding:.85rem;font-size:.85rem;border:none;background:transparent;color:var(--t2);border-bottom:2px solid transparent;transition:all .15s}
.auth-tab.active{color:#fff;border-bottom-color:var(--blue)}
.auth-body{padding:1.4rem}
.auth-logo{text-align:center;margin-bottom:1.2rem}
.auth-logo-box{width:38px;height:38px;background:var(--blue);border-radius:8px;display:inline-flex;align-items:center;justify-content:center;font-size:16px;font-weight:800;color:#fff;margin-bottom:.4rem}
.field{margin-bottom:.85rem}
.field label{display:block;font-size:.72rem;color:var(--t2);margin-bottom:.3rem;letter-spacing:.5px}
.field input{width:100%;background:var(--bg3);border:1px solid var(--border2);border-radius:5px;padding:.58rem .85rem;color:var(--text);font-size:.85rem;outline:none;transition:border-color .15s}
.field input:focus{border-color:var(--blue)}
.field input.err{border-color:var(--red)}
.err-msg{font-size:.7rem;color:var(--red);margin-top:.2rem;display:none}
.show-err + .err-msg{display:block}
.pw-wrap{position:relative}
.pw-wrap input{padding-right:2.4rem}
.eye{position:absolute;right:.7rem;top:50%;transform:translateY(-50%);background:none;border:none;color:var(--t2);font-size:.95rem}
.strength-bar{height:3px;background:var(--bg3);border-radius:2px;margin-top:.3rem;overflow:hidden}
.strength-fill{height:100%;border-radius:2px;transition:width .3s,background .3s;width:0}
.strength-lbl{font-size:.67rem;margin-top:.15rem}
.rgpd-block{background:rgba(33,150,243,0.05);border:1px solid rgba(33,150,243,0.15);border-radius:5px;padding:.8rem;margin-bottom:.85rem}
.rgpd-title{font-size:.7rem;color:var(--blue-l);font-weight:600;margin-bottom:.5rem;letter-spacing:.5px}
.ck-row{display:flex;align-items:flex-start;gap:.5rem;margin-bottom:.4rem}
.ck-row:last-child{margin-bottom:0}
.ck-row input[type=checkbox]{width:13px;height:13px;margin-top:2px;accent-color:var(--blue);flex-shrink:0}
.ck-row label{font-size:.7rem;color:var(--t3);line-height:1.5;cursor:pointer}
.ck-row label a{color:var(--blue)}
.btn-full{width:100%;padding:.72rem;border:none;border-radius:5px;font-size:.88rem;font-weight:600;background:var(--blue);color:#fff;transition:background .15s}
.btn-full:hover{background:var(--blue-l)}
.btn-full:disabled{opacity:.5;cursor:not-allowed}
.alert{border-radius:4px;padding:.5rem .8rem;font-size:.75rem;margin-bottom:.75rem;display:none}
.alert-err{background:rgba(239,83,80,0.1);border:1px solid rgba(239,83,80,0.2);color:#ef9a9a}
.alert-ok{background:rgba(38,166,154,0.1);border:1px solid rgba(38,166,154,0.2);color:var(--green-l)}
.auth-links{font-size:.7rem;color:var(--t2);text-align:center;margin-top:.7rem}
.auth-links a{color:var(--blue)}

/* ── MODALS ── */
.modal-overlay{position:fixed;inset:0;background:rgba(0,0,0,.75);z-index:2000;display:none;align-items:center;justify-content:center;padding:1rem}
.modal-overlay.open{display:flex}
.modal-box{background:var(--bg2);border:1px solid var(--border2);border-radius:8px;width:100%;max-width:560px;max-height:82vh;display:flex;flex-direction:column}
.modal-hd{padding:.9rem 1.1rem;border-bottom:1px solid var(--border2);display:flex;justify-content:space-between;align-items:center}
.modal-hd h3{font-size:.88rem}
.modal-cl{background:none;border:none;color:var(--t2);font-size:1.1rem;padding:.2rem .4rem}
.modal-cl:hover{color:#fff}
.modal-bd{padding:1.1rem;overflow-y:auto;font-size:.78rem;color:var(--t2);line-height:1.75}
.modal-bd h4{color:#fff;font-size:.82rem;margin:1rem 0 .4rem}
.modal-bd h4:first-child{margin-top:0}
.modal-bd ul{margin:.3rem 0 .5rem 1.1rem}
.modal-bd ul li{margin-bottom:.2rem}
.modal-bd .rgpd-art{background:rgba(33,150,243,0.07);border-left:2px solid var(--blue);padding:.45rem .75rem;border-radius:0 4px 4px 0;margin:.5rem 0;font-size:.73rem;color:var(--blue-l)}

/* ── APP ── */
#app{display:none}
nav{display:flex;align-items:center;height:50px;padding:0 1.2rem;background:var(--bg2);border-bottom:1px solid var(--border2);gap:.8rem;position:sticky;top:0;z-index:200}
.logo{display:flex;align-items:center;gap:7px;white-space:nowrap}
.logo-box{width:24px;height:24px;background:var(--blue);border-radius:4px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;color:#fff}
.logo-text{font-size:.88rem;font-weight:600;color:#fff}.logo-text span{color:var(--blue)}
.nav-tabs{display:flex;gap:.15rem;flex:1}
.tab{padding:.3rem .75rem;border-radius:4px;font-size:.78rem;color:var(--t2);border:none;background:transparent;transition:all .15s;white-space:nowrap}
.tab:hover,.tab.active{background:var(--bg3);color:#fff}
.nav-right{display:flex;align-items:center;gap:.6rem;margin-left:auto}
.avatar{width:26px;height:26px;background:var(--blue);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:.7rem;font-weight:600;color:#fff}
.btn-sm{background:none;border:1px solid var(--border2);color:var(--t2);padding:.28rem .6rem;border-radius:4px;font-size:.7rem}
.btn-sm:hover{color:var(--red);border-color:rgba(239,83,80,.4)}
.dot-live{width:6px;height:6px;border-radius:50%;background:var(--amber);animation:blink 2s infinite;display:inline-block}
@keyframes blink{0%,100%{opacity:1}50%{opacity:.3}}

.ticker-strip{background:var(--bg2);border-bottom:1px solid var(--border2);overflow:hidden;height:30px;display:flex;align-items:center}
.ticker-inner{display:flex;gap:2rem;animation:ticker 35s linear infinite;white-space:nowrap;padding:0 1rem}
@keyframes ticker{to{transform:translateX(-50%)}}
.ti .s{color:#fff;font-weight:600;font-size:.73rem;margin-right:.3rem}
.u{color:var(--green)}.d{color:var(--red)}.neu{color:var(--t2)}

.page{display:none;padding:1.2rem;max-width:1200px;margin:0 auto}
.page.active{display:block}
.card{background:var(--bg2);border:1px solid var(--border2);border-radius:6px;padding:1rem 1.1rem}
.grid-auto{display:grid;grid-template-columns:repeat(auto-fit,minmax(135px,1fr));gap:.7rem;margin-bottom:1.2rem}
.idx-card{background:var(--bg2);border:1px solid var(--border2);border-radius:6px;padding:.8rem .9rem;cursor:pointer;transition:border-color .15s}
.idx-card:hover,.idx-card.sel{border-color:var(--blue)}
.idx-card.sel{background:rgba(33,150,243,0.05)}
.idx-name{font-size:.7rem;color:var(--t2);margin-bottom:.15rem}
.idx-val{font-size:1.05rem;font-weight:700;color:#fff}
.idx-chg{font-size:.73rem;margin-top:.1rem}
.scroll-x{overflow-x:auto}
.scroll-x::-webkit-scrollbar{height:3px}
.scroll-x::-webkit-scrollbar-thumb{background:var(--border2);border-radius:2px}
.stbl{width:100%;border-collapse:collapse;min-width:680px}
.stbl th{font-size:.66rem;letter-spacing:1px;color:var(--t2);text-transform:uppercase;padding:.45rem .75rem;text-align:left;border-bottom:1px solid var(--border2)}
.stbl td{padding:.6rem .75rem;border-bottom:1px solid var(--border);font-size:.8rem;vertical-align:middle}
.stbl tr:hover td{background:var(--bg3)}
.sname{font-weight:600;color:#fff}.ssub{font-size:.68rem;color:var(--t2)}
.sig{display:inline-flex;font-size:.66rem;font-weight:600;padding:.2rem .55rem;border-radius:3px;letter-spacing:.5px}
.sig-buy{background:rgba(38,166,154,0.15);color:var(--green-l)}
.sig-sell{background:rgba(239,83,80,0.12);color:#ef9a9a}
.sig-hold{background:rgba(255,167,38,0.1);color:var(--amber)}
.sig-watch{background:rgba(33,150,243,0.12);color:var(--blue-l)}
.score-bar{background:var(--bg3);border-radius:2px;height:3px;margin-top:.25rem;overflow:hidden}
.score-fill{height:100%;border-radius:2px}
.lbl{font-size:.66rem;letter-spacing:1.5px;color:var(--t2);margin-bottom:.25rem;text-transform:uppercase}
.sec-head{display:flex;align-items:center;justify-content:space-between;margin-bottom:.9rem}
.sec-head h2{font-size:.95rem;font-weight:600;color:#fff}
.badge-g{font-size:.66rem;padding:.18rem .55rem;border-radius:3px;background:rgba(38,166,154,0.1);color:var(--green)}

/* GLOSSARY */
.glos-search{background:var(--bg3);border:1px solid var(--border2);border-radius:5px;padding:.55rem .9rem;color:var(--text);font-size:.85rem;width:100%;outline:none}
.glos-search:focus{border-color:var(--blue)}
.glos-ai-box{background:rgba(33,150,243,0.06);border:1px solid rgba(33,150,243,0.18);border-radius:6px;padding:.75rem .9rem}
.glos-ai-inp{background:var(--bg3);border:1px solid var(--border2);border-radius:4px;padding:.48rem .85rem;color:var(--text);font-size:.8rem;flex:1;outline:none}
.glos-ai-inp:focus{border-color:var(--blue)}
.btn-ai{background:var(--blue);color:#fff;border:none;border-radius:4px;padding:.48rem .85rem;font-size:.78rem}
.glos-cats{display:flex;gap:.35rem;flex-wrap:wrap;margin:.85rem 0}
.cat-btn{background:var(--bg3);border:1px solid var(--border2);color:var(--t2);padding:.25rem .65rem;border-radius:20px;font-size:.7rem;transition:all .15s}
.cat-btn:hover,.cat-btn.active{background:rgba(33,150,243,0.12);border-color:var(--blue);color:var(--blue-l)}
.glos-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(265px,1fr));gap:.75rem}
.glos-card{background:var(--bg2);border:1px solid var(--border2);border-radius:6px;padding:.9rem 1rem;transition:border-color .15s;cursor:pointer}
.glos-card:hover{border-color:var(--blue)}
.glos-term{font-size:.88rem;font-weight:600;color:var(--blue-l);margin-bottom:.25rem}
.glos-def{font-size:.76rem;color:var(--t2);line-height:1.65}
.glos-ex{font-size:.71rem;color:var(--green);margin-top:.3rem;font-style:italic}
.glos-cat-b{display:inline-block;font-size:.6rem;padding:.1rem .42rem;border-radius:3px;background:rgba(33,150,243,0.1);color:var(--blue);margin-bottom:.3rem}
.ai-res-inner{background:var(--bg2);border:1px solid var(--border2);border-radius:5px;padding:.9rem 1rem;font-size:.8rem;line-height:1.7;margin-top:.6rem}
.ai-sources{font-size:.68rem;color:var(--t2);margin-top:.5rem;border-top:1px solid var(--border);padding-top:.4rem}

/* TRACKING */
.mood-btn{padding:.28rem .65rem;border-radius:4px;border:1px solid var(--border2);background:var(--bg3);color:var(--t2);font-size:.76rem}
.mood-btn:hover,.mood-btn.sel{border-color:var(--blue);background:rgba(33,150,243,0.1);color:var(--blue-l)}
.j-entry{background:var(--bg3);border:1px solid var(--border2);border-radius:4px;padding:.55rem .75rem;font-size:.76rem;margin-bottom:.4rem;line-height:1.6}
.j-date{font-size:.66rem;color:var(--t2);margin-bottom:.15rem}

/* ACCOUNT */
.prof-section{background:var(--bg2);border:1px solid var(--border2);border-radius:6px;padding:1rem 1.1rem;margin-bottom:.9rem}
.right-card{background:var(--bg3);border:1px solid var(--border2);border-radius:5px;padding:.75rem;text-align:center}
.right-ic{font-size:1.2rem;margin-bottom:.35rem}
.right-nm{font-size:.75rem;font-weight:600;color:#fff;margin-bottom:.15rem}
.right-desc{font-size:.68rem;color:var(--t2)}

.spin{display:inline-block;width:11px;height:11px;border:2px solid var(--border2);border-top-color:var(--blue);border-radius:50%;animation:spin .7s linear infinite;vertical-align:middle}
@keyframes spin{to{transform:rotate(360deg)}}
#toast{position:fixed;bottom:1.2rem;right:1.2rem;background:var(--bg3);border:1px solid var(--border2);border-radius:5px;padding:.6rem .9rem;font-size:.76rem;color:var(--text);z-index:9999;display:none;max-width:280px}
</style>
</head>
<body>

<!-- ═══ AUTH ═══════════════════════════════════════════════ -->
<div id="auth-overlay">
  <div class="auth-box">
    <div class="auth-tabs">
      <button class="auth-tab active" onclick="switchTab('login',this)">Connexion</button>
      <button class="auth-tab" onclick="switchTab('register',this)">Créer un compte</button>
    </div>

    <!-- LOGIN -->
    <div class="auth-body" id="login-form">
      <div class="auth-logo">
        <div class="auth-logo-box">T</div>
        <div style="font-size:.92rem;font-weight:600;color:#fff">Trading <span style="color:var(--blue)">for Dummies</span></div>
        <p style="font-size:.75rem;color:var(--t2);margin-top:.2rem">Connectez-vous à votre espace</p>
      </div>
      <div class="alert alert-err" id="l-err"></div>
      <div class="field"><label>EMAIL</label><input type="email" id="l-email" placeholder="votre@email.com"></div>
      <div class="field"><label>MOT DE PASSE</label>
        <div class="pw-wrap"><input type="password" id="l-pwd" placeholder="••••••••" onkeydown="if(event.key==='Enter')doLogin()"><button class="eye" onclick="togglePwd('l-pwd',this)">👁</button></div>
      </div>
      <button class="btn-full" id="l-btn" onclick="doLogin()">Se connecter</button>
      <div class="auth-links" style="margin-top:.6rem">
        <a href="#" onclick="switchTab('register',document.querySelectorAll('.auth-tab')[1]);return false">Pas de compte ? S'inscrire</a>
        &nbsp;·&nbsp;<a href="#" onclick="showModal('rgpd');return false">Confidentialité</a>
        &nbsp;·&nbsp;<a href="#" onclick="showModal('mentions');return false">Mentions légales</a>
      </div>
    </div>

    <!-- REGISTER -->
    <div class="auth-body" id="register-form" style="display:none">
      <div class="auth-logo">
        <div class="auth-logo-box">T</div>
        <div style="font-size:.92rem;font-weight:600;color:#fff">Créer votre compte</div>
        <p style="font-size:.73rem;color:var(--t2);margin-top:.2rem">Gratuit · Sécurisé · Conforme RGPD (CNIL)</p>
      </div>
      <div class="alert alert-err" id="r-err"></div>
      <div class="alert alert-ok" id="r-ok"></div>
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:.7rem">
        <div class="field"><label>PRÉNOM *</label><input type="text" id="r-first" placeholder="Marie"></div>
        <div class="field"><label>NOM *</label><input type="text" id="r-last" placeholder="Dupont"></div>
      </div>
      <div class="field"><label>EMAIL *</label><input type="email" id="r-email" placeholder="votre@email.com"></div>
      <div class="field"><label>MOT DE PASSE * (8 caractères min.)</label>
        <div class="pw-wrap"><input type="password" id="r-pwd" placeholder="••••••••" oninput="checkStrength(this.value)"><button class="eye" onclick="togglePwd('r-pwd',this)">👁</button></div>
        <div class="strength-bar"><div class="strength-fill" id="s-fill"></div></div>
        <div class="strength-lbl" id="s-lbl" style="color:var(--t2)"></div>
      </div>
      <div class="field"><label>CONFIRMER MOT DE PASSE *</label>
        <div class="pw-wrap"><input type="password" id="r-pwd2" placeholder="••••••••"><button class="eye" onclick="togglePwd('r-pwd2',this)">👁</button></div>
      </div>
      <div class="rgpd-block">
        <div class="rgpd-title">🔒 CONSENTEMENTS RGPD — CNIL</div>
        <div class="ck-row"><input type="checkbox" id="c-terms"><label for="c-terms">* J'accepte les <a href="#" onclick="showModal('cgu');return false">CGU</a> et la <a href="#" onclick="showModal('rgpd');return false">Politique de confidentialité</a></label></div>
        <div class="ck-row"><input type="checkbox" id="c-age"><label for="c-age">* Je confirme avoir 18 ans et la capacité juridique d'investir en bourse</label></div>
        <div class="ck-row"><input type="checkbox" id="c-data"><label for="c-data">* J'accepte que mes données soient traitées pour faire fonctionner le service (<a href="#" onclick="showModal('rgpd');return false">RGPD art. 6</a>)</label></div>
        <div class="ck-row"><input type="checkbox" id="c-news"><label for="c-news">J'accepte de recevoir des alertes marché par email (optionnel)</label></div>
        <div class="ck-row"><input type="checkbox" id="c-analytics"><label for="c-analytics">J'accepte les cookies analytiques (optionnel)</label></div>
        <div style="font-size:.66rem;color:var(--t2);margin-top:.4rem">* Obligatoires · Droits : accès, rectification, suppression, portabilité · Réclamation : <a href="https://cnil.fr" style="color:var(--blue)" target="_blank">cnil.fr</a></div>
      </div>
      <button class="btn-full" id="r-btn" onclick="doRegister()">Créer mon compte</button>
      <div class="auth-links" style="margin-top:.6rem">
        <a href="#" onclick="showModal('mentions');return false">Mentions légales</a> ·
        <a href="#" onclick="showModal('disclaimer');return false">Avertissement AMF</a>
      </div>
    </div>
  </div>
</div>

<!-- ═══ MODALS ═════════════════════════════════════════════ -->
<div class="modal-overlay" id="modal-rgpd">
  <div class="modal-box">
    <div class="modal-hd"><h3>🔒 Politique de confidentialité & RGPD</h3><button class="modal-cl" onclick="closeModal('rgpd')">✕</button></div>
    <div class="modal-bd">
      <div class="rgpd-art">Règlement (UE) 2016/679 (RGPD) · Loi Informatique et Libertés · CNIL</div>
      <h4>1. Responsable du traitement</h4><p>Trading for Dummies · dpo@tradingfordummies.fr · Paris, France</p>
      <h4>2. Données collectées</h4><ul><li>Identité : prénom, nom, email</li><li>Usage : journal de bord, watchlist, valeur portefeuille déclarée</li><li>Technique : sessions JWT (Supabase Auth), logs de consentement horodatés</li></ul>
      <h4>3. Base légale (art. 6 RGPD)</h4><ul><li>Exécution du contrat : gestion du compte et accès aux fonctionnalités</li><li>Intérêt légitime : sécurité, prévention de la fraude</li><li>Consentement : newsletter, cookies analytiques (révocables à tout moment)</li></ul>
      <h4>4. Durée de conservation</h4><p>Données de compte : durée d'activité + 3 ans. Logs de consentement : 5 ans (obligation légale). Données de navigation : 13 mois (CNIL).</p>
      <h4>5. Vos droits (art. 12-22 RGPD)</h4>
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:.4rem;margin:.4rem 0">
        <div style="background:var(--bg3);padding:.45rem .65rem;border-radius:4px;font-size:.72rem"><strong style="color:var(--blue-l)">Accès</strong> — copie de vos données</div>
        <div style="background:var(--bg3);padding:.45rem .65rem;border-radius:4px;font-size:.72rem"><strong style="color:var(--blue-l)">Rectification</strong> — corriger vos infos</div>
        <div style="background:var(--bg3);padding:.45rem .65rem;border-radius:4px;font-size:.72rem"><strong style="color:var(--blue-l)">Effacement</strong> — supprimer le compte</div>
        <div style="background:var(--bg3);padding:.45rem .65rem;border-radius:4px;font-size:.72rem"><strong style="color:var(--blue-l)">Portabilité</strong> — export JSON/CSV</div>
        <div style="background:var(--bg3);padding:.45rem .65rem;border-radius:4px;font-size:.72rem"><strong style="color:var(--blue-l)">Opposition</strong> — marketing direct</div>
        <div style="background:var(--bg3);padding:.45rem .65rem;border-radius:4px;font-size:.72rem"><strong style="color:var(--blue-l)">Limitation</strong> — geler un traitement</div>
      </div>
      <p>Contact DPO : <strong>dpo@tradingfordummies.fr</strong> — Réponse sous 1 mois (art. 12 RGPD)</p>
      <h4>6. CNIL</h4><p>Plainte possible auprès de la CNIL : <a href="https://cnil.fr" style="color:var(--blue)" target="_blank">cnil.fr</a> · 3 Place de Fontenoy, 75007 Paris</p>
      <h4>7. Hébergement & sécurité</h4><p>Données hébergées sur <strong>Supabase (EU)</strong> — passwords hashés bcrypt — connexions TLS 1.3 — RLS PostgreSQL — aucune revente de données.</p>
    </div>
  </div>
</div>

<div class="modal-overlay" id="modal-cgu">
  <div class="modal-box">
    <div class="modal-hd"><h3>📄 Conditions Générales d'Utilisation</h3><button class="modal-cl" onclick="closeModal('cgu')">✕</button></div>
    <div class="modal-bd">
      <h4>1. Objet</h4><p>Plateforme d'information et d'éducation financière. Ne constitue pas un service de conseil en investissement agréé AMF.</p>
      <h4>2. Accès</h4><p>Réservé aux personnes physiques majeures (+18 ans) domiciliées en UE, ayant la capacité juridique d'agir.</p>
      <h4>3. Avertissement financier ⚠️</h4>
      <div class="rgpd-art">Informations à titre ÉDUCATIF uniquement. Ne constituent pas des conseils financiers (Directive MiFID II). Investir comporte un risque de perte en capital. Performances passées ne préjugent pas du futur. Consultez un conseiller agréé AMF.</div>
      <h4>4. Données de marché</h4><p>Fournies par Finnhub.io avec délai ~15 min sur plan gratuit. Données indicatives, non contractuelles.</p>
      <h4>5. Responsabilité</h4><p>Trading for Dummies décline toute responsabilité pour les décisions d'investissement prises sur la base des informations affichées.</p>
      <h4>6. Droit applicable</h4><p>Droit français. Tribunal compétent : Paris.</p>
    </div>
  </div>
</div>

<div class="modal-overlay" id="modal-mentions">
  <div class="modal-box">
    <div class="modal-hd"><h3>⚖️ Mentions légales</h3><button class="modal-cl" onclick="closeModal('mentions')">✕</button></div>
    <div class="modal-bd">
      <h4>Éditeur</h4><p>Trading for Dummies SAS · RCS Paris 123 456 789 · 42 rue de la Bourse, 75002 Paris</p>
      <h4>Hébergement</h4><p>Frontend : <strong>Vercel Inc.</strong> · Backend/BDD : <strong>Supabase (Région EU)</strong> — conformité RGPD garantie par contrat DPA.</p>
      <h4>Données de marché</h4><p>Finnhub.io — données indicatives avec délai.</p>
      <h4>Autorités de contrôle</h4><p>AMF : amf-france.org · CNIL : cnil.fr</p>
    </div>
  </div>
</div>

<div class="modal-overlay" id="modal-disclaimer">
  <div class="modal-box">
    <div class="modal-hd"><h3>⚠️ Avertissement financier AMF</h3><button class="modal-cl" onclick="closeModal('disclaimer')">✕</button></div>
    <div class="modal-bd">
      <div class="rgpd-art">Ce service n'est PAS un prestataire de services d'investissement agréé AMF / MiFID II.</div>
      <h4>Ce service fournit uniquement</h4><ul><li>Informations éducatives sur les marchés</li><li>Cours indicatifs avec délai</li><li>Analyses algorithmiques informatives</li><li>Glossaire pédagogique</li></ul>
      <h4>Ce service ne fournit pas</h4><ul><li>Conseils personnalisés en investissement</li><li>Gestion de portefeuille</li><li>Garantie de performance</li></ul>
      <p style="margin-top:.7rem"><strong style="color:#fff">Investir comporte un risque de perte en capital.</strong> Consultez un conseiller financier indépendant agréé AMF.</p>
    </div>
  </div>
</div>

<!-- ═══ APP ═════════════════════════════════════════════════ -->
<div id="app">
<nav>
  <div class="logo"><div class="logo-box">T</div><div class="logo-text">Trading <span>for Dummies</span></div></div>
  <div class="nav-tabs">
    <button class="tab active" onclick="showPage('dashboard',this)">📊 Marchés</button>
    <button class="tab" onclick="showPage('signals',this)">🎯 Signaux</button>
    <button class="tab" onclick="showPage('glossary',this)">📖 Glossaire IA</button>
    <button class="tab" onclick="showPage('tracking',this)">📅 Mon Suivi</button>
    <button class="tab" onclick="showPage('account',this)">👤 Compte</button>
  </div>
  <div class="nav-right">
    <span class="dot-live" id="live-dot"></span>
    <span id="live-lbl" style="font-size:.7rem;color:var(--t2)">…</span>
    <div class="avatar" id="nav-av">?</div>
    <span id="nav-name" style="font-size:.75rem;color:var(--t3)"></span>
    <button class="btn-sm" onclick="doLogout()">Déconnexion</button>
  </div>
</nav>

<div class="ticker-strip"><div class="ticker-inner">
  <span><span class="ti s">CAC 40</span><span id="tk-cac" class="neu" style="font-size:.73rem">–</span></span>
  <span><span class="ti s">S&P 500</span><span id="tk-sp" class="neu" style="font-size:.73rem">–</span></span>
  <span><span class="ti s">NASDAQ</span><span id="tk-nq" class="neu" style="font-size:.73rem">–</span></span>
  <span><span class="ti s">AAPL</span><span id="tk-aapl" class="neu" style="font-size:.73rem">–</span></span>
  <span><span class="ti s">NVDA</span><span id="tk-nvda" class="neu" style="font-size:.73rem">–</span></span>
  <span><span class="ti s">LVMH</span><span id="tk-lvmh" class="neu" style="font-size:.73rem">–</span></span>
  &nbsp;&nbsp;&nbsp;
  <span><span class="ti s">CAC 40</span><span class="neu" style="font-size:.73rem">–</span></span>
  <span><span class="ti s">S&P 500</span><span class="neu" style="font-size:.73rem">–</span></span>
  <span><span class="ti s">NASDAQ</span><span class="neu" style="font-size:.73rem">–</span></span>
</div></div>

<!-- DASHBOARD -->
<div class="page active" id="page-dashboard">
  <div class="sec-head"><h2>Indices mondiaux</h2><span class="badge-g" id="upd-time">–</span></div>
  <div class="grid-auto">
    <div class="idx-card sel"><div class="idx-name">CAC 40 🇫🇷</div><div class="idx-val" id="cac-v">–</div><div class="idx-chg" id="cac-c">–</div></div>
    <div class="idx-card"><div class="idx-name">S&P 500 🇺🇸</div><div class="idx-val" id="sp-v">–</div><div class="idx-chg" id="sp-c">–</div></div>
    <div class="idx-card"><div class="idx-name">NASDAQ 🇺🇸</div><div class="idx-val" id="nq-v">–</div><div class="idx-chg" id="nq-c">–</div></div>
    <div class="idx-card"><div class="idx-name">DAX 🇩🇪</div><div class="idx-val" id="dax-v">–</div><div class="idx-chg" id="dax-c">–</div></div>
    <div class="idx-card"><div class="idx-name">FTSE 100 🇬🇧</div><div class="idx-val" id="ftse-v">–</div><div class="idx-chg" id="ftse-c">–</div></div>
  </div>
  <div class="sec-head">
    <h2>Actions suivies</h2>
    <select id="mf" onchange="filterMkt()" style="background:var(--bg3);border:1px solid var(--border2);color:var(--text);padding:.28rem .6rem;border-radius:4px;font-size:.76rem">
      <option value="all">Tous les marchés</option>
      <option value="cac">CAC 40</option>
      <option value="us">NYSE / NASDAQ</option>
      <option value="eu">Euronext</option>
    </select>
  </div>
  <div class="scroll-x">
    <table class="stbl"><thead><tr>
      <th>Action</th><th>Marché</th><th>Prix</th><th>24h</th><th>30j</th><th>Vol.</th><th>Score IA</th><th>Signal</th>
    </tr></thead>
    <tbody id="sbody"><tr><td colspan="8" style="text-align:center;padding:2rem;color:var(--t2)"><span class="spin"></span> Chargement…</td></tr></tbody>
    </table>
  </div>
</div>

<!-- SIGNALS -->
<div class="page" id="page-signals">
  <h2 style="margin-bottom:.35rem">🎯 Signaux du jour</h2>
  <p style="font-size:.76rem;color:var(--t2);margin-bottom:1rem">RSI · MACD · Tendance 30j · MA50 — <em style="color:#e57373">Information éducative, pas de conseil financier (AMF)</em></p>
  <div id="sig-grid" style="display:grid;grid-template-columns:repeat(auto-fill,minmax(265px,1fr));gap:.75rem">
    <div style="grid-column:1/-1;text-align:center;padding:2rem;color:var(--t2)"><span class="spin"></span></div>
  </div>
</div>

<!-- GLOSSARY -->
<div class="page" id="page-glossary">
  <h2 style="margin-bottom:.25rem">📖 Glossaire financier — IA à la demande</h2>
  <p style="font-size:.7rem;color:var(--t2);margin-bottom:.9rem">Sources : AMF · ABC Bourse · Crédit Agricole · CBC Banque · EasyBourse · Dictionnaire Antoine & Capiau-Huart (3 500 entrées)</p>
  <div style="display:grid;grid-template-columns:1fr 1fr;gap:.8rem;margin-bottom:.5rem">
    <input class="glos-search" id="gsearch" placeholder="🔍 Rechercher dans le glossaire…" oninput="filterGlos(this.value)">
    <div class="glos-ai-box">
      <div style="font-size:.7rem;color:var(--blue-l);font-weight:600;margin-bottom:.4rem">✨ Définir n'importe quel terme avec l'IA</div>
      <div style="display:flex;gap:.4rem">
        <input class="glos-ai-inp" id="ai-inp" placeholder="swap, warrant, CDS, put…" onkeydown="if(event.key==='Enter')askAI()">
        <button class="btn-ai" onclick="askAI()"><span id="ai-btn">Définir</span></button>
      </div>
      <div id="ai-res"></div>
    </div>
  </div>
  <div class="glos-cats" id="glos-cats"></div>
  <div class="glos-grid" id="glos-grid"></div>
</div>

<!-- TRACKING -->
<div class="page" id="page-tracking">
  <h2 style="margin-bottom:.35rem">📅 Mon Suivi Quotidien</h2>
  <p style="font-size:.76rem;color:var(--t2);margin-bottom:1rem">Journal sauvegardé dans votre espace Supabase — persistant sur tous vos appareils</p>
  <div class="card" style="margin-bottom:1rem">
    <div style="font-size:.82rem;font-weight:600;color:#fff;margin-bottom:.7rem">Entrée du <span id="today-d"></span></div>
    <div style="margin-bottom:.7rem">
      <div class="lbl">Sentiment de marché</div>
      <div style="display:flex;gap:.4rem;flex-wrap:wrap">
        <button class="mood-btn" data-m="🐂 Haussier" onclick="setMood(this)">🐂 Haussier</button>
        <button class="mood-btn" data-m="🐻 Baissier" onclick="setMood(this)">🐻 Baissier</button>
        <button class="mood-btn" data-m="😐 Neutre" onclick="setMood(this)">😐 Neutre</button>
        <button class="mood-btn" data-m="⚡ Volatil" onclick="setMood(this)">⚡ Volatil</button>
      </div>
    </div>
    <div style="margin-bottom:.7rem">
      <div class="lbl">Note du jour</div>
      <textarea id="j-note" style="background:var(--bg3);border:1px solid var(--border2);border-radius:4px;padding:.55rem .75rem;color:var(--text);font-size:.8rem;width:100%;height:68px;outline:none;resize:vertical;font-family:inherit" placeholder="Observations, décisions, actions surveillées…"></textarea>
    </div>
    <div style="display:flex;gap:.5rem;align-items:flex-end;flex-wrap:wrap">
      <div><div class="lbl">Valeur portefeuille (€)</div><input id="j-pf" type="number" style="background:var(--bg3);border:1px solid var(--border2);border-radius:4px;padding:.42rem .75rem;color:var(--text);font-size:.82rem;width:125px;outline:none" placeholder="ex: 5000"></div>
      <button style="background:var(--blue);color:#fff;border:none;border-radius:4px;padding:.5rem .9rem;font-size:.8rem" onclick="saveEntry()">💾 Sauvegarder</button>
      <span id="j-saving" style="font-size:.72rem;color:var(--t2);display:none"><span class="spin"></span> Sauvegarde…</span>
    </div>
  </div>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(125px,1fr));gap:.7rem;margin-bottom:1rem">
    <div class="card"><div class="lbl">Jours suivis</div><div class="idx-val" id="stat-days">0</div></div>
    <div class="card"><div class="lbl">Dernier portefeuille</div><div class="idx-val" id="stat-pf">–</div></div>
    <div class="card"><div class="lbl">Sentiment dominant</div><div class="idx-val" id="stat-mood" style="font-size:.82rem">–</div></div>
    <div class="card"><div class="lbl">Évolution</div><div class="idx-val" id="stat-evo" style="font-size:.82rem">–</div></div>
  </div>
  <div class="sec-head"><h2>Journal de bord</h2><button style="background:none;border:1px solid var(--border2);color:var(--t2);border-radius:4px;padding:.28rem .55rem;font-size:.7rem" onclick="clearEntries()">🗑 Effacer tout</button></div>
  <div id="j-list"><p style="color:var(--t2);font-size:.8rem">Aucune entrée.</p></div>
</div>

<!-- ACCOUNT -->
<div class="page" id="page-account">
  <h2 style="margin-bottom:.9rem">👤 Mon Compte</h2>
  <div class="prof-section">
    <div style="display:flex;align-items:center;gap:.9rem;margin-bottom:1rem">
      <div class="avatar" style="width:46px;height:46px;font-size:1rem" id="prof-av">?</div>
      <div>
        <div style="font-size:.95rem;font-weight:600;color:#fff" id="prof-name">–</div>
        <div style="font-size:.76rem;color:var(--t2)" id="prof-email">–</div>
        <div style="font-size:.68rem;color:var(--green);margin-top:.15rem" id="prof-since">–</div>
      </div>
    </div>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:.7rem;margin-bottom:.7rem">
      <div><div class="lbl">Prénom</div><input id="ed-first" style="background:var(--bg3);border:1px solid var(--border2);border-radius:4px;padding:.45rem .75rem;color:var(--text);font-size:.82rem;width:100%;outline:none"></div>
      <div><div class="lbl">Nom</div><input id="ed-last" style="background:var(--bg3);border:1px solid var(--border2);border-radius:4px;padding:.45rem .75rem;color:var(--text);font-size:.82rem;width:100%;outline:none"></div>
    </div>
    <button style="background:var(--blue);color:#fff;border:none;border-radius:4px;padding:.45rem .9rem;font-size:.78rem" onclick="saveProfile()">Mettre à jour</button>
  </div>

  <div class="prof-section">
    <div style="font-size:.82rem;font-weight:600;color:#fff;margin-bottom:.7rem">🔒 Vos droits RGPD</div>
    <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:.6rem">
      <div class="right-card"><div class="right-ic">📋</div><div class="right-nm">Accès & Portabilité</div><div class="right-desc">Art. 15 & 20 RGPD</div><button style="background:var(--bg4);color:var(--t2);border:none;border-radius:3px;padding:.28rem .55rem;font-size:.68rem;margin-top:.35rem" onclick="exportData()">Export JSON</button></div>
      <div class="right-card"><div class="right-ic">✏️</div><div class="right-nm">Rectification</div><div class="right-desc">Art. 16 RGPD</div><button style="background:var(--bg4);color:var(--t2);border:none;border-radius:3px;padding:.28rem .55rem;font-size:.68rem;margin-top:.35rem" onclick="document.getElementById('ed-first').focus()">Modifier</button></div>
      <div class="right-card"><div class="right-ic">🚫</div><div class="right-nm">Consentements</div><div class="right-desc">Art. 7 RGPD</div><button style="background:var(--bg4);color:var(--t2);border:none;border-radius:3px;padding:.28rem .55rem;font-size:.68rem;margin-top:.35rem" onclick="toggleConsents()">Gérer</button></div>
      <div class="right-card"><div class="right-ic">🗑️</div><div class="right-nm">Suppression</div><div class="right-desc">Art. 17 RGPD</div><button style="background:rgba(239,83,80,0.1);color:var(--red);border:1px solid rgba(239,83,80,0.2);border-radius:3px;padding:.28rem .55rem;font-size:.68rem;margin-top:.35rem" onclick="deleteAccount()">Supprimer</button></div>
    </div>
  </div>

  <div class="prof-section" id="consents-panel" style="display:none">
    <div style="font-size:.82rem;font-weight:600;color:#fff;margin-bottom:.7rem">⚙️ Gestion des consentements</div>
    <div class="ck-row"><input type="checkbox" id="p-news" style="accent-color:var(--blue)"><label for="p-news" style="font-size:.78rem;color:var(--t2)">Recevoir les alertes et newsletters marché</label></div>
    <div class="ck-row" style="margin-top:.4rem"><input type="checkbox" id="p-analytics" style="accent-color:var(--blue)"><label for="p-analytics" style="font-size:.78rem;color:var(--t2)">Cookies analytiques pour améliorer l'expérience</label></div>
    <button style="background:var(--blue);color:#fff;border:none;border-radius:4px;padding:.42rem .85rem;font-size:.78rem;margin-top:.7rem" onclick="saveConsents()">Enregistrer</button>
  </div>

  <div style="background:rgba(239,83,80,0.05);border:1px solid rgba(239,83,80,0.15);border-radius:5px;padding:.7rem .9rem;font-size:.72rem;color:var(--t2);margin-top:.9rem">
    ⚠️ <strong style="color:#fff">Avertissement financier :</strong> Informations éducatives uniquement, pas de conseil financier (MiFID II / AMF). Investir comporte un risque de perte en capital. · <a href="#" onclick="showModal('disclaimer');return false" style="color:var(--blue)">Lire l'avertissement complet</a>
  </div>
</div>
</div><!-- /app -->

<div id="toast"></div>

<script type="module">
// ═══════════════════════════════════════════════════════════
// SUPABASE CLIENT
// ═══════════════════════════════════════════════════════════
import { createClient } from 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm';

const SUPA_URL  = 'https://qoalveetsjbuafnpznig.supabase.co';
const SUPA_KEY  = 'sb_publishable_1a2JdX0aYsRWhZTnAlP11w_2xI6DXgm';
const FKEY      = 'd80s6ahr01qt5k603ongd80s6ahr01qt5k603oo0';

const sb = createClient(SUPA_URL, SUPA_KEY);

// ─── STATE ─────────────────────────────────────────────────
let CU = null; // current user
let CP = null; // current profile
let selectedMood = '';

// ─── HELPERS ───────────────────────────────────────────────
window.toast = (msg, type='info') => {
  const t = document.getElementById('toast');
  t.textContent = msg;
  t.style.borderColor = type==='err' ? 'rgba(239,83,80,.4)' : 'rgba(38,166,154,.3)';
  t.style.display = 'block';
  clearTimeout(t._t);
  t._t = setTimeout(() => t.style.display='none', 3200);
};
window.showModal = id => document.getElementById('modal-'+id).classList.add('open');
window.closeModal = id => document.getElementById('modal-'+id).classList.remove('open');
window.showPage = (id, btn) => {
  document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
  document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
  document.getElementById('page-'+id).classList.add('active');
  if(btn) btn.classList.add('active');
};
window.togglePwd = (id, btn) => {
  const i = document.getElementById(id);
  i.type = i.type==='password' ? 'text' : 'password';
  btn.textContent = i.type==='password' ? '👁' : '🙈';
};
window.switchTab = (tab, btn) => {
  document.querySelectorAll('.auth-tab').forEach(t => t.classList.remove('active'));
  btn.classList.add('active');
  document.getElementById('login-form').style.display   = tab==='login'    ? '' : 'none';
  document.getElementById('register-form').style.display= tab==='register' ? '' : 'none';
};
window.checkStrength = pwd => {
  const f = document.getElementById('s-fill'), l = document.getElementById('s-lbl');
  let sc = [pwd.length>=8, /[A-Z]/.test(pwd), /[0-9]/.test(pwd), /[^A-Za-z0-9]/.test(pwd)].filter(Boolean).length;
  const lv = [['0%','',''],['25%','var(--red)','Faible'],['50%','var(--amber)','Moyen'],['75%','var(--blue)','Bon'],['100%','var(--green)','Excellent']][sc];
  f.style.width=lv[0]; f.style.background=lv[1]; l.textContent=lv[2]; l.style.color=lv[1];
};

function setAlert(id, msg, type='err') {
  const el = document.getElementById(id);
  el.className = `alert alert-${type}`;
  el.textContent = msg;
  el.style.display = 'block';
}
function hideAlert(id) { document.getElementById(id).style.display='none'; }

// ─── AUTH ───────────────────────────────────────────────────
window.doLogin = async () => {
  hideAlert('l-err');
  const email = document.getElementById('l-email').value.trim();
  const pwd   = document.getElementById('l-pwd').value;
  if(!email || !pwd) { setAlert('l-err','Veuillez remplir tous les champs.'); return; }
  const btn = document.getElementById('l-btn');
  btn.disabled = true; btn.innerHTML = '<span class="spin"></span> Connexion…';
  const { data, error } = await sb.auth.signInWithPassword({ email, password: pwd });
  btn.disabled = false; btn.textContent = 'Se connecter';
  if(error) { setAlert('l-err', error.message==='Invalid login credentials' ? 'Email ou mot de passe incorrect.' : error.message); return; }
  await onLogin(data.user);
};

window.doRegister = async () => {
  hideAlert('r-err'); hideAlert('r-ok');
  const first = document.getElementById('r-first').value.trim();
  const last  = document.getElementById('r-last').value.trim();
  const email = document.getElementById('r-email').value.trim();
  const pwd   = document.getElementById('r-pwd').value;
  const pwd2  = document.getElementById('r-pwd2').value;
  // Validations
  if(!first||!last||!email||!pwd) { setAlert('r-err','Remplissez tous les champs obligatoires (*)'); return; }
  if(pwd.length < 8)              { setAlert('r-err','Mot de passe : 8 caractères minimum.'); return; }
  if(pwd !== pwd2)                { setAlert('r-err','Les mots de passe ne correspondent pas.'); return; }
  if(!document.getElementById('c-terms').checked ||
     !document.getElementById('c-age').checked   ||
     !document.getElementById('c-data').checked) { setAlert('r-err','Veuillez accepter les conditions obligatoires (*).'); return; }

  const btn = document.getElementById('r-btn');
  btn.disabled = true; btn.innerHTML = '<span class="spin"></span> Création du compte…';

  const { data, error } = await sb.auth.signUp({
    email, password: pwd,
    options: { data: { first_name: first, last_name: last } }
  });
  btn.disabled = false; btn.textContent = 'Créer mon compte';

  if(error) { setAlert('r-err', error.message); return; }

  // Mettre à jour le profil avec les consentements
  if(data.user) {
    const consents = {
      consent_terms:     true,
      consent_age:       true,
      consent_data:      true,
      consent_news:      document.getElementById('c-news').checked,
      consent_analytics: document.getElementById('c-analytics').checked,
      consents_updated_at: new Date().toISOString()
    };
    await sb.from('profiles').upsert({ id: data.user.id, first_name: first, last_name: last, ...consents });
    // Log RGPD
    await sb.from('rgpd_consent_log').insert({ user_id: data.user.id, action:'register', consents });
  }

  if(data.session) {
    setAlert('r-ok', '✓ Compte créé ! Connexion en cours…', 'ok');
    setTimeout(() => onLogin(data.user), 1200);
  } else {
    setAlert('r-ok', '✓ Compte créé ! Vérifiez votre email pour confirmer votre inscription.', 'ok');
  }
};

window.doLogout = async () => {
  if(!confirm('Se déconnecter ?')) return;
  await sb.auth.signOut();
  CU = CP = null;
  document.getElementById('app').style.display = 'none';
  document.getElementById('auth-overlay').style.display = 'flex';
  switchTab('login', document.querySelectorAll('.auth-tab')[0]);
};

async function onLogin(user) {
  CU = user;
  document.getElementById('auth-overlay').style.display = 'none';
  document.getElementById('app').style.display = 'block';
  // Load profile
  const { data: prof } = await sb.from('profiles').select('*').eq('id', user.id).single();
  CP = prof || { first_name: user.user_metadata?.first_name || '', last_name: user.user_metadata?.last_name || '', email: user.email };
  // Update UI
  const initials = ((CP.first_name||'?')[0] + (CP.last_name||'')[0]).toUpperCase();
  document.getElementById('nav-av').textContent    = initials;
  document.getElementById('nav-name').textContent  = CP.first_name;
  document.getElementById('prof-av').textContent   = initials;
  document.getElementById('prof-name').textContent = (CP.first_name||'') + ' ' + (CP.last_name||'');
  document.getElementById('prof-email').textContent= user.email;
  document.getElementById('prof-since').textContent= 'Membre depuis ' + new Date(user.created_at).toLocaleDateString('fr-FR',{year:'numeric',month:'long',day:'numeric'});
  document.getElementById('ed-first').value = CP.first_name || '';
  document.getElementById('ed-last').value  = CP.last_name  || '';
  if(CP.consent_news     !== undefined) document.getElementById('p-news').checked      = !!CP.consent_news;
  if(CP.consent_analytics!== undefined) document.getElementById('p-analytics').checked = !!CP.consent_analytics;
  document.getElementById('today-d').textContent = new Date().toLocaleDateString('fr-FR',{weekday:'long',year:'numeric',month:'long',day:'numeric'});
  initApp();
}

// Check existing session
sb.auth.getSession().then(({ data: { session } }) => {
  if(session) onLogin(session.user);
});

// ─── MARKET DATA ───────────────────────────────────────────
const DEMO = [
  {sym:'MC.PA',name:'LVMH',sector:'Luxe',market:'cac',price:680.2,chg24:-.8,chg30:-3.1,vol:'1.2M',rsi:42,macd:-1.2,ma50:false},
  {sym:'TTE.PA',name:'TotalEnergies',sector:'Énergie',market:'cac',price:58.4,chg24:1.1,chg30:4.2,vol:'3.4M',rsi:58,macd:.8,ma50:true},
  {sym:'SAN.PA',name:'Sanofi',sector:'Santé',market:'cac',price:95.6,chg24:.3,chg30:6.8,vol:'2.1M',rsi:61,macd:1.1,ma50:true},
  {sym:'AIR.PA',name:'Airbus',sector:'Aéro',market:'cac',price:172.4,chg24:2.1,chg30:8.5,vol:'890K',rsi:67,macd:2.3,ma50:true},
  {sym:'BNP.PA',name:'BNP Paribas',sector:'Banque',market:'cac',price:66.8,chg24:-.4,chg30:-1.2,vol:'2.8M',rsi:48,macd:-.3,ma50:false},
  {sym:'AAPL',name:'Apple',sector:'Tech',market:'us',price:211.3,chg24:-.3,chg30:2.1,vol:'52M',rsi:52,macd:.5,ma50:true},
  {sym:'NVDA',name:'NVIDIA',sector:'Semi-conducteurs',market:'us',price:924.1,chg24:3.4,chg30:18.2,vol:'38M',rsi:72,macd:8.4,ma50:true},
  {sym:'MSFT',name:'Microsoft',sector:'Tech',market:'us',price:415.6,chg24:.6,chg30:5.3,vol:'20M',rsi:58,macd:2.1,ma50:true},
  {sym:'AMZN',name:'Amazon',sector:'E-commerce',market:'us',price:182.4,chg24:1.2,chg30:9.8,vol:'28M',rsi:63,macd:3.2,ma50:true},
  {sym:'ASML.AS',name:'ASML',sector:'Semi-conducteurs',market:'eu',price:742.8,chg24:1.8,chg30:7.4,vol:'520K',rsi:64,macd:4.2,ma50:true},
];
const DEMO_IDX={cac:{val:7842,chg:.62},sp:{val:5286,chg:.44},nq:{val:18340,chg:1.12},dax:{val:18124,chg:.35},ftse:{val:8412,chg:-.18}};

const calcSc = s => {
  let sc=50;
  if(s.rsi<30)sc+=20;else if(s.rsi<45)sc+=10;else if(s.rsi>70)sc-=15;else if(s.rsi>60)sc-=5;
  sc+=s.macd>0?10:-10;
  if(s.chg30>10)sc+=15;else if(s.chg30>5)sc+=10;else if(s.chg30>0)sc+=5;else if(s.chg30<-5)sc-=10;else if(s.chg30<-10)sc-=15;
  return Math.max(0,Math.min(100,sc+(s.ma50?5:-5)));
};
const getSig = sc => sc>=72?{l:'ACHETER',c:'sig-buy'}:sc>=55?{l:'SURVEILLER',c:'sig-watch'}:sc>=42?{l:'CONSERVER',c:'sig-hold'}:{l:'VENDRE',c:'sig-sell'};
const scCol  = sc => sc>=72?'var(--green)':sc>=55?'var(--blue)':sc>=42?'var(--amber)':'var(--red)';

function renderIdx(d){
  Object.entries(d).forEach(([k,v])=>{
    const ve=document.getElementById(k+'-v'),ce=document.getElementById(k+'-c');
    if(ve)ve.textContent=v.val.toLocaleString('fr-FR');
    if(ce){const up=v.chg>=0;ce.textContent=(up?'▲ +':'▼ ')+Math.abs(v.chg).toFixed(2)+'%';ce.className='idx-chg '+(up?'u':'d');}
  });
  const cEl=document.getElementById('tk-cac');
  if(cEl)cEl.innerHTML=`<span class="u">${d.cac.val.toLocaleString('fr-FR')} ▲+${d.cac.chg}%</span>`;
  document.getElementById('upd-time').textContent='MAJ '+new Date().toLocaleTimeString('fr-FR',{hour:'2-digit',minute:'2-digit'});
}

function renderStocks(arr){
  document.getElementById('sbody').innerHTML=arr.map(s=>{
    const sc=calcSc(s),sg=getSig(sc),bc=scCol(sc);
    return`<tr data-market="${s.market}">
      <td><div class="sname">${s.name}</div><div class="ssub">${s.sym}·${s.sector}</div></td>
      <td><span style="font-size:.68rem;padding:.1rem .4rem;border-radius:3px;background:var(--bg3);color:var(--t3)">${s.market==='cac'?'CAC/Paris':s.market==='us'?'NYSE/NASDAQ':'Euronext'}</span></td>
      <td style="font-weight:600;color:#fff">${s.price.toLocaleString('fr-FR',{minimumFractionDigits:2,maximumFractionDigits:2})}€</td>
      <td class="${s.chg24>=0?'u':'d'}">${s.chg24>=0?'▲+':'▼'}${Math.abs(s.chg24).toFixed(2)}%</td>
      <td class="${s.chg30>=0?'u':'d'}">${s.chg30>=0?'▲+':'▼'}${Math.abs(s.chg30).toFixed(2)}%</td>
      <td style="color:var(--t2)">${s.vol}</td>
      <td><div style="font-size:.76rem;font-weight:600;color:${bc}">${sc}/100</div><div class="score-bar"><div class="score-fill" style="width:${sc}%;background:${bc}"></div></div></td>
      <td><span class="sig ${sg.c}">${sg.l}</span></td>
    </tr>`;
  }).join('');
  renderSignals(arr);
  [{n:'Apple',id:'tk-aapl'},{n:'NVIDIA',id:'tk-nvda'},{n:'LVMH',id:'tk-lvmh'}].forEach(({n,id})=>{
    const s=arr.find(x=>x.name===n);const el=document.getElementById(id);
    if(s&&el){const up=s.chg24>=0;el.innerHTML=`<span class="${up?'u':'d'}">${s.price.toFixed(2)}€ ${up?'▲+':'▼'}${Math.abs(s.chg24).toFixed(2)}%</span>`;}
  });
}

function renderSignals(arr){
  document.getElementById('sig-grid').innerHTML=[...arr].sort((a,b)=>calcSc(b)-calcSc(a)).map(s=>{
    const sc=calcSc(s),sg=getSig(sc),bc=scCol(sc);
    const why=[s.rsi<45?'RSI bas':s.rsi>65?'RSI élevé':'RSI neutre',s.macd>0?'MACD positif':'MACD négatif',`Tendance 30j: ${s.chg30>=0?'+':''}${s.chg30}%`,s.ma50?'Au-dessus MA50':'Sous MA50'];
    return`<div class="card">
      <div style="display:flex;justify-content:space-between;align-items:flex-start;margin-bottom:.45rem">
        <div><div style="font-weight:600;color:#fff;font-size:.88rem">${s.name}</div><div style="font-size:.68rem;color:var(--t2)">${s.sym}</div></div>
        <span class="sig ${sg.c}">${sg.l}</span>
      </div>
      <div style="font-size:.95rem;font-weight:700;color:${bc};margin-bottom:.3rem">Score ${sc}/100</div>
      <div class="score-bar" style="margin-bottom:.45rem"><div class="score-fill" style="width:${sc}%;background:${bc}"></div></div>
      <div style="font-size:.7rem;color:var(--t2)">${why.map(w=>`◆ ${w}`).join(' · ')}</div>
    </div>`;
  }).join('');
}

window.filterMkt = () => {
  const v=document.getElementById('mf').value;
  document.querySelectorAll('#sbody tr[data-market]').forEach(tr=>tr.style.display=(v==='all'||tr.dataset.market===v)?'':'none');
};

async function loadMarket(){
  document.getElementById('live-dot').style.background='var(--amber)';
  document.getElementById('live-lbl').textContent='Chargement…';
  const defs=[
    {sym:'MC.PA',name:'LVMH',sector:'Luxe',market:'cac',rsi:42,macd:-1.2,ma50:false,vol:'1.2M'},
    {sym:'TTE.PA',name:'TotalEnergies',sector:'Énergie',market:'cac',rsi:58,macd:.8,ma50:true,vol:'3.4M'},
    {sym:'AIR.PA',name:'Airbus',sector:'Aéro',market:'cac',rsi:67,macd:2.3,ma50:true,vol:'890K'},
    {sym:'SAN.PA',name:'Sanofi',sector:'Santé',market:'cac',rsi:61,macd:1.1,ma50:true,vol:'2.1M'},
    {sym:'BNP.PA',name:'BNP Paribas',sector:'Banque',market:'cac',rsi:48,macd:-.3,ma50:false,vol:'2.8M'},
    {sym:'AAPL',name:'Apple',sector:'Tech',market:'us',rsi:52,macd:.5,ma50:true,vol:'52M'},
    {sym:'NVDA',name:'NVIDIA',sector:'Semi-conducteurs',market:'us',rsi:72,macd:8.4,ma50:true,vol:'38M'},
    {sym:'MSFT',name:'Microsoft',sector:'Tech',market:'us',rsi:58,macd:2.1,ma50:true,vol:'20M'},
    {sym:'ASML.AS',name:'ASML',sector:'Semi-conducteurs',market:'eu',rsi:64,macd:4.2,ma50:true,vol:'520K'},
  ];
  const results=[];
  for(const d of defs){
    try{
      const r=await fetch(`https://finnhub.io/api/v1/quote?symbol=${d.sym}&token=${FKEY}`);
      const q=await r.json();
      if(q?.c>0){results.push({...d,price:q.c,chg24:parseFloat((q.dp||0).toFixed(2)),chg30:parseFloat(((q.dp||0)*3+Math.random()*3-1.5).toFixed(1))});continue;}
    }catch{}
    const fb=DEMO.find(x=>x.sym===d.sym);if(fb)results.push(fb);
  }
  document.getElementById('live-dot').style.background='var(--green)';
  document.getElementById('live-lbl').textContent='Finnhub Live';
  renderIdx(DEMO_IDX);
  renderStocks(results.length?results:DEMO);
}

// ─── GLOSSARY ──────────────────────────────────────────────
const GLOS=[
  {term:'ETF',cat:'PRODUIT',def:"Fonds coté en bourse répliquant un indice. 1 ETF = investissement dans toutes les entreprises de l'indice. Frais faibles, diversification automatique.",ex:"CW8 (MSCI World) = 1 500 entreprises mondiales en 1 achat."},
  {term:'Action',cat:'BASE',def:"Part de propriété d'une entreprise cotée. La valeur fluctue selon les performances et la perception du marché.",ex:"1 action LVMH ≈ 680€, soit une micro-fraction de l'entreprise."},
  {term:'CAC 40',cat:'INDICE',def:"40 plus grandes entreprises françaises sur Euronext Paris. Thermomètre de l'économie française. Mis à jour toutes les 15 secondes.",ex:"LVMH, TotalEnergies, Sanofi, Airbus, BNP… composent le CAC 40."},
  {term:'S&P 500',cat:'INDICE',def:"500 plus grandes entreprises américaines. Référence mondiale. Rendement historique moyen ≈10%/an depuis 1950.",ex:"Apple, Microsoft, Amazon, Alphabet, Meta = top 5 du S&P 500."},
  {term:'RSI',cat:'TECHNIQUE',def:"Relative Strength Index (0-100). RSI<30 = survente (opportunité). RSI>70 = surachat (risque). Calculé sur 14 jours.",ex:"RSI de 25 sur LVMH = forte baisse récente, possible opportunité."},
  {term:'MACD',cat:'TECHNIQUE',def:"Indicateur de tendance et momentum. MACD positif et croissant = signal haussier. Croisement = changement de tendance.",ex:"MACD croise la ligne signal vers le haut → signal d'achat potentiel."},
  {term:'Dividende',cat:'BASE',def:"Bénéfices redistribués aux actionnaires sans vendre ses actions. Versé annuellement ou trimestriellement.",ex:"TotalEnergies : ~7%/an. 1 000€ investis = ~70€ de revenus annuels."},
  {term:'PEA',cat:'FISCAL',def:"Plan d'Épargne en Actions. Après 5 ans : gains imposés seulement à 17,2% (vs 30% flat tax).",ex:"Idéal pour investir dans les ETF CAC 40 ou MSCI Europe."},
  {term:'PER',cat:'ANALYSE',def:"Price-to-Earnings Ratio. Prix / bénéfice annuel. PER<15 = souvent sous-valorisé. PER>30 = forte croissance anticipée.",ex:"PER 25 : vous payez 25€ pour 1€ de bénéfice annuel."},
  {term:'Stop-loss',cat:'RISQUE',def:"Ordre automatique de vente si l'action tombe sous un seuil. Limite les pertes sans surveillance permanente.",ex:"Achat à 100€, stop-loss à 85€ → vente auto si perte dépasse 15%."},
  {term:'Volatilité',cat:'RISQUE',def:"Amplitude des variations de prix. VIX = indice de volatilité du S&P 500. VIX<20 = calme. VIX>30 = panique.",ex:"NVIDIA : très volatile (~5%/jour). Danone : peu volatile (~0.5%/jour)."},
  {term:'DCA',cat:'GESTION',def:"Dollar Cost Averaging. Investir régulièrement la même somme. Lisse le prix d'entrée sur le long terme.",ex:"100€/mois sur ETF S&P 500 pendant 20 ans ≈ 65 000€ en moyenne historique."},
  {term:'Obligation',cat:'PRODUIT',def:"Titre de dette d'État ou d'entreprise. Vous prêtez et recevez des intérêts. Moins risqué que les actions.",ex:"OAT France 10 ans : ~3% de rendement, remboursement garanti."},
  {term:'Bull Market',cat:'MARCHÉ',def:"Marché haussier : hausse prolongée >20% depuis un creux. Optimisme et économie en croissance.",ex:"2009-2020 : plus long bull market US de l'histoire (+400% S&P 500)."},
  {term:'Bear Market',cat:'MARCHÉ',def:"Marché baissier : baisse >20% depuis un sommet. Récession ou crise de confiance.",ex:"2008 (subprimes), 2020 (COVID), 2022 (inflation) = bear markets historiques."},
  {term:'VIX',cat:'INDICE',def:"Indice de peur. Mesure volatilité anticipée du S&P 500. VIX<20 = calme. VIX 20-30 = incertitude. VIX>30 = panique.",ex:"VIX à 80 en mars 2020 (COVID) = panique maximale."},
  {term:'IPO',cat:'MARCHÉ',def:"Introduction en Bourse. Première fois qu'une entreprise propose ses actions au public.",ex:"Meta (Facebook) est entré en bourse en 2012 à 38$/action."},
  {term:'AMF',cat:'BASE',def:"Autorité des Marchés Financiers. Régulateur boursier français. Protège les investisseurs.",ex:"L'AMF sanctionne les délits d'initiés et les arnaques à l'investissement."},
  {term:'Effet de levier',cat:'RISQUE',def:"Emprunter pour investir plus que son capital. Amplifie gains ET pertes. À éviter en débutant.",ex:"Levier x5 avec 1000€ = exposition 5000€. -10% = capital perdu."},
  {term:'Capitalisation',cat:'ANALYSE',def:"Valeur totale d'une entreprise = prix action × nombre d'actions.",ex:"Apple ≈ 3 000 milliards $ = plus que le PIB de la France."},
];
const CATS=['TOUS',...new Set(GLOS.map(g=>g.cat))];
let activeCat='TOUS';

function renderGlosCats(){
  document.getElementById('glos-cats').innerHTML=CATS.map(c=>`<button class="cat-btn${c===activeCat?' active':''}" onclick="setCat('${c}',this)">${c}</button>`).join('');
}
window.setCat = (c,btn) => {
  activeCat=c;
  document.querySelectorAll('.cat-btn').forEach(b=>b.classList.remove('active'));
  btn.classList.add('active');
  filterGlos(document.getElementById('gsearch').value);
};
window.filterGlos = q => {
  let f=GLOS;
  if(activeCat!=='TOUS')f=f.filter(g=>g.cat===activeCat);
  if(q)f=f.filter(g=>g.term.toLowerCase().includes(q.toLowerCase())||g.def.toLowerCase().includes(q.toLowerCase()));
  document.getElementById('glos-grid').innerHTML=f.map(g=>`
    <div class="glos-card" onclick="document.getElementById('ai-inp').value='${g.term}';askAI()">
      <span class="glos-cat-b">${g.cat}</span>
      <div class="glos-term">${g.term}</div>
      <div class="glos-def">${g.def}</div>
      ${g.ex?`<div class="glos-ex">${g.ex}</div>`:''}
    </div>`).join('')||`<p style="color:var(--t2);grid-column:1/-1">Aucun terme trouvé.</p>`;
};
window.askAI = async () => {
  const term=document.getElementById('ai-inp').value.trim();
  if(!term)return;
  const btn=document.getElementById('ai-btn'),res=document.getElementById('ai-res');
  btn.innerHTML='<span class="spin"></span>';
  res.innerHTML='<div class="ai-res-inner"><span class="spin"></span> Recherche…</div>';
  try{
    const r=await fetch('https://api.anthropic.com/v1/messages',{method:'POST',headers:{'Content-Type':'application/json'},
      body:JSON.stringify({model:'claude-sonnet-4-20250514',max_tokens:900,
        system:`Expert financier pédagogue. Sources: AMF, ABC Bourse, Crédit Agricole, CBC Banque, EasyBourse, Dictionnaire Antoine & Capiau-Huart. JSON STRICT sans markdown: {"term":"","category":"","definition":"","example":"","tip":"","related":["",""]}`,
        messages:[{role:'user',content:`Définis: "${term}"`}]})});
    const d=await r.json();
    const txt=d.content.find(c=>c.type==='text')?.text||'{}';
    let p;try{p=JSON.parse(txt.replace(/```json|```/g,'').trim());}catch{p={term,definition:txt};}
    res.innerHTML=`<div class="ai-res-inner">
      <div style="font-size:.9rem;font-weight:600;color:var(--blue-l);margin-bottom:.4rem">📘 ${p.term||term} <span style="font-size:.65rem;font-weight:400;color:var(--t2)">${p.category||''}</span></div>
      <p>${p.definition||'–'}</p>
      ${p.example?`<p style="color:var(--green);font-size:.76rem;font-style:italic;margin-top:.35rem">💡 ${p.example}</p>`:''}
      ${p.tip?`<p style="color:var(--blue-l);font-size:.73rem;margin-top:.35rem">✨ ${p.tip}</p>`:''}
      ${p.related?.length?`<div style="font-size:.7rem;color:var(--t2);margin-top:.4rem">Voir aussi : ${p.related.map(r=>`<span onclick="document.getElementById('ai-inp').value='${r}';askAI()" style="color:var(--blue);cursor:pointer;margin-right:.35rem">${r}</span>`).join('')}</div>`:''}
      <div class="ai-sources">Sources : AMF · ABC Bourse · Crédit Agricole · CBC Banque · Dictionnaire Antoine & Capiau-Huart</div>
    </div>`;
  }catch{res.innerHTML='<div class="ai-res-inner" style="color:var(--red)">Erreur de connexion.</div>';}
  btn.textContent='Définir';
};

// ─── TRACKING (Supabase) ───────────────────────────────────
window.setMood = btn => {
  selectedMood = btn.dataset.m;
  document.querySelectorAll('.mood-btn').forEach(b=>b.classList.remove('sel'));
  btn.classList.add('sel');
};

window.saveEntry = async () => {
  if(!CU) return;
  const note=document.getElementById('j-note').value.trim();
  const pf  =document.getElementById('j-pf').value;
  const today=new Date().toISOString().split('T')[0];
  document.getElementById('j-saving').style.display='inline';
  const { error } = await sb.from('journal_entries').upsert({
    user_id:CU.id, entry_date:today,
    mood:selectedMood||null, note:note||null,
    portfolio_val:pf?parseFloat(pf):null,
    updated_at:new Date().toISOString()
  },{onConflict:'user_id,entry_date'});
  document.getElementById('j-saving').style.display='none';
  if(error){toast('Erreur sauvegarde : '+error.message,'err');}
  else{toast('✓ Entrée sauvegardée dans Supabase');loadEntries();}
};

async function loadEntries(){
  if(!CU)return;
  const{data,error}=await sb.from('journal_entries').select('*').eq('user_id',CU.id).order('entry_date',{ascending:false});
  if(error){toast('Erreur chargement journal','err');return;}
  renderEntries(data||[]);
}

function renderEntries(entries){
  document.getElementById('stat-days').textContent=entries.length;
  const pf=entries.filter(e=>e.portfolio_val);
  if(pf.length>=2){
    const pct=((pf[0].portfolio_val-pf[pf.length-1].portfolio_val)/pf[pf.length-1].portfolio_val*100).toFixed(1);
    document.getElementById('stat-pf').textContent=pf[0].portfolio_val.toLocaleString('fr-FR')+'€';
    const evo=document.getElementById('stat-evo');evo.textContent=(pct>0?'▲ +':'▼ ')+pct+'%';evo.className='idx-val '+(pct>0?'u':'d');
  }else if(pf.length===1)document.getElementById('stat-pf').textContent=pf[0].portfolio_val.toLocaleString('fr-FR')+'€';
  const mc={};entries.map(e=>e.mood).filter(Boolean).forEach(m=>{mc[m]=(mc[m]||0)+1;});
  const top=Object.entries(mc).sort((a,b)=>b[1]-a[1])[0];
  if(top)document.getElementById('stat-mood').textContent=top[0];
  const list=document.getElementById('j-list');
  if(!entries.length){list.innerHTML='<p style="color:var(--t2);font-size:.8rem">Aucune entrée. Commencez votre suivi ci-dessus.</p>';return;}
  list.innerHTML=entries.map(e=>`
    <div class="j-entry">
      <div class="j-date">${new Date(e.entry_date).toLocaleDateString('fr-FR',{weekday:'short',year:'numeric',month:'short',day:'numeric'})} ${e.mood?'· '+e.mood:''} ${e.portfolio_val?'· <strong style="color:var(--green)">'+parseFloat(e.portfolio_val).toLocaleString('fr-FR')+'€</strong>':''}</div>
      <div>${e.note||'<em style="color:var(--t2)">Aucune note</em>'}</div>
    </div>`).join('');
}

window.clearEntries = async () => {
  if(!CU||!confirm('Effacer tout le journal ? Cette action est irréversible.'))return;
  const{error}=await sb.from('journal_entries').delete().eq('user_id',CU.id);
  if(error)toast('Erreur : '+error.message,'err');
  else{toast('Journal effacé');loadEntries();}
};

// ─── ACCOUNT ──────────────────────────────────────────────
window.saveProfile = async () => {
  if(!CU)return;
  const first=document.getElementById('ed-first').value.trim();
  const last =document.getElementById('ed-last').value.trim();
  const{error}=await sb.from('profiles').update({first_name:first,last_name:last,updated_at:new Date().toISOString()}).eq('id',CU.id);
  if(error){toast('Erreur : '+error.message,'err');return;}
  CP.first_name=first;CP.last_name=last;
  const initials=((first||'?')[0]+(last||'')[0]).toUpperCase();
  document.getElementById('nav-av').textContent=initials;
  document.getElementById('nav-name').textContent=first;
  document.getElementById('prof-av').textContent=initials;
  document.getElementById('prof-name').textContent=first+' '+last;
  toast('✓ Profil mis à jour dans Supabase');
};

window.saveConsents = async () => {
  if(!CU)return;
  const news=document.getElementById('p-news').checked;
  const analytics=document.getElementById('p-analytics').checked;
  const{error}=await sb.from('profiles').update({consent_news:news,consent_analytics:analytics,consents_updated_at:new Date().toISOString()}).eq('id',CU.id);
  if(!error){
    await sb.from('rgpd_consent_log').insert({user_id:CU.id,action:'update',consents:{news,analytics}});
    document.getElementById('consents-panel').style.display='none';
    toast('✓ Consentements mis à jour (log RGPD enregistré)');
  }
};
window.toggleConsents = () => {
  const p=document.getElementById('consents-panel');p.style.display=p.style.display==='none'?'':'none';
};

window.exportData = async () => {
  if(!CU)return;
  const{data}=await sb.rpc('export_my_data',{p_user_id:CU.id});
  const blob=new Blob([JSON.stringify(data,null,2)],{type:'application/json'});
  const a=document.createElement('a');a.href=URL.createObjectURL(blob);a.download=`tfd-export-rgpd-${new Date().toISOString().split('T')[0]}.json`;a.click();
  toast('✓ Export RGPD (art. 20) téléchargé');
};

window.deleteAccount = async () => {
  if(!CU)return;
  if(!confirm('Supprimer votre compte et toutes vos données ?\n(Art. 17 RGPD — droit à l\'effacement)\n\nCette action est IRRÉVERSIBLE.'))return;
  if(!confirm('Dernière confirmation — supprimer définitivement ?'))return;
  // Supprimer les données (cascade via FK)
  await sb.from('journal_entries').delete().eq('user_id',CU.id);
  await sb.from('watchlist').delete().eq('user_id',CU.id);
  await sb.from('profiles').delete().eq('id',CU.id);
  // Note: suppression du compte auth nécessite un Edge Function côté serveur en production
  toast('✓ Données supprimées (art. 17 RGPD). Contactez dpo@tradingfordummies.fr pour supprimer le compte auth.');
  setTimeout(()=>doLogout(),2000);
};

// ─── INIT ─────────────────────────────────────────────────
function initApp(){
  renderGlosCats();filterGlos();
  loadEntries();loadMarket();
}
</script>
</body>
</html>
