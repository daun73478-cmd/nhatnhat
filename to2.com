<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Phông nền Đà Lạt</title>
<style>
  html, body { margin: 0; min-height: 100%; }
  body {
    background: linear-gradient(#4f6f95 0%, #9db7c9 45%, #f3d9d6 75%, #dfe9e8 100%) fixed;
    font-family: system-ui, sans-serif;
    color: #fff;
  }
  canvas { position: fixed; inset: 0; width: 100%; height: 100%; z-index: -1; }
  h1 { font-size: clamp(2rem, 7vw, 4.5rem); margin: 0 0 .3em; text-shadow: 0 3px 20px #0008; }
  p  { margin: 0; font-size: 1.1rem; text-shadow: 0 2px 8px #000a; }
  html { scroll-behavior: smooth; }
  nav { position: sticky; top: 0; display: flex; justify-content: center; gap: 24px; padding: 14px; background: #173634cc; }
  nav a { color: #fff; text-decoration: none; }
  nav a:hover { text-decoration: underline; }
  main { max-width: 760px; margin: 0 auto; padding: 0 20px 60px; }
  header { min-height: 75vh; display: grid; place-content: center; text-align: center; }
  section { background: #14302fd9; border-radius: 18px; padding: 28px; margin-bottom: 32px; line-height: 1.7; scroll-margin-top: 70px; }
  h2 { margin: 0 0 12px; color: #ffd66b; }
  section p { text-shadow: none; }
  footer { text-align: center; padding: 24px; color: #fff; }
  .luoi { display: grid; grid-template-columns: repeat(auto-fill, minmax(180px, 1fr)); gap: 12px; }
  .luoi button { padding: 0; border: 0; background: none; border-radius: 12px; overflow: hidden; cursor: zoom-in; }
  .luoi img { display: block; width: 100%; aspect-ratio: 4/3; object-fit: cover; transition: transform .3s; }
  .luoi button:hover img { transform: scale(1.06); }
  dialog { border: 0; padding: 0; background: transparent; color: #fff; text-align: center; max-width: 92vw; }
  dialog::backdrop { background: #000d; }
  dialog img { display: block; width: min(900px, 92vw); max-height: 75vh; object-fit: contain; }
  dialog button { margin: 10px 4px; padding: 8px 18px; border: 0; border-radius: 20px; cursor: pointer; font: inherit; }
  @media (prefers-reduced-motion: no-preference) {
    h1 { animation: noi 3s ease-in-out infinite; }
    section { transition: opacity .7s, transform .7s; }
    section.an { opacity: 0; transform: translateY(40px); }
    dialog[open] { animation: phong .3s ease-out; }
    @keyframes noi { 50% { transform: translateY(-12px); } }
    @keyframes phong { from { opacity: 0; transform: scale(.85); } }
  }
  #hieuUng { z-index: 5; pointer-events: none; }
  .the { display: grid; grid-template-columns: repeat(auto-fit, minmax(170px, 1fr)); gap: 12px; }
  .the div { background: #ffffff1a; border-radius: 12px; padding: 16px; }
  h3 { margin: 0 0 6px; color: #ffc1da; }
  video { display: block; width: 100%; border-radius: 12px; background: #000; }
  nav { flex-wrap: wrap; }
  /* Nổi lên khi đưa chuột vào */
  section, .the div, .luoi button, video, nav a { transition: opacity .7s, transform .7s, translate .25s, scale .25s, box-shadow .25s; }
  section:hover { translate: 0 -6px; box-shadow: 0 18px 40px #0007; }
  .the div:hover, .luoi button:hover, video:hover { translate: 0 -8px; scale: 1.03; box-shadow: 0 12px 26px #0008, 0 0 16px #ff9ec488; }
  nav a:hover { translate: 0 -3px; }
  section, .the div { background-image: radial-gradient(220px circle at var(--x, -300px) var(--y, -300px), #ff9ec433, transparent 70%); }
  /* Thẻ thành viên lật */
  .tv { display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 14px; }
  .lat { height: 210px; perspective: 900px; cursor: pointer; }
  .trong { display: block; position: relative; height: 100%; transform-style: preserve-3d; transition: transform .6s; }
  .lat:hover .trong, .lat:focus .trong { transform: rotateY(180deg); }
  .mat { position: absolute; inset: 0; display: grid; place-content: center; text-align: center; border-radius: 12px; overflow: hidden; background: #2b5250; backface-visibility: hidden; -webkit-backface-visibility: hidden; }
  .sau { transform: rotateY(180deg); }
  .sau img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }
  /* Thanh tiến độ, gạch chân tiêu đề, nút lên đầu trang */
  #tienDo { position: fixed; top: 0; left: 0; height: 4px; width: 100%; transform-origin: left; transform: scaleX(0); background: linear-gradient(90deg, #ffd66b, #ff5e9e); z-index: 6; }
  h2::after { content: ""; display: block; width: 90px; height: 3px; margin-top: 4px; border-radius: 3px; background: linear-gradient(90deg, #ffd66b, #ff5e9e); transition: width .8s .4s; }
  section.an h2::after { width: 0; }
  #len { position: fixed; right: 18px; bottom: 18px; width: 46px; height: 46px; border: 0; border-radius: 50%; background: #ff5e9e; color: #fff; font-size: 22px; cursor: pointer; z-index: 4; transition: opacity .3s, visibility .3s; }
  #len.giau { opacity: 0; visibility: hidden; }
  /* Trợ lý */
  #moTL { position: fixed; right: 18px; bottom: 74px; width: 46px; height: 46px; border: 0; border-radius: 50%; background: #ffd66b; font-size: 22px; cursor: pointer; z-index: 4; }
  #khungTL { position: fixed; right: 18px; bottom: 130px; width: min(320px, 90vw); background: #14302f; border-radius: 16px; padding: 12px; box-shadow: 0 16px 40px #0009; z-index: 4; }
  #tinNhan { height: 240px; max-height: 45vh; overflow-y: auto; display: flex; flex-direction: column; gap: 8px; margin-bottom: 8px; }
  #tinNhan p { margin: 0; padding: 8px 12px; border-radius: 12px; background: #ffffff1f; align-self: flex-start; max-width: 85%; text-shadow: none; }
  #tinNhan p.toi { align-self: flex-end; background: #c4527a; }
  #formTL { display: flex; gap: 6px; }
  #cauHoi { flex: 1; min-width: 0; border: 0; border-radius: 20px; padding: 8px 14px; font: inherit; }
  #formTL button { border: 0; border-radius: 20px; padding: 8px 14px; background: #ffd66b; cursor: pointer; }
</style>
</head>
<body>
<canvas id="sky" aria-hidden="true"></canvas>
<canvas id="hieuUng" aria-hidden="true"></canvas>

<!-- Thay nội dung trang của bạn vào đây -->
<div id="tienDo"></div>
<button id="len" class="giau" aria-label="Lên đầu trang">↑</button>
<nav>
  <a href="#nhom">Giới thiệu nhóm</a>
  <a href="#anh">Ảnh và video</a>
  <a href="#phan-tich">Phân tích</a>
  <a href="#lien-he">Liên hệ</a>
</nav>

<main>
  <header>
    <h1>Chào từ Đà Lạt</h1>
    <p>Chạm hoặc bấm vào khung cảnh để thả thêm hoa.</p>
  </header>

  <section id="nhom">
    <h2>Giới thiệu nhóm</h2>
    <p>Tên nhóm, lớp và đề tài của nhóm.</p>
    <div class="tv">
      <div class="lat" tabindex="0">
        <span class="trong">
          <span class="mat"><h3>Thành viên 1</h3>Vai trò: nhóm trưởng</span>
          <span class="mat sau">Chưa có ảnh<img src="anh/tv1.jpg" alt="Ảnh thành viên 1" onerror="this.remove()"></span>
        </span>
      </div>
      <div class="lat" tabindex="0">
        <span class="trong">
          <span class="mat"><h3>Thành viên 2</h3>Vai trò: nội dung</span>
          <span class="mat sau">Chưa có ảnh<img src="anh/tv2.jpg" alt="Ảnh thành viên 2" onerror="this.remove()"></span>
        </span>
      </div>
      <div class="lat" tabindex="0">
        <span class="trong">
          <span class="mat"><h3>Thành viên 3</h3>Vai trò: hình ảnh, video</span>
          <span class="mat sau">Chưa có ảnh<img src="anh/tv3.jpg" alt="Ảnh thành viên 3" onerror="this.remove()"></span>
        </span>
      </div>
      <div class="lat" tabindex="0">
        <span class="trong">
          <span class="mat"><h3>Thành viên 4</h3>Vai trò: thiết kế web</span>
          <span class="mat sau">Chưa có ảnh<img src="anh/tv4.jpg" alt="Ảnh thành viên 4" onerror="this.remove()"></span>
        </span>
      </div>
    </div>
  </section>

  <section id="anh">
    <h2>Ảnh và video</h2>
    <div class="luoi" id="luoi"></div>
    <h3 style="margin-top:20px">Video</h3>
    <!-- Chép video vào thư mục "video" và đặt tên gioi-thieu.mp4 -->
    <video controls preload="metadata" src="video/gioi-thieu.mp4"></video>
  </section>

  <section id="phan-tich">
    <h2>Phân tích</h2>
    <p>Nêu vấn đề hoặc câu hỏi mà nhóm muốn phân tích.</p>
    <div class="the">
      <div><h3>Thực trạng</h3>Điều nhóm quan sát được.</div>
      <div><h3>Nguyên nhân</h3>Vì sao có thực trạng đó.</div>
      <div><h3>Giải pháp</h3>Nhóm đề xuất điều gì.</div>
    </div>
    <p>Kết luận của nhóm.</p>
  </section>

  <section id="lien-he">
    <h2>Liên hệ</h2>
    <p>Email: <a href="mailto:daun73478@gmail.com" style="color:#ffd66b">daun73478@gmail.com</a><br>Điện thoại: số của nhóm</p>
  </section>
</main>

<dialog id="xem" aria-label="Xem ảnh">
  <img id="anhLon" alt="">
  <p id="chuThich"></p>
  <button id="truoc">‹ Trước</button>
  <button id="dong">Đóng</button>
  <button id="sau">Sau ›</button>
</dialog>

<button id="moTL" aria-label="Mở trợ lý">💬</button>
<div id="khungTL" hidden>
  <div id="tinNhan" aria-live="polite"><p>Chào bạn! Bạn có thể hỏi về nhóm, ảnh, video, phần phân tích hoặc liên hệ.</p></div>
  <form id="formTL">
    <input id="cauHoi" placeholder="Nhập câu hỏi" aria-label="Câu hỏi" autocomplete="off">
    <button>Gửi</button>
  </form>
</div>

<footer>© Tên nhóm</footer>

<script>
const canvas = document.getElementById('sky');
const ctx = canvas.getContext('2d');

// Tùy chỉnh tại đây
const SO_HOA = 60;                                        // số cánh hoa rơi
const MAU_DEN = ['#ff9ec4', '#ffc1da', '#f777ab', '#ffe3ee']; // màu hoa và pháo hoa

const dungYen = matchMedia('(prefers-reduced-motion: reduce)').matches;
const doi = document.createElement('canvas');             // đồi thông vẽ sẵn một lần
let W, H, hoa = [], chuotX = 0;
const rand = (a, b) => a + Math.random() * (b - a);

function taoHoa(x = rand(0, W), y = rand(0, H)) {
  return { x, y, r: rand(3, 8), mau: MAU_DEN[Math.floor(rand(0, MAU_DEN.length))], pha: rand(0, 6.28) };
}

function veThong(c, x, y, h) {
  c.beginPath();
  for (let i = 0; i < 4; i++) {
    const dinh = y - h + i * h * .2;
    c.moveTo(x, dinh);
    c.lineTo(x + h * (.12 + i * .05), dinh + h * .34);
    c.lineTo(x - h * (.12 + i * .05), dinh + h * .34);
  }
  c.rect(x - h * .02, y - h * .1, h * .04, h * .14);
  c.fill();
}

function veDoi() {
  doi.width = W + 80; doi.height = H;
  const c = doi.getContext('2d');
  [['#8fa9b5', .58, 30], ['#5d8289', .70, 45], ['#33595a', .82, 65], ['#173634', .95, 95]]
    .forEach(([mau, cao, caoCay], k) => {
      const dinh = x => H * cao + Math.sin(x / (160 + k * 40) + k * 2) * 35;
      c.fillStyle = mau;
      c.beginPath(); c.moveTo(0, H);
      for (let x = 0; x <= doi.width + 10; x += 10) c.lineTo(x, dinh(x));
      c.lineTo(doi.width, H); c.fill();
      for (let x = 0; x < doi.width; x += rand(12, 34)) veThong(c, x, dinh(x) + 8, caoCay * rand(.6, 1.2));
    });
}

function doiKichThuoc() {
  W = canvas.width = innerWidth; H = canvas.height = innerHeight;
  veDoi();
  hoa = Array.from({ length: SO_HOA }, () => taoHoa());
}

function ve() {
  const t = 0;                                             // nền đứng yên
  ctx.clearRect(0, 0, W, H);
  ctx.drawImage(doi, -40 + chuotX * 20, 0);

  // sương trôi
  for (let i = 0; i < 7; i++) {
    const r = W * .25 + 120;
    const x = ((i * W / 4 + t * (10 + i * 3)) % (W + 2 * r)) - r;
    const y = H * (.6 + (i % 3) * .12);
    ctx.save();
    ctx.translate(x, y); ctx.scale(1, .25);
    const g = ctx.createRadialGradient(0, 0, 0, 0, 0, r);
    g.addColorStop(0, '#ffffff66'); g.addColorStop(1, '#ffffff00');
    ctx.fillStyle = g;
    ctx.fillRect(-r, -r, 2 * r, 2 * r);
    ctx.restore();
  }

  for (const h of hoa) {
    ctx.fillStyle = h.mau;
    ctx.beginPath();
    ctx.ellipse(h.x, h.y, h.r, h.r * .55, t + h.pha, 0, 6.28);
    ctx.fill();
  }
  }

addEventListener('resize', () => { doiKichThuoc(); ve(); });
doiKichThuoc();
ve();

// ===== Xem ảnh =====
// Ảnh mẫu tự vẽ. Thay src bằng ảnh của bạn, ví dụ: { src: 'anh/bien.jpg', ten: 'Biển' }
const mau = (a, b) => 'data:image/svg+xml,' + encodeURIComponent(
  `<svg xmlns="http://www.w3.org/2000/svg" width="800" height="600"><defs><linearGradient id="g" x2="1" y2="1"><stop stop-color="${a}"/><stop offset="1" stop-color="${b}"/></linearGradient></defs><rect width="800" height="600" fill="url(#g)"/><circle cx="580" cy="180" r="70" fill="#fff8"/><path d="M0 600V430L220 280L420 460L560 360L800 520V600Z" fill="#0005"/></svg>`);
const DS_ANH = [
  { src: mau('#ff9966', '#ff5e62'), ten: 'Ảnh 1' },
  { src: mau('#36d1dc', '#5b86e5'), ten: 'Ảnh 2' },
  { src: mau('#a18cd1', '#fbc2eb'), ten: 'Ảnh 3' },
  { src: mau('#11998e', '#38ef7d'), ten: 'Ảnh 4' },
];

const xem = document.getElementById('xem');
let viTri = 0;
function hienAnh(i) {
  viTri = (i + DS_ANH.length) % DS_ANH.length;
  const anh = document.getElementById('anhLon');
  anh.src = DS_ANH[viTri].src;
  anh.alt = DS_ANH[viTri].ten;
  document.getElementById('chuThich').textContent = `${DS_ANH[viTri].ten} (${viTri + 1}/${DS_ANH.length})`;
}
DS_ANH.forEach((a, i) => {
  const nut = document.createElement('button');
  const img = document.createElement('img');
  img.src = a.src; img.alt = a.ten; img.loading = 'lazy';
  nut.append(img);
  nut.onclick = () => { hienAnh(i); xem.showModal(); };
  document.getElementById('luoi').append(nut);
});
document.getElementById('truoc').onclick = () => hienAnh(viTri - 1);
document.getElementById('sau').onclick = () => hienAnh(viTri + 1);
document.getElementById('dong').onclick = () => xem.close();
xem.addEventListener('keydown', e => {
  if (e.key === 'ArrowLeft') hienAnh(viTri - 1);
  if (e.key === 'ArrowRight') hienAnh(viTri + 1);
});

// ===== Hiệu ứng: sao băng, pháo hoa, hiện dần =====
if (!dungYen) {
  const lop = document.getElementById('hieuUng');
  const c = lop.getContext('2d');
  const co = () => { lop.width = innerWidth; lop.height = innerHeight; };
  addEventListener('resize', co); co();

  let hat = [], saoBang = [], bong = [];
  addEventListener('pointermove', e => {
    if (e.target.closest('dialog')) return;
    bong.push({ x: e.clientX, y: e.clientY, song: 1 });
    bong = bong.slice(-30);
  });
  addEventListener('pointerdown', e => {
    if (e.target.closest('dialog')) return;
    for (let i = 0; i < 70; i++) {
      const goc = rand(0, 6.28), v = rand(1, 7);
      hat.push({ x: e.clientX, y: e.clientY, vx: Math.cos(goc) * v, vy: Math.sin(goc) * v,
                 song: 1, mau: MAU_DEN[i % MAU_DEN.length] });
    }
  });

  (function chay() {
    c.clearRect(0, 0, lop.width, lop.height);
    for (const b of bong) {
      b.song -= .045;
      const r = Math.max(b.song, 0) * 14;
      c.globalAlpha = Math.max(b.song, 0) * .5;
      c.fillStyle = '#ff9ec4'; c.shadowColor = '#fff'; c.shadowBlur = 18;
      c.beginPath(); c.arc(b.x, b.y, r, 0, 6.28); c.fill();
    }
    c.shadowBlur = 0;
    bong = bong.filter(b => b.song > 0);
    for (const h of hat) {
      h.x += h.vx; h.y += h.vy; h.vy += .07; h.song -= .018;
      c.globalAlpha = Math.max(h.song, 0);
      c.fillStyle = h.mau;
      c.beginPath(); c.arc(h.x, h.y, 2.5, 0, 6.28); c.fill();
    }
    for (const m of saoBang) {
      m.x -= 9; m.y += 4; m.song -= .02;
      c.globalAlpha = Math.max(m.song, 0);
      c.strokeStyle = '#fff'; c.lineWidth = 2;
      c.beginPath(); c.moveTo(m.x, m.y); c.lineTo(m.x + 70, m.y - 31); c.stroke();
    }
    hat = hat.filter(h => h.song > 0);
    saoBang = saoBang.filter(m => m.song > 0);
    requestAnimationFrame(chay);
  })();

  const theoDoi = new IntersectionObserver(ds => ds.forEach(d => {
    if (d.isIntersecting) { d.target.classList.remove('an'); theoDoi.unobserve(d.target); }
  }));
  document.querySelectorAll('section').forEach(x => { x.classList.add('an'); theoDoi.observe(x); });
}

// ===== Đốm sáng theo chuột trong khối nội dung =====
document.querySelectorAll('section, .the div').forEach(o => {
  o.addEventListener('pointermove', e => {
    const k = o.getBoundingClientRect();
    o.style.setProperty('--x', e.clientX - k.left + 'px');
    o.style.setProperty('--y', e.clientY - k.top + 'px');
  });
  o.addEventListener('pointerleave', () => { o.style.removeProperty('--x'); o.style.removeProperty('--y'); });
});

// ===== Thanh tiến độ, nút lên đầu trang, chữ gõ dần =====
const nutLen = document.getElementById('len');
function khiCuon() {
  const tong = document.documentElement.scrollHeight - innerHeight;
  document.getElementById('tienDo').style.transform = `scaleX(${tong > 0 ? scrollY / tong : 0})`;
  nutLen.classList.toggle('giau', scrollY < 300);
}
addEventListener('scroll', khiCuon, { passive: true });
khiCuon();
nutLen.onclick = () => scrollTo({ top: 0, behavior: dungYen ? 'auto' : 'smooth' });

if (!dungYen) {
  const tieuDe = document.querySelector('h1');
  const chu = [...tieuDe.textContent.normalize('NFC')];
  tieuDe.setAttribute('aria-label', chu.join(''));
  tieuDe.style.minHeight = tieuDe.offsetHeight + 'px';
  let n = 0;
  (function go() {
    tieuDe.textContent = chu.slice(0, ++n).join('') || ' ';
    if (n < chu.length) setTimeout(go, 110);
  })();
}

// ===== Trợ lý trả lời theo từ khóa (sửa câu trả lời tại đây) =====
const KIEN_THUC = [
  { tu: ['chào', 'hello', 'hi'], tra: 'Chào bạn! Mình có thể giúp gì?' },
  { tu: ['nhóm', 'thành viên'], tra: 'Nhóm có 4 thành viên, bạn xem ở phần Giới thiệu nhóm.', den: 'nhom' },
  { tu: ['ảnh', 'hình', 'video'], tra: 'Mời bạn xem phần Ảnh và video.', den: 'anh' },
  { tu: ['phân tích', 'giải pháp', 'nguyên nhân', 'thực trạng'], tra: 'Nội dung này ở phần Phân tích.', den: 'phan-tich' },
  { tu: ['liên hệ', 'email', 'mail'], tra: 'Email của nhóm: daun73478@gmail.com', den: 'lien-he' },
  { tu: ['đà lạt'], tra: 'Đà Lạt là thành phố ở Lâm Đồng, nổi tiếng với khí hậu mát, đồi thông và hoa.' },
];
const tin = document.getElementById('tinNhan');
function themTin(noiDung, toi) {
  const p = document.createElement('p');
  p.textContent = noiDung;
  if (toi) p.className = 'toi';
  tin.append(p);
  tin.scrollTop = tin.scrollHeight;
}
document.getElementById('moTL').onclick = () => {
  const k = document.getElementById('khungTL');
  k.hidden = !k.hidden;
};
document.getElementById('formTL').onsubmit = e => {
  e.preventDefault();
  const o = document.getElementById('cauHoi');
  const hoi = o.value.trim();
  if (!hoi) return;
  themTin(hoi, true);
  o.value = '';
  // so khớp nguyên từ để "hi" không khớp với "nhiêu"
  const sach = ' ' + hoi.normalize('NFC').toLowerCase().replace(/[^\p{L}\p{N}]+/gu, ' ') + ' ';
  const kq = KIEN_THUC.find(m => m.tu.some(t => sach.includes(' ' + t + ' ')));
  themTin(kq ? kq.tra : 'Mình chưa biết câu này. Bạn gửi email cho nhóm nhé.');
  if (kq && kq.den) document.getElementById(kq.den).scrollIntoView({ behavior: dungYen ? 'auto' : 'smooth' });
};
</script>
</body>
</html>
