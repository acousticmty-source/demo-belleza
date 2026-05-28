<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Beauty Studio System</title>
  <meta name="description" content="Sistema de organización, citas, confirmaciones, apartados y seguimiento para negocios de belleza que trabajan por WhatsApp." />
  <style>
    :root{
      --white:#fffdfb;--nude:#f8eee8;--nude2:#f2ded3;--rose:#d89aa5;--roseDark:#9d5867;
      --beige:#ead8c8;--black:#211b1b;--muted:#766360;--gold:#c8a35d;
      --line:rgba(33,27,27,.12);--shadow:0 24px 80px rgba(62,38,35,.13);
      --soft:0 14px 38px rgba(62,38,35,.09);--max:1160px;--radius:22px;
    }
    *{box-sizing:border-box}html{scroll-behavior:smooth}
    body{
      margin:0;font-family:Inter,ui-sans-serif,system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;
      color:var(--black);letter-spacing:0;background:
      radial-gradient(circle at top left,rgba(216,154,165,.22),transparent 34rem),
      linear-gradient(180deg,var(--white) 0%,var(--nude) 48%,#fff9f5 100%);
    }
    a{color:inherit;text-decoration:none}button,a.button{font:inherit}.site{overflow:hidden}
    .container{width:min(var(--max),calc(100% - 40px));margin:0 auto}
    .nav{position:sticky;top:0;z-index:20;border-bottom:1px solid rgba(33,27,27,.08);background:rgba(255,253,251,.86);backdrop-filter:blur(18px)}
    .nav-inner{min-height:74px;display:flex;align-items:center;justify-content:space-between;gap:22px}
    .brand{display:inline-flex;align-items:center;gap:10px;font-weight:760;min-width:max-content}
    .brand-mark{width:34px;height:34px;border-radius:50%;background:linear-gradient(135deg,#211b1b,#9f7472);color:#fff8f1;display:grid;place-items:center;font-family:Georgia,serif;font-size:17px;box-shadow:0 9px 24px rgba(33,27,27,.16)}
    .nav-links{display:flex;align-items:center;gap:18px;color:#6f5d5a;font-size:14px}.nav-links a:hover{color:var(--black)}
    .button{display:inline-flex;align-items:center;justify-content:center;min-height:46px;padding:0 20px;border-radius:999px;border:1px solid transparent;cursor:pointer;font-weight:760;text-transform:lowercase;transition:.2s;white-space:nowrap}
    .button:hover{transform:translateY(-2px)}.button-primary{background:var(--black);color:#fff8f2;box-shadow:0 16px 34px rgba(33,27,27,.18)}
    .button-secondary{background:#fff9f5;color:var(--black);border-color:rgba(33,27,27,.12);box-shadow:var(--soft)}
    .button-gold{background:linear-gradient(135deg,#d7ba75,var(--gold));color:#211b1b;box-shadow:0 18px 38px rgba(200,163,93,.22)}
    .hero{padding:86px 0 76px}.hero-grid{display:grid;grid-template-columns:minmax(0,1.02fr) minmax(360px,.78fr);gap:54px;align-items:center}
    .eyebrow{display:inline-flex;align-items:center;gap:10px;color:var(--roseDark);font-weight:760;font-size:14px;margin-bottom:22px}
    .eyebrow:before{content:"";width:34px;height:1px;background:var(--gold)}
    h1,h2,h3,p{margin-top:0}h1{font-family:Georgia,"Times New Roman",serif;font-size:clamp(42px,7vw,78px);line-height:.96;margin-bottom:24px;max-width:790px;letter-spacing:0}
    h2{font-family:Georgia,"Times New Roman",serif;font-size:clamp(34px,4.6vw,54px);line-height:1;margin-bottom:0;max-width:720px;letter-spacing:0}
    .hero-copy{font-size:clamp(18px,2.3vw,23px);line-height:1.55;color:#5f4d4a;max-width:760px;margin-bottom:26px}
    .hero-points{display:flex;flex-wrap:wrap;gap:10px;margin-bottom:30px}.point{display:inline-flex;align-items:center;gap:8px;min-height:36px;padding:0 13px;border-radius:999px;background:rgba(255,255,255,.68);border:1px solid rgba(33,27,27,.08);color:#5f4d4a;font-size:14px;box-shadow:0 10px 26px rgba(62,38,35,.06)}
    .check{color:var(--gold);font-weight:900}.hero-actions{display:flex;align-items:center;gap:16px;flex-wrap:wrap}.microcopy{margin:14px 0 0;color:var(--muted);font-size:14px}
    .phone-card{position:relative;padding:18px;border-radius:34px;background:linear-gradient(150deg,rgba(255,253,251,.88),rgba(242,222,211,.72));box-shadow:var(--shadow);border:1px solid rgba(255,255,255,.75)}
    .phone-screen{position:relative;border-radius:26px;background:#fffdfb;border:1px solid rgba(33,27,27,.1);padding:24px;min-height:520px;overflow:hidden}
    .screen-top{display:flex;justify-content:space-between;align-items:center;margin-bottom:22px;color:var(--muted);font-size:13px;font-weight:700}
    .screen-dots{display:flex;gap:5px}.screen-dots span{width:7px;height:7px;border-radius:50%;background:var(--beige)}
    .stat-row{display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-bottom:18px}.stat{min-height:82px;padding:14px;border-radius:18px;background:var(--nude);border:1px solid rgba(33,27,27,.07)}
    .stat strong{display:block;font-size:20px;margin-bottom:6px}.stat span{color:var(--muted);font-size:12px;line-height:1.35}
    .appointment-list{display:grid;gap:12px}.appointment{padding:15px;border-radius:18px;background:#fff9f5;border:1px solid rgba(33,27,27,.09);box-shadow:0 10px 22px rgba(62,38,35,.05)}
    .appointment-top{display:flex;justify-content:space-between;gap:16px;margin-bottom:8px;font-weight:760}.appointment small{color:var(--muted)}
    .status{display:inline-flex;align-items:center;min-height:26px;padding:0 10px;border-radius:999px;background:rgba(216,154,165,.17);color:var(--roseDark);font-size:12px;font-weight:780;white-space:nowrap}
    .screen-note{position:absolute;left:24px;right:24px;bottom:24px;padding:18px;border-radius:20px;background:linear-gradient(135deg,#211b1b,#4a3331);color:#fff8f2;box-shadow:0 18px 42px rgba(33,27,27,.24)}
    .screen-note span{display:block;color:#e4c777;font-weight:800;margin-bottom:6px}.screen-note p{margin:0;color:rgba(255,248,242,.84);line-height:1.45;font-size:14px}
    section{padding:78px 0}.section-head{display:flex;align-items:end;justify-content:space-between;gap:28px;margin-bottom:34px}.section-copy{color:var(--muted);line-height:1.65;font-size:17px;max-width:470px;margin-bottom:0}
    .flow-panel,.demo-panel{border-radius:var(--radius);background:rgba(255,253,251,.76);border:1px solid rgba(33,27,27,.09);box-shadow:var(--shadow);padding:28px}
    .flow-grid{display:grid;grid-template-columns:.9fr 1.1fr;gap:24px}.chat{background:#fff9f5;border:1px solid rgba(33,27,27,.08);border-radius:20px;padding:20px;display:grid;align-content:start;gap:13px;min-height:360px}
    .bubble{max-width:86%;padding:13px 15px;border-radius:18px;line-height:1.45;font-size:15px;box-shadow:0 10px 20px rgba(62,38,35,.05)}
    .bubble.client{background:#fff;border:1px solid var(--line);justify-self:start}.bubble.system{background:var(--black);color:#fff8f2;justify-self:end}
    .step-grid{display:grid;grid-template-columns:repeat(2,1fr);gap:14px}.mini-step{min-height:112px;padding:18px;border-radius:18px;background:#fffdfb;border:1px solid rgba(33,27,27,.09)}
    .mini-step span{display:inline-flex;width:30px;height:30px;align-items:center;justify-content:center;border-radius:50%;background:var(--nude2);font-weight:840;margin-bottom:13px}
    .mini-step h3{margin-bottom:7px;font-size:16px}.mini-step p,.demo-card p,.benefit p{margin:0;color:var(--muted);line-height:1.5;font-size:15px}.sub-note{margin:18px 0 0;color:var(--muted);line-height:1.6;font-size:15px}
    .compare{background:linear-gradient(180deg,rgba(255,253,251,.2),rgba(242,222,211,.5))}.compare-grid{display:grid;grid-template-columns:repeat(2,1fr);gap:22px}
    .compare-card,.benefit,.brand-chat,.implementation-step{border-radius:var(--radius);background:rgba(255,253,251,.78);border:1px solid rgba(33,27,27,.09);box-shadow:var(--soft)}
    .compare-card{padding:28px}.compare-card.after{background:linear-gradient(145deg,#fffdfb,#f7ebe5);border-color:rgba(200,163,93,.25)}.compare-card h3{font-family:Georgia,"Times New Roman",serif;font-size:30px;margin-bottom:18px}
    .clean-list{list-style:none;padding:0;margin:0;display:grid;gap:12px;color:#594744}.clean-list li{display:flex;gap:10px;line-height:1.45}.clean-list li:before{content:"•";color:var(--gold);font-size:22px;line-height:.9}
    .benefit-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:16px}.benefit{min-height:176px;padding:22px}.icon{width:40px;height:40px;border-radius:50%;display:grid;place-items:center;margin-bottom:18px;background:linear-gradient(135deg,rgba(216,154,165,.28),rgba(200,163,93,.24));font-weight:900}.benefit h3{margin-bottom:9px;font-size:18px}
    .demo-panel{display:grid;grid-template-columns:minmax(0,.85fr) minmax(0,1.15fr);gap:24px;align-items:start;background:linear-gradient(145deg,rgba(255,253,251,.86),rgba(242,222,211,.68))}
    .demo-intro{position:sticky;top:100px}.demo-intro h3{font-family:Georgia,"Times New Roman",serif;font-size:31px;line-height:1.05;margin-bottom:14px}.demo-intro p{color:var(--muted);line-height:1.6;margin-bottom:22px}
    .demo-steps{display:grid;gap:12px}.demo-card{opacity:.42;transform:translateY(8px);padding:18px;border-radius:18px;background:#fffdfb;border:1px solid rgba(33,27,27,.09);transition:.32s}.demo-card.is-active{opacity:1;transform:translateY(0);border-color:rgba(200,163,93,.5);box-shadow:0 16px 34px rgba(62,38,35,.11)}.demo-card strong{display:block;margin-bottom:7px;text-transform:lowercase}
    .message-preview{display:none;margin-top:16px;padding:18px;border-radius:18px;background:#211b1b;color:#fff8f2;line-height:1.55;box-shadow:0 16px 36px rgba(33,27,27,.21)}.message-preview.is-visible{display:block;animation:floatIn .38s ease both}@keyframes floatIn{from{opacity:0;transform:translateY(10px)}to{opacity:1;transform:translateY(0)}}
    .brand-example{display:grid;grid-template-columns:1fr 1fr;gap:24px;align-items:center}.brand-chat{padding:24px}.chat-title{display:flex;align-items:center;justify-content:space-between;gap:16px;padding-bottom:15px;margin-bottom:16px;border-bottom:1px solid var(--line);font-weight:800}.chat-title span{color:var(--roseDark);font-size:13px}
    .detail-card{margin-top:14px;padding:18px;border-radius:18px;background:var(--nude);border:1px solid rgba(33,27,27,.08)}.detail-card h3{margin-bottom:12px;font-size:17px}.detail-row{display:flex;justify-content:space-between;gap:16px;padding:10px 0;border-top:1px solid rgba(33,27,27,.08);color:var(--muted)}.detail-row strong{color:var(--black);text-align:right}
    .implementation{background:rgba(255,253,251,.58)}.implementation-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:14px}.implementation-step{padding:22px;min-height:150px}.implementation-step span{color:var(--gold);font-weight:900;display:block;margin-bottom:12px}.implementation-step h3{font-size:17px;line-height:1.3;margin:0}
    .cta{padding-bottom:92px}.cta-panel{text-align:center;padding:54px 34px;border-radius:28px;background:linear-gradient(145deg,#211b1b,#4a3331);color:#fff8f2;box-shadow:0 30px 90px rgba(33,27,27,.28)}.cta-panel h2{margin-left:auto;margin-right:auto;margin-bottom:16px;color:#fff8f2}.cta-panel p{color:rgba(255,248,242,.76);line-height:1.65;max-width:640px;margin:0 auto 26px}.cta-actions{display:flex;justify-content:center;gap:14px;flex-wrap:wrap;margin-bottom:24px}.cta-points{display:flex;justify-content:center;flex-wrap:wrap;gap:12px;color:rgba(255,248,242,.78);font-size:14px}
    footer{padding:26px 0 40px;color:var(--muted);font-size:14px;text-align:center}
    @media(max-width:980px){.nav-links{display:none}.hero-grid,.flow-grid,.demo-panel,.brand-example{grid-template-columns:1fr}.hero{padding-top:62px}.phone-screen{min-height:470px}.demo-intro{position:static}.benefit-grid,.implementation-grid{grid-template-columns:repeat(2,1fr)}}
    @media(max-width:720px){.container{width:min(100% - 28px,var(--max))}.nav-inner{min-height:66px}.nav .button{display:none}h1{font-size:clamp(40px,13vw,56px)}section{padding:58px 0}.section-head{display:block}.section-copy{margin-top:14px}.hero-actions,.cta-actions{align-items:stretch;flex-direction:column}.button{width:100%}.phone-card{padding:12px;border-radius:28px}.phone-screen{padding:18px;min-height:510px}.stat-row,.step-grid,.compare-grid,.benefit-grid,.implementation-grid{grid-template-columns:1fr}.demo-panel,.flow-panel{padding:18px}.compare-card,.brand-chat{padding:20px}.screen-note{left:18px;right:18px;bottom:18px}}
  </style>
</head>
<body>
  <div class="site">
    <header class="nav">
      <div class="container nav-inner">
        <a class="brand" href="#inicio"><span class="brand-mark">B</span><span>beauty studio system</span></a>
        <nav class="nav-links">
          <a href="#funciona">cómo funciona</a><a href="#comparacion">antes / después</a><a href="#beneficios">beneficios</a><a href="#prueba">prueba</a><a href="#ejemplo">ejemplo</a>
        </nav>
        <a class="button button-primary" href="https://docs.google.com/forms/d/e/1FAIpQLSelGeyo0KYzDqdwdDPt39ZR_7MEL284yHuQdO_rMxXEgxJZ2Q/viewform" target="_blank" rel="noopener">iniciar solicitud</a>
      </div>
    </header>

    <main>
      <section class="hero" id="inicio">
        <div class="container hero-grid">
          <div>
            <div class="eyebrow">atención más ordenada, cálida y profesional</div>
            <h1>tu negocio puede verse mucho más profesional sin saturarte de mensajes.</h1>
            <p class="hero-copy">automatizamos citas, confirmaciones, apartados y seguimiento para negocios de belleza que trabajan por whatsapp.</p>
            <div class="hero-points">
              <span class="point"><span class="check">✓</span> menos mensajes repetidos</span>
              <span class="point"><span class="check">✓</span> citas más claras</span>
              <span class="point"><span class="check">✓</span> clientas mejor atendidas</span>
            </div>
            <div class="hero-actions">
              <a class="button button-primary" href="https://docs.google.com/forms/d/e/1FAIpQLSelGeyo0KYzDqdwdDPt39ZR_7MEL284yHuQdO_rMxXEgxJZ2Q/viewform" target="_blank" rel="noopener">iniciar solicitud</a>
              <a class="button button-secondary" href="https://wa.me/528116355035?text=Hola%2C%20quiero%20una%20propuesta%20para%20automatizar%20las%20citas%20y%20atenci%C3%B3n%20de%20mi%20negocio%20de%20belleza." target="_blank" rel="noopener">hablar por whatsapp</a>
            </div>
            <p class="microcopy">implementación personalizada, sin plataformas complicadas.</p>
          </div>

          <aside class="phone-card">
            <div class="phone-screen">
              <div class="screen-top"><span>agenda de hoy</span><span class="screen-dots"><span></span><span></span><span></span></span></div>
              <div class="stat-row">
                <div class="stat"><strong>24/7</strong><span>primer contacto ordenado</span></div>
                <div class="stat"><strong>18</strong><span>citas organizadas</span></div>
                <div class="stat"><strong>92%</strong><span>confirmaciones listas</span></div>
              </div>
              <div class="appointment-list">
                <div class="appointment"><div class="appointment-top"><span>Maquillaje social</span><span class="status">confirmada</span></div><small>Andrea · sábado, 5:00 p.m.</small></div>
                <div class="appointment"><div class="appointment-top"><span>Retoque de uñas</span><span class="status">apartado listo</span></div><small>Mariana · mañana, 11:30 a.m.</small></div>
                <div class="appointment"><div class="appointment-top"><span>Lash lifting</span><span class="status">ubicación enviada</span></div><small>Paola · viernes, 6:00 p.m.</small></div>
              </div>
              <div class="screen-note"><span>seguimiento organizado</span><p>cada clienta recibe la información correcta en el momento correcto, con una experiencia más fina desde el primer mensaje.</p></div>
            </div>
          </aside>
        </div>
      </section>

      <section id="funciona">
        <div class="container">
          <div class="section-head"><h2>así funciona</h2><p class="section-copy">un recorrido claro desde el primer mensaje hasta la cita confirmada, sin que tengas que repetir todo manualmente.</p></div>
          <div class="flow-panel">
            <div class="flow-grid">
              <div class="chat">
                <div class="bubble client">Hola, quiero cita para maquillaje social.</div>
                <div class="bubble client">¿Tienes horario este sábado?</div>
                <div class="bubble system">Claro. Puedes elegir servicio, horario disponible y dejar tu apartado para confirmar.</div>
                <div class="bubble system">Al finalizar recibirás ubicación y detalles de preparación para tu cita.</div>
              </div>
              <div class="step-grid">
                <div class="mini-step"><span>1</span><h3>clienta pregunta</h3><p>el primer mensaje entra con una respuesta clara y alineada a tu marca.</p></div>
                <div class="mini-step"><span>2</span><h3>elige servicio</h3><p>maquillaje, uñas, lashes, peinado o el servicio que maneje tu estudio.</p></div>
                <div class="mini-step"><span>3</span><h3>agenda</h3><p>la solicitud queda ordenada con fecha, hora y datos importantes.</p></div>
                <div class="mini-step"><span>4</span><h3>confirma</h3><p>la clienta recibe su confirmación con los detalles de la cita.</p></div>
                <div class="mini-step"><span>5</span><h3>recibe ubicación</h3><p>la dirección se comparte a tiempo para evitar confusiones.</p></div>
                <div class="mini-step"><span>6</span><h3>seguimiento automático</h3><p>después puedes continuar la atención con mensajes de cuidado y próxima cita.</p></div>
              </div>
            </div>
            <p class="sub-note">por dentro se organiza la información para que tú tengas más control; tu clienta solo vive una experiencia simple, clara y bonita.</p>
          </div>
        </div>
      </section>

      <section class="compare" id="comparacion">
        <div class="container">
          <div class="section-head"><h2>menos caos para ti, mejor experiencia para tus clientas</h2><p class="section-copy">pasas de contestar todo a mano a tener un proceso más cuidado, profesional y fácil de seguir.</p></div>
          <div class="compare-grid">
            <article class="compare-card"><h3>antes</h3><ul class="clean-list"><li>mensajes perdidos</li><li>apartados desordenados</li><li>citas olvidadas</li><li>todo manual</li><li>clientas esperando respuesta</li><li>caos en whatsapp</li></ul></article>
            <article class="compare-card after"><h3>después</h3><ul class="clean-list"><li>agenda organizada</li><li>confirmaciones automáticas</li><li>imagen más profesional</li><li>seguimiento automático</li><li>menos carga mental</li><li>mejor experiencia para tus clientas</li></ul></article>
          </div>
        </div>
      </section>

      <section id="beneficios">
        <div class="container">
          <div class="section-head"><h2>todo lo que ayuda a que tu estudio se sienta más profesional</h2><p class="section-copy">un sistema pensado para maquillistas, estilistas, uñas, lashes y beauty studios que atienden desde whatsapp.</p></div>
          <div class="benefit-grid">
            <article class="benefit"><div class="icon">01</div><h3>agenda automatizada</h3><p>cada solicitud queda acomodada con fecha, hora, servicio y datos clave.</p></article>
            <article class="benefit"><div class="icon">02</div><h3>confirmaciones automáticas</h3><p>tu clienta recibe detalles claros sin que tengas que escribirlos una y otra vez.</p></article>
            <article class="benefit"><div class="icon">03</div><h3>apartados organizados</h3><p>mantén más control sobre pagos, reservas y citas pendientes de confirmar.</p></article>
            <article class="benefit"><div class="icon">04</div><h3>ubicación automática</h3><p>comparte dirección, referencias y detalles de llegada en el momento correcto.</p></article>
            <article class="benefit"><div class="icon">05</div><h3>seguimiento para clientas</h3><p>continúa la experiencia después de la cita con mensajes de cuidado y próxima visita.</p></article>
            <article class="benefit"><div class="icon">06</div><h3>atención más profesional</h3><p>tu negocio se percibe más fino, ordenado y confiable desde el primer contacto.</p></article>
          </div>
        </div>
      </section>

      <section id="prueba">
        <div class="container">
          <div class="section-head"><h2>prueba cómo funcionaría</h2><p class="section-copy">esta demo muestra el flujo general. la solicitud real se captura desde el formulario conectado al sistema.</p></div>
          <div class="demo-panel">
            <div class="demo-intro">
              <h3>flujo visual para una cita de belleza</h3>
              <p>mira cómo avanza una solicitud típica, desde que la clienta pide información hasta que queda lista la confirmación y el aviso interno.</p>
              <button class="button button-gold" id="demoButton" type="button">ver ejemplo del proceso</button>
              <div class="message-preview" id="messagePreview">Hola Andrea, tu cita para maquillaje social fue registrada correctamente para el sábado a las 5:00 PM.</div>
              <p class="microcopy">Esta demo muestra el flujo general. La solicitud real se captura desde el formulario conectado al sistema.</p>
            </div>
            <div class="demo-steps" aria-live="polite">
              <article class="demo-card"><strong>1. solicitud recibida</strong><p>Andrea solicita información para maquillaje social.</p></article>
              <article class="demo-card"><strong>2. servicio seleccionado</strong><p>la solicitud se clasifica con el servicio, duración y detalles principales.</p></article>
              <article class="demo-card"><strong>3. cita generada</strong><p>queda registrada para sábado a las 5:00 PM.</p></article>
              <article class="demo-card"><strong>4. confirmación para la clienta</strong><p>se prepara un mensaje claro con fecha, hora y servicio.</p></article>
              <article class="demo-card"><strong>5. aviso interno por Telegram</strong><p>recibes el aviso para dar seguimiento con toda la información ordenada.</p></article>
              <article class="demo-card"><strong>6. seguimiento listo</strong><p>la experiencia queda preparada para recordatorio, ubicación y atención posterior.</p></article>
            </div>
          </div>
        </div>
      </section>

      <section class="implementation">
        <div class="container">
          <div class="section-head"><h2>cómo lo implementamos</h2><p class="section-copy">lo dejamos adaptado a tu forma de trabajar, tus servicios, tus horarios y el tono de tu marca.</p></div>
          <div class="implementation-grid">
            <article class="implementation-step"><span>01</span><h3>revisamos tu negocio y tus servicios principales</h3></article>
            <article class="implementation-step"><span>02</span><h3>ordenamos citas, apartados y mensajes importantes</h3></article>
            <article class="implementation-step"><span>03</span><h3>personalizamos la experiencia con tu marca</h3></article>
            <article class="implementation-step"><span>04</span><h3>probamos el proceso contigo antes de activarlo</h3></article>
          </div>
        </div>
      </section>

      <section id="ejemplo">
        <div class="container brand-example">
          <div><div class="eyebrow">ejemplo de experiencia</div><h2>así podría sentirse con tu marca</h2><p class="section-copy">una atención cuidada, femenina y ordenada para que cada clienta sepa qué sigue sin esperas largas ni mensajes confusos.</p></div>
          <div class="brand-chat">
            <div class="chat-title"><strong>Studio Belle</strong><span>atención disponible</span></div>
            <div class="bubble client">Hola, quiero cita para lashes.</div>
            <div class="bubble system">Con gusto. Te compartimos horarios disponibles y detalles para reservar.</div>
            <div class="bubble client">El viernes a las 6:00 PM me funciona.</div>
            <div class="bubble system">Perfecto. Tu cita quedó registrada. También recibirás la ubicación y recomendaciones antes de asistir.</div>
            <div class="detail-card">
              <h3>confirmación de cita</h3>
              <div class="detail-row"><span>servicio</span><strong>lash lifting</strong></div>
              <div class="detail-row"><span>fecha</span><strong>viernes</strong></div>
              <div class="detail-row"><span>hora</span><strong>6:00 p.m.</strong></div>
              <div class="detail-row"><span>ubicación</span><strong>enviada</strong></div>
            </div>
          </div>
        </div>
      </section>

      <section class="cta">
        <div class="container">
          <div class="cta-panel">
            <h2>¿te gustaría ver cómo se vería funcionando en tu negocio de belleza?</h2>
            <p>preparamos una propuesta personalizada para ordenar tus citas, apartados, confirmaciones y seguimiento con una experiencia más profesional para tus clientas.</p>
            <div class="cta-actions">
              <a class="button button-gold" href="https://docs.google.com/forms/d/e/1FAIpQLSelGeyo0KYzDqdwdDPt39ZR_7MEL284yHuQdO_rMxXEgxJZ2Q/viewform" target="_blank" rel="noopener">iniciar solicitud</a>
              <a class="button button-secondary" href="https://wa.me/528116355035?text=Hola%2C%20quiero%20una%20propuesta%20para%20automatizar%20las%20citas%20y%20atenci%C3%B3n%20de%20mi%20negocio%20de%20belleza." target="_blank" rel="noopener">hablar por whatsapp</a>
            </div>
            <div class="cta-points"><span>✓ implementación personalizada</span><span>✓ adaptado a tu marca</span><span>✓ más orden y control</span><span>✓ mejor atención para tus clientas</span></div>
          </div>
        </div>
      </section>
    </main>

    <footer><div class="container">sistema de organización y atención profesional para negocios de belleza.</div></footer>
  </div>

  <script>
    const demoButton=document.getElementById("demoButton");
    const demoCards=Array.from(document.querySelectorAll(".demo-card"));
    const messagePreview=document.getElementById("messagePreview");
    let demoTimer=null;

    function runDemo(){
      clearInterval(demoTimer);
      demoCards.forEach(card=>card.classList.remove("is-active"));
      messagePreview.classList.remove("is-visible");
      let index=0;
      demoCards[index].classList.add("is-active");
      demoTimer=setInterval(()=>{
        index+=1;
        if(index>=demoCards.length){
          clearInterval(demoTimer);
          messagePreview.classList.add("is-visible");
          return;
        }
        demoCards[index].classList.add("is-active");
      },620);
    }

    demoButton.addEventListener("click",runDemo);
  </script>
</body>
</html>
