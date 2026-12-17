-- 이미지 모션 코드 8개를 gi4859 계정 보관함에 넣습니다. 같은 제목이 있으면 건너뜁니다.
insert into public.snippets (user_id, title, topic, slot, verified, note, code, updated_at)
select u.id, v.title, $t$이미지 모션$t$, $t$푸터$t$, true, v.note, v.code, now() - (v.ord || $t$ seconds$t$)::interval
from auth.users u, (values
  (0, $qt$빛 닦기$qt$, $qn$Footer 칸, 다른 코드 아래에 붙여 넣습니다. 맨 위 IDS 또는 TARGET에 이미지 블록 ID를 넣으세요 (# 있어도 없어도 됨). 인트로가 끝난 뒤 시작하고, 모바일 전용 블록에 붙어 PC 화면에서는 안 나옵니다.$qn$, $qc$<script>
(function(){
  var IDS      = ['#LLKBT','#VsNGl','#IoonJ','#yom26','#tf1JS']; /* 이미지 블록 ID · 여러 개면 쉼표로 추가 */
  var SEC      = 1.4;           /* 빛이 한 번 지나가는 초 */
  var EVERY    = 2;             /* 몇 초마다 반복 · 0이면 한 번만 */
  var DELAY    = 0.5;           /* 인트로가 끝난 뒤 첫 빛까지 초 */
  var BAND     = 30;            /* 빛 띠 폭 · 이미지 가로의 % */
  var TILT     = 30;            /* 기울기 각도 · 클수록 더 눕혀짐 */
  var STRENGTH = 0.75;          /* 빛 밝기 · 0 ~ 1 */
  var COLOR    = '255,246,220'; /* 빛 색 RGB · 따뜻한 흰빛 */
  var SHAPE    = true;          /* true = 투명 PNG면 그림이 있는 부분에만 빛 · 둥근 아이콘 등 */

  var loop = EVERY > SEC ? EVERY : SEC;
  var pct = (SEC / loop * 100).toFixed(2);
  var c0 = 'rgba(' + COLOR + ',0)', c1 = 'rgba(' + COLOR + ',' + STRENGTH + ')', ch = 'rgba(' + COLOR + ',' + (STRENGTH * .35).toFixed(2) + ')';
  var css = ''
    + '.q-wipe{position:absolute;top:0;left:0;right:0;bottom:0;overflow:hidden;pointer-events:none;z-index:5}'
    + '.q-wipe i{position:absolute;top:-30%;bottom:-30%;left:0;width:' + BAND + '%;'
    + 'background:linear-gradient(90deg,' + c0 + ' 0%,' + ch + ' 35%,' + c1 + ' 50%,' + ch + ' 65%,' + c0 + ' 100%);mix-blend-mode:screen;'
    + 'transform:translateX(var(--x0)) skewX(-' + TILT + 'deg)}'
    + '.q-wipe.go i{animation:qWipe ' + loop + 's ease-in-out ' + (EVERY > 0 ? 'infinite' : '1') + '}'
    + '@keyframes qWipe{0%{transform:translateX(var(--x0)) skewX(-' + TILT + 'deg)}'
    + pct + '%{transform:translateX(var(--x1)) skewX(-' + TILT + 'deg)}'
    + '100%{transform:translateX(var(--x1)) skewX(-' + TILT + 'deg)}}';
  var st = document.createElement('style'); st.textContent = css; document.head.appendChild(st);

  var layers = [];
  function attach(){
    var ok = 0;
    IDS.forEach(function(raw){
      var id = String(raw).split('#').join('').trim();
      if(!id) return;
      if(document.querySelector('[data-q-wipe="' + id + '"]')){ ok++; return; }
      var el = document.getElementById(id);
      if(!el) return;
      var img = el.tagName === 'IMG' ? el : el.querySelector('img');
      var host = img ? img.parentElement : el;
      if(!host) return;
      if(getComputedStyle(host).position === 'static') host.style.position = 'relative';
      host.style.overflow = 'hidden';
      var w = document.createElement('div');
      w.className = 'q-wipe'; w.setAttribute('data-q-wipe', id);
      w.appendChild(document.createElement('i'));
      w._img = img; w._el = el;
      host.appendChild(w); layers.push(w); shape(w); measure(); ok++;
    });
    return ok === IDS.length;
  }

  /* 빛 층을 이미지와 같은 자리 · 같은 크기로 맞추고, 이미지 모양대로 잘라냄 */
  function shape(w){
    var img = w._img, src = '', size = '100% 100%', pos = '50% 50%';
    if(img){
      w.style.left = img.offsetLeft + 'px'; w.style.top = img.offsetTop + 'px';
      w.style.width = img.offsetWidth + 'px'; w.style.height = img.offsetHeight + 'px';
      w.style.right = 'auto'; w.style.bottom = 'auto';
      var cs = getComputedStyle(img), fit = cs.objectFit;
      src = img.currentSrc || img.src;
      size = fit === 'contain' || fit === 'scale-down' ? 'contain' : fit === 'cover' ? 'cover' : '100% 100%';
      pos = cs.objectPosition || pos;
    } else {
      var bs = getComputedStyle(w._el);
      var bg = bs.backgroundImage || '';
      if(bg.indexOf('url') === 0){ src = bg.slice(5, -2); size = bs.backgroundSize || 'cover'; pos = bs.backgroundPosition || pos; }
    }
    if(!SHAPE || !src) return;
    /* 큐샵 크기 조절 주소는 모양 자르기에 못 쓰므로 원본 이미지 주소로 바꿈 */
    if(src.indexOf('data:') !== 0){
      if(src.indexOf('cdn.qshop.ai') >= 0) src = src.split('/resize')[0].split('?')[0];
      src += (src.indexOf('?') < 0 ? '?' : '&') + 'qmask=1';
    }
    var u = 'url("' + src + '")';
    ['webkitMask', 'mask'].forEach(function(k){
      w.style[k + 'Image'] = u; w.style[k + 'Size'] = size;
      w.style[k + 'Position'] = pos; w.style[k + 'Repeat'] = 'no-repeat';
    });
  }

  /* 기울어진 띠가 처음엔 완전히 왼쪽 밖, 끝엔 완전히 오른쪽 밖에 있도록 이미지 크기로 계산 */
  function measure(){
    var tan = Math.tan(TILT * Math.PI / 180);
    layers.forEach(function(w){
      var W = w.offsetWidth, H = w.offsetHeight * 1.6, bw = W * BAND / 100, sk = H / 2 * tan;
      w.style.setProperty('--x0', -(bw + sk + 10) + 'px');
      w.style.setProperty('--x1', (W + sk + 10) + 'px');
    });
  }
  window.addEventListener('resize', function(){ layers.forEach(shape); measure(); });

  function introOn(){ return !!document.getElementById('qIntro'); }

  /* 이미지를 찾을 때까지 최대 10초 · 인트로를 봤으면 사라진 뒤, 1.2초 안에 인트로가 없으면 그냥 시작 */
  var tries = 0, saw = false, t0 = Date.now();
  var iv = setInterval(function(){
    var ready = attach();
    if(introOn()){ saw = true; return; }
    if(!saw && Date.now() - t0 < 1200) return;
    if(!ready && ++tries < 90) return;
    clearInterval(iv);
    layers.forEach(shape); measure();
    setTimeout(function(){ layers.forEach(function(w){ w.classList.add('go'); }); }, DELAY * 1000);
  }, 100);
})();
</script>$qc$),
  (1, $qt$펌핑$qt$, $qn$Footer 칸, 다른 코드 아래에 붙여 넣습니다. 맨 위 IDS 또는 TARGET에 이미지 블록 ID를 넣으세요 (# 있어도 없어도 됨). 인트로가 끝난 뒤 시작하고, 모바일 전용 블록에 붙어 PC 화면에서는 안 나옵니다.$qn$, $qc$<script>
(function(){
  var IDS   = ['#여기에ID'];   /* 이미지 블록 ID · 여러 개면 쉼표로 추가 */
  var SCALE = 1.06;           /* 가장 커질 때 배율 · 1.03 ~ 1.1 */
  var SEC   = 2;              /* 한 번 콩콩 하는 주기 초 */
  var TWICE = true;           /* true = 심장처럼 두 번 콩콩 · false = 한 번만 */
  var DELAY = 0.3;            /* 인트로가 끝난 뒤 시작까지 초 */

  var s2 = (1 + (SCALE - 1) * .6).toFixed(3);
  var kf = TWICE
    ? '0%,24%,48%,100%{transform:scale(1)}12%{transform:scale(' + SCALE + ')}36%{transform:scale(' + s2 + ')}'
    : '0%,40%,100%{transform:scale(1)}20%{transform:scale(' + SCALE + ')}';
  var st = document.createElement('style');
  st.textContent = '@keyframes qPump{' + kf + '}.q-pump{transform-origin:50% 50%}.q-pump.go{animation:qPump ' + SEC + 's ease-in-out infinite}';
  document.head.appendChild(st);

  var els = [];
  function attach(){
    var ok = 0;
    IDS.forEach(function(raw){
      var id = String(raw).split('#').join('').trim();
      var el = id ? document.getElementById(id) : null;
      if(!el) return;
      if(el.classList.contains('q-pump')){ ok++; return; }
      el.classList.add('q-pump'); els.push(el); ok++;
    });
    return ok === IDS.length;
  }

  function introOn(){ return !!document.getElementById('qIntro'); }
  var tries = 0, saw = false, t0 = Date.now();
  var iv = setInterval(function(){
    var ready = attach();
    if(introOn()){ saw = true; return; }
    if(!saw && Date.now() - t0 < 1200) return;
    if(!ready && ++tries < 90) return;
    clearInterval(iv);
    setTimeout(function(){ els.forEach(function(e){ e.classList.add('go'); }); }, DELAY * 1000);
  }, 100);
})();
</script>$qc$),
  (2, $qt$지하철 라인 레이저$qt$, $qn$`LINES`의 좌표는 지금 입지 지도(N0oFn) 기준으로 김포골드라인과 서울5호선 연장선에 맞춰 두었습니다.
다른 지도에 쓰려면 좌표를 새로 잡아야 하니 요청해 주세요.

Footer 칸, 다른 코드 아래에 붙여 넣습니다. 맨 위 IDS 또는 TARGET에 이미지 블록 ID를 넣으세요 (# 있어도 없어도 됨). 인트로가 끝난 뒤 시작하고, 모바일 전용 블록에 붙어 PC 화면에서는 안 나옵니다.$qn$, $qc$<script>
(function(){
  var TARGET = '#N0oFn';       /* 지도 이미지 블록 ID */
  var IMG_W = 640, IMG_H = 1001; /* 아래 좌표의 기준 크기 · 바꾸지 마세요 */
  /* 노선 · d 경로 좌표 · color 빛 색 · glow 번짐 색 · sec 끝에서 끝까지 가는 초 */
  var LINES = [
    { d: 'M55 408 L126 378 C150 372 178 420 205 428 C255 440 315 400 365 392 C405 386 425 336 455 326 C490 330 515 350 525 380 C540 420 560 450 574 476 C590 500 615 515 640 540', color: '#FFC94A', glow: '#FF9F1A', sec: 5.2 },  /* 김포골드라인 */
    { d: 'M188 270 L262 312 L322 352 L365 392 L440 452 L520 540', color: '#E3B8FF', glow: '#9B3BFF', sec: 4.2 }  /* 서울5호선 연장 */
  ];
  var COUNT = 2;    /* 한 노선에 동시에 달리는 빛 개수 */
  var LEN   = 34;   /* 빛 줄기 길이 · 노선 전체를 300으로 볼 때 */
  var WIDTH = 4;    /* 빛 굵기 */
  var DELAY = 0.3;  /* 인트로가 끝난 뒤 시작까지 초 */

  var P = 300 / COUNT;
  var st = document.createElement('style');
  st.textContent = '.q-lz{position:absolute;pointer-events:none;z-index:6;overflow:hidden}.q-lz svg{position:absolute;overflow:visible}'
    + '.q-lz path{fill:none;stroke-linecap:round;stroke-dasharray:' + LEN + ' ' + (P - LEN) + '}'
    + '@keyframes qLz{from{stroke-dashoffset:0}to{stroke-dashoffset:-' + P + '}}';
  document.head.appendChild(st);

  var NS = 'http://www.w3.org/2000/svg', w, img, paths = [];
  function mk(tag, at, parent){
    var e = document.createElementNS(NS, tag);
    for(var k in at) e.setAttribute(k, at[k]);
    if(parent) parent.appendChild(e);
    return e;
  }

  function attach(){
    if(w) return true;
    var id = String(TARGET).split('#').join('').trim();
    var el = id ? document.getElementById(id) : null;
    img = el ? (el.tagName === 'IMG' ? el : el.querySelector('img')) : null;
    if(!img) return false;
    var host = img.parentElement;
    if(getComputedStyle(host).position === 'static') host.style.position = 'relative';
    w = document.createElement('div'); w.className = 'q-lz';
    var sv = mk('svg', { viewBox: '0 0 ' + IMG_W + ' ' + IMG_H, preserveAspectRatio: 'none' }, w);
    var f = mk('filter', { id: 'qLzBlur', x: '-20%', y: '-20%', width: '140%', height: '140%' }, mk('defs', {}, sv));
    mk('feGaussianBlur', { stdDeviation: 4 }, f);
    LINES.forEach(function(L){
      paths.push([mk('path', { d: L.d, pathLength: 300, stroke: L.glow, 'stroke-width': WIDTH * 3.5, opacity: .55, filter: 'url(#qLzBlur)' }, sv), L]);
      paths.push([mk('path', { d: L.d, pathLength: 300, stroke: L.color, 'stroke-width': WIDTH }, sv), L]);
    });
    host.appendChild(w); layout();
    return true;
  }

  /* 지도 이미지가 화면에 그려진 자리와 크기에 정확히 겹치게 맞춤 */
  function layout(){
    if(!w) return;
    var W = img.offsetWidth, H = img.offsetHeight, cs = getComputedStyle(img), fit = cs.objectFit;
    w.style.left = img.offsetLeft + 'px'; w.style.top = img.offsetTop + 'px';
    w.style.width = W + 'px'; w.style.height = H + 'px';
    var nw = img.naturalWidth || IMG_W, nh = img.naturalHeight || IMG_H;
    var s = fit === 'contain' || fit === 'scale-down' ? Math.min(W / nw, H / nh) : fit === 'cover' ? Math.max(W / nw, H / nh) : 0;
    var dw = s ? nw * s : W, dh = s ? nh * s : H;
    var pos = (cs.objectPosition || '50% 50%').split(' ');
    var px = parseFloat(pos[0]) / 100, py = parseFloat(pos[1] || pos[0]) / 100;
    if(isNaN(px)) px = .5;
    if(isNaN(py)) py = .5;
    var sv = w.firstChild;
    sv.style.left = (W - dw) * px + 'px'; sv.style.top = (H - dh) * py + 'px';
    sv.style.width = dw + 'px'; sv.style.height = dh + 'px';
  }
  window.addEventListener('resize', layout);

  function introOn(){ return !!document.getElementById('qIntro'); }
  var tries = 0, saw = false, t0 = Date.now();
  var iv = setInterval(function(){
    var ready = attach();
    if(introOn()){ saw = true; return; }
    if(!saw && Date.now() - t0 < 1200) return;
    if(!ready && ++tries < 90) return;
    clearInterval(iv);
    layout();
    setTimeout(function(){
      paths.forEach(function(p){ p[0].style.animation = 'qLz ' + (p[1].sec / COUNT).toFixed(2) + 's linear infinite'; });
    }, DELAY * 1000);
  }, 100);
})();
</script>$qc$),
  (3, $qt$현장 위치 파동$qt$, $qn$Footer 칸, 다른 코드 아래에 붙여 넣습니다. 맨 위 IDS 또는 TARGET에 이미지 블록 ID를 넣으세요 (# 있어도 없어도 됨). 인트로가 끝난 뒤 시작하고, 모바일 전용 블록에 붙어 PC 화면에서는 안 나옵니다.$qn$, $qc$<script>
(function(){
  var TARGET = '#N0oFn';         /* 지도 이미지 블록 ID */
  var IMG_W = 640, IMG_H = 1001; /* 아래 좌표의 기준 크기 · 바꾸지 마세요 */
  var POINTS = [[152, 236]];     /* 물결 가운데 좌표 · 지금은 SITE 핀 끝 · 여러 곳이면 쉼표로 추가 */
  var COLOR = '#ff3b4a';         /* 물결 색 */
  var SIZE  = 22;                /* 처음 원 크기 */
  var GROW  = 2.6;               /* 퍼지는 배율 · 클수록 넓게 */
  var SEC   = 2.4;               /* 물결 하나가 퍼지는 초 */
  var RINGS = 3;                 /* 동시에 퍼지는 물결 수 */
  var DELAY = 0.3;               /* 인트로가 끝난 뒤 시작까지 초 */

  var st = document.createElement('style');
  st.textContent = '.q-rp{position:absolute;pointer-events:none;z-index:6;overflow:hidden}.q-rp svg{position:absolute;overflow:visible}'
    + '.q-rp circle{fill:none;stroke:' + COLOR + ';stroke-width:3;transform-box:fill-box;transform-origin:50% 50%;opacity:0}'
    + '.q-rp.go circle{animation:qRp ' + SEC + 's ease-out infinite}'
    + '@keyframes qRp{0%{transform:scale(.2);opacity:.95;stroke-width:5}100%{transform:scale(' + GROW + ');opacity:0;stroke-width:1}}';
  document.head.appendChild(st);

  var NS = 'http://www.w3.org/2000/svg', w, img;
  function attach(){
    if(w) return true;
    var id = String(TARGET).split('#').join('').trim();
    var el = id ? document.getElementById(id) : null;
    img = el ? (el.tagName === 'IMG' ? el : el.querySelector('img')) : null;
    if(!img) return false;
    var host = img.parentElement;
    if(getComputedStyle(host).position === 'static') host.style.position = 'relative';
    w = document.createElement('div'); w.className = 'q-rp';
    var sv = document.createElementNS(NS, 'svg');
    sv.setAttribute('viewBox', '0 0 ' + IMG_W + ' ' + IMG_H); sv.setAttribute('preserveAspectRatio', 'none');
    POINTS.forEach(function(p){
      for(var i = 0; i < RINGS; i++){
        var c = document.createElementNS(NS, 'circle');
        c.setAttribute('cx', p[0]); c.setAttribute('cy', p[1]); c.setAttribute('r', SIZE);
        c.style.animationDelay = (SEC / RINGS * i).toFixed(2) + 's';
        sv.appendChild(c);
      }
    });
    w.appendChild(sv); host.appendChild(w); layout();
    return true;
  }

  /* 지도 이미지가 화면에 그려진 자리와 크기에 정확히 겹치게 맞춤 */
  function layout(){
    if(!w) return;
    var W = img.offsetWidth, H = img.offsetHeight, cs = getComputedStyle(img), fit = cs.objectFit;
    w.style.left = img.offsetLeft + 'px'; w.style.top = img.offsetTop + 'px';
    w.style.width = W + 'px'; w.style.height = H + 'px';
    var nw = img.naturalWidth || IMG_W, nh = img.naturalHeight || IMG_H;
    var s = fit === 'contain' || fit === 'scale-down' ? Math.min(W / nw, H / nh) : fit === 'cover' ? Math.max(W / nw, H / nh) : 0;
    var dw = s ? nw * s : W, dh = s ? nh * s : H;
    var pos = (cs.objectPosition || '50% 50%').split(' ');
    var px = parseFloat(pos[0]) / 100, py = parseFloat(pos[1] || pos[0]) / 100;
    if(isNaN(px)) px = .5;
    if(isNaN(py)) py = .5;
    var sv = w.firstChild;
    sv.style.left = (W - dw) * px + 'px'; sv.style.top = (H - dh) * py + 'px';
    sv.style.width = dw + 'px'; sv.style.height = dh + 'px';
  }
  window.addEventListener('resize', layout);

  function introOn(){ return !!document.getElementById('qIntro'); }
  var tries = 0, saw = false, t0 = Date.now();
  var iv = setInterval(function(){
    var ready = attach();
    if(introOn()){ saw = true; return; }
    if(!saw && Date.now() - t0 < 1200) return;
    if(!ready && ++tries < 90) return;
    clearInterval(iv);
    layout();
    setTimeout(function(){ if(w) w.classList.add('go'); }, DELAY * 1000);
  }, 100);
})();
</script>$qc$),
  (4, $qt$반짝이 별$qt$, $qn$Footer 칸, 다른 코드 아래에 붙여 넣습니다. 맨 위 IDS 또는 TARGET에 이미지 블록 ID를 넣으세요 (# 있어도 없어도 됨). 인트로가 끝난 뒤 시작하고, 모바일 전용 블록에 붙어 PC 화면에서는 안 나옵니다.$qn$, $qc$<script>
(function(){
  var IDS   = ['#여기에ID'];  /* 이미지 블록 ID · 여러 개면 쉼표로 추가 */
  /* 별 자리를 직접 정할 때 · 'ID': [[가로%, 세로%], ...] · 정하지 않은 이미지는 COUNT개가 무작위 자리에서 반짝임 */
  /* 예 · var SPOTS = { 'Uvhcu': [[28, 37], [75, 37], [44, 28]] }; */
  var SPOTS = {};
  var COUNT = 6;              /* 무작위일 때 별 개수 */
  var SIZE  = 26;             /* 별 크기 px */
  var SEC   = 2.4;            /* 별 하나가 반짝이는 초 */
  var COLOR = '255,240,200';  /* 별빛 색 RGB */
  var DELAY = 0.3;            /* 인트로가 끝난 뒤 시작까지 초 */

  var h = SIZE / 2;
  var st = document.createElement('style');
  st.textContent = '.q-sl{position:absolute;pointer-events:none;z-index:6;overflow:hidden}'
    + '.q-st{position:absolute;width:' + SIZE + 'px;height:' + SIZE + 'px;margin:-' + h + 'px 0 0 -' + h + 'px;opacity:0}'
    + '.q-st:before,.q-st:after{content:"";position:absolute;left:50%;top:50%;border-radius:50%;background:radial-gradient(#fff,rgba(' + COLOR + ',.9) 30%,rgba(' + COLOR + ',0) 70%)}'
    + '.q-st:before{width:' + SIZE + 'px;height:3px;margin:-1.5px 0 0 -' + h + 'px}'
    + '.q-st:after{width:3px;height:' + SIZE + 'px;margin:-' + h + 'px 0 0 -1.5px}'
    + '.q-sl.go .q-st{animation:qTw ' + SEC + 's ease-in-out infinite}'
    + '@keyframes qTw{0%,100%{opacity:0;transform:scale(.2) rotate(0)}45%{opacity:1;transform:scale(1) rotate(45deg)}60%{opacity:.9}}';
  document.head.appendChild(st);

  function rnd(a, b){ return a + Math.random() * (b - a); }
  var layers = [];
  function attach(){
    var ok = 0;
    IDS.forEach(function(raw){
      var id = String(raw).split('#').join('').trim();
      if(!id) return;
      if(document.querySelector('[data-q-sl="' + id + '"]')){ ok++; return; }
      var el = document.getElementById(id);
      var img = el ? (el.tagName === 'IMG' ? el : el.querySelector('img')) : null;
      if(!img) return;
      var host = img.parentElement;
      if(getComputedStyle(host).position === 'static') host.style.position = 'relative';
      var w = document.createElement('div'); w.className = 'q-sl'; w.setAttribute('data-q-sl', id); w._img = img;
      var fixed = SPOTS[id], n = fixed ? fixed.length : COUNT;
      for(var i = 0; i < n; i++){
        var s = document.createElement('i'); s.className = 'q-st';
        var p = fixed ? fixed[i] : [rnd(8, 92), rnd(8, 92)];
        s.style.left = p[0] + '%'; s.style.top = p[1] + '%';
        s.style.animationDelay = (SEC / n * i).toFixed(2) + 's';
        /* 무작위일 때는 한 번 반짝일 때마다 자리를 옮김 */
        if(!fixed) s.addEventListener('animationiteration', function(e){ e.target.style.left = rnd(8, 92) + '%'; e.target.style.top = rnd(8, 92) + '%'; });
        w.appendChild(s);
      }
      host.appendChild(w); layers.push(w); place(w); ok++;
    });
    return ok === IDS.length;
  }
  function place(w){
    var img = w._img;
    w.style.left = img.offsetLeft + 'px'; w.style.top = img.offsetTop + 'px';
    w.style.width = img.offsetWidth + 'px'; w.style.height = img.offsetHeight + 'px';
  }
  window.addEventListener('resize', function(){ layers.forEach(place); });

  function introOn(){ return !!document.getElementById('qIntro'); }
  var tries = 0, saw = false, t0 = Date.now();
  var iv = setInterval(function(){
    var ready = attach();
    if(introOn()){ saw = true; return; }
    if(!saw && Date.now() - t0 < 1200) return;
    if(!ready && ++tries < 90) return;
    clearInterval(iv);
    layers.forEach(place);
    setTimeout(function(){ layers.forEach(function(w){ w.classList.add('go'); }); }, DELAY * 1000);
  }, 100);
})();
</script>$qc$),
  (5, $qt$테두리 빛 달리기$qt$, $qn$사각형 이미지에 어울립니다. 이미지 안쪽 테두리를 따라 빛이 돕니다.

Footer 칸, 다른 코드 아래에 붙여 넣습니다. 맨 위 IDS 또는 TARGET에 이미지 블록 ID를 넣으세요 (# 있어도 없어도 됨). 인트로가 끝난 뒤 시작하고, 모바일 전용 블록에 붙어 PC 화면에서는 안 나옵니다.$qn$, $qc$<script>
(function(){
  var IDS    = ['#여기에ID'];   /* 이미지 블록 ID · 여러 개면 쉼표로 추가 */
  var WIDTH  = 3;              /* 테두리 빛 굵기 px */
  var SEC    = 3;              /* 한 바퀴 도는 초 */
  var GOLD   = '209,175,93';   /* 빛 꼬리 색 RGB */
  var CORE   = '#FFF4D6';      /* 빛 가운데 색 */
  var BASE   = 0.25;           /* 빛이 없는 곳의 은은한 테두리 · 0이면 없음 */
  var RADIUS = -1;             /* 모서리 둥글기 px · -1이면 이미지 모서리를 그대로 따름 */
  var DELAY  = 0.3;            /* 인트로가 끝난 뒤 시작까지 초 */

  var soft = 'rgba(' + GOLD + ',.6)', base = 'rgba(' + GOLD + ',' + BASE + ')';
  var st = document.createElement('style');
  st.textContent = '.q-run{position:absolute;pointer-events:none;z-index:6;overflow:hidden;box-sizing:border-box;padding:' + WIDTH + 'px;background:' + base + ';'
    + '-webkit-mask:linear-gradient(#000,#000) content-box,linear-gradient(#000,#000);-webkit-mask-composite:xor;'
    + 'mask:linear-gradient(#000,#000) content-box,linear-gradient(#000,#000);mask-composite:exclude}'
    + '.q-run i{position:absolute;left:50%;top:50%;width:300%;height:0;padding-top:300%;transform:translate(-50%,-50%);'
    + 'background:conic-gradient(rgba(0,0,0,0) 0 62%,' + soft + ' 75%,' + CORE + ' 82%,' + soft + ' 89%,rgba(0,0,0,0) 100%)}'
    + '.q-run.go i{animation:qRun ' + SEC + 's linear infinite}'
    + '@keyframes qRun{to{transform:translate(-50%,-50%) rotate(360deg)}}';
  document.head.appendChild(st);

  var layers = [];
  function attach(){
    var ok = 0;
    IDS.forEach(function(raw){
      var id = String(raw).split('#').join('').trim();
      if(!id) return;
      if(document.querySelector('[data-q-run="' + id + '"]')){ ok++; return; }
      var el = document.getElementById(id);
      var img = el ? (el.tagName === 'IMG' ? el : el.querySelector('img')) : null;
      if(!img) return;
      var host = img.parentElement;
      if(getComputedStyle(host).position === 'static') host.style.position = 'relative';
      var w = document.createElement('div'); w.className = 'q-run'; w.setAttribute('data-q-run', id); w._img = img;
      w.appendChild(document.createElement('i'));
      host.appendChild(w); layers.push(w); place(w); ok++;
    });
    return ok === IDS.length;
  }
  function place(w){
    var img = w._img;
    w.style.left = img.offsetLeft + 'px'; w.style.top = img.offsetTop + 'px';
    w.style.width = img.offsetWidth + 'px'; w.style.height = img.offsetHeight + 'px';
    var r = RADIUS >= 0 ? RADIUS + 'px' : getComputedStyle(img).borderRadius;
    if((!r || r === '0px') && RADIUS < 0) r = getComputedStyle(img.parentElement).borderRadius;
    w.style.borderRadius = r || '0px';
  }
  window.addEventListener('resize', function(){ layers.forEach(place); });

  function introOn(){ return !!document.getElementById('qIntro'); }
  var tries = 0, saw = false, t0 = Date.now();
  var iv = setInterval(function(){
    var ready = attach();
    if(introOn()){ saw = true; return; }
    if(!saw && Date.now() - t0 < 1200) return;
    if(!ready && ++tries < 90) return;
    clearInterval(iv);
    layers.forEach(place);
    setTimeout(function(){ layers.forEach(function(w){ w.classList.add('go'); }); }, DELAY * 1000);
  }, 100);
})();
</script>$qc$),
  (6, $qt$흔들기$qt$, $qn$Footer 칸, 다른 코드 아래에 붙여 넣습니다. 맨 위 IDS 또는 TARGET에 이미지 블록 ID를 넣으세요 (# 있어도 없어도 됨). 인트로가 끝난 뒤 시작하고, 모바일 전용 블록에 붙어 PC 화면에서는 안 나옵니다.$qn$, $qc$<script>
(function(){
  var IDS   = ['#여기에ID'];   /* 이미지 블록 ID · 여러 개면 쉼표로 추가 */
  var EVERY = 3.5;            /* 몇 초마다 한 번 흔들지 */
  var ANGLE = 3;              /* 흔들리는 각도 · 클수록 세게 */
  var SCALE = 1.02;           /* 흔들릴 때 살짝 커지는 배율 · 1이면 크기 그대로 */
  var DELAY = 1;              /* 인트로가 끝난 뒤 첫 흔들기까지 초 */

  var p = Math.max(0, 100 - .55 / EVERY * 100), L = 100 - p;
  function at(k){ return (p + L * k).toFixed(2) + '%'; }
  var kf = '0%,' + p.toFixed(2) + '%,100%{transform:none}'
    + at(.15) + '{transform:rotate(-' + ANGLE + 'deg) scale(' + SCALE + ')}'
    + at(.3) + '{transform:rotate(' + ANGLE + 'deg) scale(' + SCALE + ')}'
    + at(.45) + '{transform:rotate(-' + (ANGLE * .66).toFixed(2) + 'deg)}'
    + at(.6) + '{transform:rotate(' + (ANGLE * .66).toFixed(2) + 'deg)}'
    + at(.75) + '{transform:none}';
  var st = document.createElement('style');
  st.textContent = '@keyframes qShake{' + kf + '}.q-shake{transform-origin:50% 60%}.q-shake.go{animation:qShake ' + EVERY + 's ease-in-out infinite}';
  document.head.appendChild(st);

  var els = [];
  function attach(){
    var ok = 0;
    IDS.forEach(function(raw){
      var id = String(raw).split('#').join('').trim();
      var el = id ? document.getElementById(id) : null;
      if(!el) return;
      if(el.classList.contains('q-shake')){ ok++; return; }
      el.classList.add('q-shake'); els.push(el); ok++;
    });
    return ok === IDS.length;
  }

  function introOn(){ return !!document.getElementById('qIntro'); }
  var tries = 0, saw = false, t0 = Date.now();
  var iv = setInterval(function(){
    var ready = attach();
    if(introOn()){ saw = true; return; }
    if(!saw && Date.now() - t0 < 1200) return;
    if(!ready && ++tries < 90) return;
    clearInterval(iv);
    /* 흔들기가 주기의 끝에 있으므로 첫 흔들기가 DELAY초 뒤에 오도록 당겨서 시작 */
    var lead = Math.max(0, EVERY * p / 100 - DELAY);
    els.forEach(function(e){ e.style.animationDelay = '-' + lead.toFixed(2) + 's'; e.classList.add('go'); });
  }, 100);
})();
</script>$qc$),
  (7, $qt$글로우 펄스$qt$, $qn$투명 PNG에 어울립니다. 그림 테두리를 따라 금빛이 번졌다 사라집니다.

Footer 칸, 다른 코드 아래에 붙여 넣습니다. 맨 위 IDS 또는 TARGET에 이미지 블록 ID를 넣으세요 (# 있어도 없어도 됨). 인트로가 끝난 뒤 시작하고, 모바일 전용 블록에 붙어 PC 화면에서는 안 나옵니다.$qn$, $qc$<script>
(function(){
  var IDS   = ['#여기에ID'];    /* 이미지 블록 ID · 여러 개면 쉼표로 추가 */
  var COLOR = '255,205,100';   /* 빛 색 RGB · 금빛 */
  var SIZE  = 16;              /* 번지는 크기 px */
  var SEC   = 2.4;             /* 한 번 밝아졌다 사라지는 초 */
  var DELAY = 0.3;             /* 인트로가 끝난 뒤 시작까지 초 */

  var st = document.createElement('style');
  st.textContent = '@keyframes qGlow{0%,100%{filter:drop-shadow(0 0 0 rgba(' + COLOR + ',0))}'
    + '50%{filter:drop-shadow(0 0 ' + SIZE + 'px rgba(' + COLOR + ',.95)) drop-shadow(0 0 4px rgba(255,240,200,.9))}}'
    + '.q-glow.go{animation:qGlow ' + SEC + 's ease-in-out infinite}';
  document.head.appendChild(st);

  var els = [];
  function attach(){
    var ok = 0;
    IDS.forEach(function(raw){
      var id = String(raw).split('#').join('').trim();
      var el = id ? document.getElementById(id) : null;
      if(!el) return;
      if(el.classList.contains('q-glow')){ ok++; return; }
      el.classList.add('q-glow'); els.push(el); ok++;
    });
    return ok === IDS.length;
  }

  function introOn(){ return !!document.getElementById('qIntro'); }
  var tries = 0, saw = false, t0 = Date.now();
  var iv = setInterval(function(){
    var ready = attach();
    if(introOn()){ saw = true; return; }
    if(!saw && Date.now() - t0 < 1200) return;
    if(!ready && ++tries < 90) return;
    clearInterval(iv);
    setTimeout(function(){ els.forEach(function(e){ e.classList.add('go'); }); }, DELAY * 1000);
  }, 100);
})();
</script>$qc$)
) as v(ord, title, note, code)
where u.email = $t$gi4859@example.com$t$
  and not exists (select 1 from public.snippets s where s.user_id = u.id and s.title = v.title);
