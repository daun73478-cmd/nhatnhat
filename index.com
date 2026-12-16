<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Tiếng lòng hậu phương – Dự án STEAM Ngữ văn Tổ 2</title>
<meta name="claude:search" content="Chuyên trang điện tử về dự án STEAM Ngữ văn của lớp 10A9, trường THPT Hà Huy Tập. Phân tích đoạn trích sử thi, thư giả định của nhân vật, hỏi đáp, mô hình sa bàn và mã QR podcast. Giao diện tối, tông đỏ vàng, có hiệu ứng chuyển động.">
<style>
:root{--bg:#160a0c;--card:#241216;--ink:#fbf1e1;--mute:#c9b5a6;--r:#ff4d4d;--g:#ffc83d;--line:#43232a;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
@media (prefers-color-scheme:light){:root:not([data-theme="dark"]){--bg:#faf3e3;--card:#fff;--ink:#2a1518;--mute:#6e5a52;--r:#c8140f;--g:#b8860b;--line:#e8d8b8}}
:root[data-theme="light"]{--bg:#faf3e3;--card:#fff;--ink:#2a1518;--mute:#6e5a52;--r:#c8140f;--g:#b8860b;--line:#e8d8b8}
html{scroll-behavior:smooth;scroll-padding-top:calc(env(safe-area-inset-top,0px) + 70px)}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font-family:"Be Vietnam Pro",system-ui,-apple-system,"Segoe UI",sans-serif;line-height:1.65;overflow-x:hidden}
a{color:inherit;text-decoration:none}
.wrap{max-width:1040px;margin:0 auto;padding:0 18px}
#bar{position:fixed;top:env(safe-area-inset-top,0px);left:0;height:4px;width:0;background:linear-gradient(90deg,var(--r),var(--g));z-index:50}
#glow{position:fixed;width:340px;height:340px;border-radius:50%;pointer-events:none;background:radial-gradient(circle,rgba(255,77,77,.2),transparent 65%);transform:translate(-50%,-50%);left:50%;top:30%;z-index:0}
.top{background:#12408c;color:#fff;font-size:11px;font-weight:700;text-align:center;padding:6px 10px;letter-spacing:.4px}
header{position:sticky;top:env(safe-area-inset-top,0px);z-index:20;background:#c8140f;color:#fff}
header .wrap{display:flex;justify-content:space-between;align-items:center;min-height:56px;gap:10px}
.logo{font-weight:800;font-size:13px;line-height:1.2;text-shadow:0 0 10px rgba(255,200,61,.7)}
nav{display:flex;gap:2px;align-items:center;overflow-x:auto}
nav a{font-size:11px;font-weight:700;padding:6px 9px;border-radius:6px;white-space:nowrap;transition:.2s}
nav a:hover{background:#fff;color:#c8140f;transform:translateY(-2px)}
#theme{border:1px solid rgba(255,255,255,.5);background:transparent;color:#fff;border-radius:8px;width:32px;height:32px;cursor:pointer;flex:none}
section{position:relative;z-index:1}
.hero{padding:56px 0}
.hero .wrap{display:grid;grid-template-columns:1.1fr .9fr;gap:30px;align-items:center}
@media(max-width:760px){.hero .wrap{grid-template-columns:1fr}}
.eb{font-size:12px;font-weight:800;color:var(--g);letter-spacing:1px}
.eb.r{color:var(--r);border-left:4px solid var(--r);padding-left:10px;margin-top:52px}
.hero h1{font-size:clamp(38px,8vw,68px);line-height:1;margin:8px 0 14px;color:var(--r);text-shadow:0 0 26px rgba(255,77,77,.45)}
.tg{color:var(--g);font-weight:700;margin:0 0 10px;min-height:26px}
.tg i{font-style:normal;border-right:3px solid var(--r);padding-right:3px;animation:bl .8s step-end infinite}
.hero p.d{color:var(--mute);max-width:480px;margin:0 0 22px}
.btn{display:inline-block;padding:12px 22px;border-radius:10px;font-weight:800;font-size:13px;color:#fff;background:linear-gradient(90deg,#c8140f,#ff4d4d);box-shadow:0 0 22px rgba(255,77,77,.5);transition:.25s;border:0;cursor:pointer;font-family:inherit}
.btn:hover{transform:scale(1.06) rotate(-1deg);box-shadow:0 0 36px rgba(255,77,77,.8)}
.btn.o{background:transparent;color:var(--r);border:2px solid var(--r);box-shadow:none;padding:8px 16px;font-size:12px}
.ph{border:2px dashed var(--g);border-radius:14px;background:var(--card);display:grid;place-items:center;text-align:center;padding:18px;color:var(--mute);font-size:12px;font-weight:700;min-height:180px;transition:.3s}
.ph:hover{transform:translateY(-6px) rotate(-1deg);box-shadow:0 0 28px rgba(255,200,61,.3)}
.ph small{display:block;font-weight:400;margin-top:4px}
.sp{position:absolute;font-size:24px;animation:fl 6s ease-in-out infinite;opacity:.8}
h2{font-size:clamp(24px,4vw,34px);line-height:1.2;margin:8px 0 20px}
.g3{display:grid;grid-template-columns:repeat(auto-fit,minmax(250px,1fr));gap:16px;margin-bottom:16px}
.flip{perspective:900px;height:220px;cursor:pointer}
.in{position:relative;width:100%;height:100%;transition:transform .6s;transform-style:preserve-3d}
.flip:hover .in,.flip.tap .in{transform:rotateY(180deg)}
.face{position:absolute;inset:0;backface-visibility:hidden;border-radius:14px;padding:20px;border:1px solid var(--line);border-top:4px solid var(--g);background:var(--card);display:flex;flex-direction:column;justify-content:center;overflow:auto}
.face.b{transform:rotateY(180deg);background:linear-gradient(135deg,#c8140f,#7a0c1c);color:#fff;border:0}
.face em{font-style:normal;font-size:11px;font-weight:800;color:var(--g)}
.face h3{margin:6px 0;font-size:17px;line-height:1.3}
.face p{margin:0;font-size:13.5px}
.hint{color:var(--mute);font-size:13px;margin:-8px 0 14px}
.letter{background:linear-gradient(160deg,#f7e6c4,#ecd29c);color:#3a1d14;border-radius:14px;padding:26px;box-shadow:0 0 30px rgba(255,200,61,.2);overflow:hidden;transition:max-height .6s;max-height:1400px}
.letter.c{max-height:150px;-webkit-mask-image:linear-gradient(#000 40%,transparent);mask-image:linear-gradient(#000 40%,transparent)}
.letter h3{color:#c8140f;margin:0 0 12px}
.letter p{margin:0 0 12px;font-size:14.5px}
.letter .sg{text-align:right;font-style:italic}
.letter .sg b{display:block;color:#c8140f;font-style:normal;font-size:18px}
.lw{display:grid;grid-template-columns:1fr 200px;gap:18px;margin-bottom:18px}
@media(max-width:760px){.lw{grid-template-columns:1fr}}
.au{display:flex;gap:16px;align-items:center;background:var(--card);border:2px solid var(--r);border-radius:14px;padding:18px;flex-wrap:wrap;margin-top:18px}
.au .ic{width:54px;height:54px;border-radius:50%;background:var(--r);display:grid;place-items:center;font-size:24px;animation:pu 1.8s ease-in-out infinite}
.au h4{margin:0;color:var(--g);font-size:15px}.au q{color:var(--mute);font-size:13px;font-style:italic}
.qa{background:var(--card);border:1px solid var(--line);border-left:5px solid var(--r);border-radius:12px;padding:20px;margin-bottom:16px;display:grid;grid-template-columns:70px 1fr;gap:14px;transition:.3s}
.qa:hover{transform:translateX(8px);box-shadow:0 0 24px rgba(255,77,77,.25)}
.qa .n{font-size:52px;font-weight:800;color:var(--g);line-height:1}
.qa h3{margin:0 0 8px;color:var(--r);font-size:16px}
.qa p{margin:0 0 8px;font-size:14px}
.qa b.t{display:inline-block;font-size:10px;color:#fff;background:var(--r);border-radius:4px;padding:1px 7px;margin-right:8px}
@media(max-width:560px){.qa{grid-template-columns:1fr}}
.ex{color:var(--mute);max-width:720px;margin:0 0 20px}
.qr{display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:18px}
.qc{border-radius:14px;padding:24px;color:#fff;transition:.3s}
.qc:hover{transform:translateY(-8px) scale(1.02)}
.qc h4{margin:0 0 4px;font-size:18px}.qc p{font-size:13px;margin:0 0 16px}
.qc .box{background:#fff;border-radius:10px;height:150px;width:150px;margin:0 auto;display:grid;place-items:center;color:#999;font-size:11px;border:2px dashed #bbb;animation:pu 2.4s ease-in-out infinite}
footer{margin-top:60px;background:#c8140f;color:#fff;padding:30px 0;text-align:center;font-size:12.5px;position:relative;z-index:1}
footer h5{font-size:16px;margin:0 0 8px}
footer p{margin:4px 0}
.fb{display:flex;justify-content:space-between;margin-top:18px;font-size:11px;font-weight:700;flex-wrap:wrap;gap:8px}
.rv{opacity:0;transform:translateY(28px);transition:opacity .6s,transform .6s}
.rv.show{opacity:1;transform:none}
@keyframes bl{50%{border-color:transparent}}
@keyframes fl{50%{transform:translateY(-18px) rotate(10deg)}}
@keyframes pu{50%{transform:scale(1.07)}}
@media (prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}.rv{opacity:1;transform:none}}
</style>
</head>
<body>
<div id="bar"></div><div id="glow"></div>
<div class="top">SỞ GIÁO DỤC VÀ ĐÀO TẠO TP.HCM | TRƯỜNG THPT HÀ HUY TẬP | DỰ ÁN STEAM NGỮ VĂN – TỔ 2</div>
<header><div class="wrap"><a class="logo" href="#top">TIẾNG LÒNG<br>HẬU PHƯƠNG</a>
<nav><a href="#top">TRANG CHỦ</a><a href="#pt">PHÂN TÍCH</a><a href="#thu">THƯ TAY</a><a href="#gn">GÓC NHÌN</a><a href="#sp">SẢN PHẨM STEAM</a><a href="#qr">MÃ QR ĐA PHƯƠNG TIỆN</a></nav>
<button id="theme" aria-label="Đổi giao diện">☀️</button></div></header>

<section class="hero" id="top"><i class="sp" style="left:3%;top:10%">✨</i><i class="sp" style="right:5%;top:6%;animation-delay:-2s">🏛️</i><i class="sp" style="left:46%;bottom:4%;animation-delay:-4s">📜</i>
<div class="wrap"><div>
<div class="eb">DỰ ÁN STEAM NGỮ VĂN – TỔ 2<br>LỚP 10A9</div>
<h1>TIẾNG LÒNG HẬU PHƯƠNG</h1>
<p class="tg">Tiếng lòng của <i id="ty"></i></p>
<p class="d">Khám phá vẻ đẹp nhân văn và nỗi đau chia ly trong đoạn trích ‘Ăng-đrô-mác từ biệt Héc-to’ (Sử thi I-li-át – Hô-me-rơ) qua lăng kính liên môn Ngữ văn – Lịch sử – Mĩ thuật – Công nghệ.</p>
<a class="btn" href="#pt">KHÁM PHÁ CHUYÊN TRANG ↗</a></div>
<div class="ph">[CHÈN ẢNH TOÀN CẢNH MÔ HÌNH SA BÀN STEAM TỔ 2]<small>Vùng thay ảnh giới thiệu mô hình của nhóm</small></div></div></section>

<main class="wrap">
<section id="pt"><div class="eb r">PHÂN TÍCH VĂN HỌC</div>
<h2>Ăng-đrô-mác: Trái tim người vợ, người mẹ trước ngưỡng cửa chiến tranh</h2>
<p class="hint">Rê chuột (hoặc chạm) vào thẻ để lật xem nội dung.</p>
<div class="g3">
<div class="flip rv"><div class="in"><div class="face"><em>GÓC NHÌN 01</em><h3>Nỗi lo âu tột độ bên cổng thành Xê</h3></div><div class="face b"><p>Nghe tin quân Tơ-roa thất thế, Ăng-đrô-mác hối hả bế con chạy ra cổng Xê, lòng chất chứa nỗi sợ mất đi điểm tựa duy nhất.</p></div></div></div>
<div class="flip rv"><div class="in"><div class="face"><em>GÓC NHÌN 02</em><h3>Quá khứ mất mát &amp; Lời van xin tha thiết</h3></div><div class="face b"><p>Cha và bảy anh em đã ngã xuống dưới tay A-sin; với nàng, Héc-to vừa là chồng, vừa là cha, là mẹ, là anh em ruột thịt. Nàng khẩn cầu chàng thủ thành thay vì xông pha trận mạc.</p></div></div></div>
<div class="flip rv"><div class="in"><div class="face"><em>GÓC NHÌN 03</em><h3>“Cười qua hàng lệ” &amp; Đức hy sinh thầm lặng</h3></div><div class="face b"><p>Trước lý tưởng anh hùng của Héc-to, nàng nén nỗi đau riêng, bế bé A-xti-a-nắc quay về dệt vải, ngoái đầu tiễn biệt trong nước mắt.</p></div></div></div>
</div>
<div class="ph rv" style="min-height:200px">[CHÈN ẢNH MINH HỌA: ĂNG-ĐRÔ-MÁC VÀ CON TRAI BÊN TƯỜNG THÀNH]</div></section>

<section id="thu"><div class="eb r">THƯ TỪ HẬU PHƯƠNG</div>
<h2>Lời nhắn gửi Héc-to từ hậu phương</h2>
<p class="hint" style="font-style:italic">Thư giả định – sáng tác dựa trên tình huống và tình cảm của nhân vật Ăng-đrô-mác trong đoạn trích sử thi I-li-át.</p>
<div class="lw"><div class="letter rv" id="lt">
<h3>Héc-to yêu dấu của thiếp!</h3>
<p>Thiếp viết những dòng này khi trong lòng vẫn còn vẹn nguyên nỗi lo âu sau cuộc gặp gỡ bên cổng thành Xê. Hình ảnh chàng chuẩn bị trở lại chiến trường trong tâm trí thiếp, khiến lòng thiếp chẳng thể nào yên.</p>
<p>Thiếp hiểu rằng chàng mang trên vai trách nhiệm bảo vệ thành Tơ-roa và những người dân nơi đây. Thiếp biết chàng là một người anh hùng dũng cảm, luôn đặt trách nhiệm của mình lên trên những mong muốn riêng tư. Thiếp tự hào về chàng, nhưng cũng không thể giấu đi nỗi sợ hãi khi nghĩ đến những hiểm nguy đang chờ đợi chàng phía trước.</p>
<p>Chàng có biết điều thiếp mong mỏi nhất lúc này là gì không? Thiếp chỉ mong được cùng chàng bình an trở về, để gia đình ta lại được sum họp dưới một mái nhà. Bé A-xti-a-nắc vẫn còn quá nhỏ để hiểu hết những điều đang diễn ra. Thiếp mong con được lớn lên trong vòng tay yêu thương của cả cha và mẹ, được nghe tiếng nói và cảm nhận sự chở che của chàng.</p>
<p>Thiếp không mong chàng trở thành một người anh hùng chỉ được mọi người ngợi ca, mà mong chàng cũng có thể trở về làm người chồng, người cha thân thương của gia đình. Bởi với mẹ con thiếp, sự hiện diện bình yên của chàng còn quý giá hơn mọi vinh quang nơi chiến trận.</p>
<p>Nếu có một điều ước, thiếp chỉ mong chiến tranh sớm kết thúc. Mong những người chồng không còn phải rời xa gia đình, những người vợ không phải sống trong thấp thỏm đợi chờ và những đứa trẻ được lớn lên trong bình yên.</p>
<p>Héc-to à, dù biết chàng còn mang trên vai trách nhiệm lớn lao, thiếp vẫn mong chàng luôn nhớ rằng phía sau cổng thành Tơ-roa, mẹ con thiếp vẫn hướng về chàng và chờ ngày đoàn tụ.</p>
<p><b style="color:#2a4a9c">Mong chàng bình an trở về!</b></p>
<p class="sg">Người vợ luôn yêu thương và mong chờ chồng,<b>Ăng-đrô-mác.</b></p>
</div><div class="ph rv"></div></div>
<button class="btn o" id="tg">THU GỌN BẢN ĐỌC</button>
<div class="au rv"><div class="ic">🔊</div><div style="flex:1;min-width:200px"><h4>LẮNG NGHE TIẾNG ĐỌC ĂNG-ĐRÔ-MÁC</h4><q>Hãy lắng nghe những lời tâm tình được gửi gắm qua giọng đọc của Ăng-đrô-mác – người vợ đang mong ngóng ngày chồng trở về.</q><br><a class="btn" href="#" style="margin-top:10px;padding:9px 16px">NGHE TRÊN GOOGLE DRIVE ↗</a></div></div></section>

<section id="gn"><div class="eb r">CHUYÊN MỤC PHỎNG VẤN &amp; GÓC NHÌN</div>
<h2>Phía sau bản anh hùng ca: Số phận và vẻ đẹp người phụ nữ hậu phương</h2>
<div class="qa rv"><div class="n">01</div><div><em style="font-size:11px;font-weight:800;color:var(--g);font-style:normal">GÓC NHÌN 01</em><h3>SỐ PHẬN NGƯỜI PHỤ NỮ GIỮA CHIẾN TRANH</h3><p><b class="t">HỎI</b><b>Chiến tranh đã đẩy người phụ nữ thời cổ đại vào hoàn cảnh như thế nào?</b></p><p><b class="t" style="background:#b8860b">ĐÁP</b>Chiến tranh không chỉ cướp đi sinh mạng của những người ra trận mà còn để lại nỗi lo âu, mất mát cho những người ở lại. Qua tâm trạng của Ăng-đrô-mác, ta thấy nỗi sợ mất chồng, nỗi lo cho tương lai của con và sự bất an trước một cuộc sống có thể tan vỡ bất cứ lúc nào.</p></div></div>
<div class="qa rv"><div class="n">02</div><div><em style="font-size:11px;font-weight:800;color:var(--g);font-style:normal">GÓC NHÌN 02</em><h3>VẺ ĐẸP CỦA NGƯỜI VỢ, NGƯỜI MẸ</h3><p><b class="t">HỎI</b><b>Qua nhân vật Ăng-đrô-mác, vẻ đẹp tâm hồn của người phụ nữ được thể hiện như thế nào?</b></p><p><b class="t" style="background:#b8860b">ĐÁP</b>Đó là tình yêu thương chồng sâu sắc, sự quan tâm dành cho con và khát vọng giữ gìn mái ấm gia đình. Nàng không chỉ lo cho hạnh phúc riêng mà còn đau đáu trước hiểm nguy mà Héc-to phải đối mặt.</p></div></div>
<div class="qa rv"><div class="n">03</div><div><em style="font-size:11px;font-weight:800;color:var(--g);font-style:normal">GÓC NHÌN 03</em><h3>TIẾNG LÒNG HẬU PHƯƠNG – THÔNG ĐIỆP HÔM NAY</h3><p><b class="t">HỎI</b><b>Câu chuyện của Ăng-đrô-mác gợi cho chúng ta suy nghĩ gì về chiến tranh và hòa bình?</b></p><p><b class="t" style="background:#b8860b">ĐÁP</b>Đằng sau ánh hào quang của những chiến công là nỗi đau của những người thân yêu phải chờ đợi, lo lắng và chịu cảnh chia lìa. Câu chuyện nhắc nhở chúng ta trân trọng tình cảm gia đình, cảm thông với những người ở hậu phương và đề cao giá trị của hòa bình.</p></div></div></section>

<section id="sp"><div class="eb r">MÔ HÌNH STEAM TỔ 2 – CỔNG THÀNH XÊ</div>
<h2>Khi văn học bước ra không gian đa chiều</h2>
<p class="ex">Mô hình STEAM tái hiện cuộc chia tay của Héc-to và Ăng-đrô-mác bên cổng thành Xê, có kích thước 30 × 20 cm, được chế tác từ vật liệu tái chế như bìa carton, que gỗ, đất sét tự khô và vải thô. Mô hình tích hợp hệ thống đèn LED vàng ấm 3V, góp phần tạo không gian cổ đại và tăng tính trực quan cho sản phẩm.</p>
<div class="g3"><div class="ph rv">[CHÈN ẢNH 1: MÔ HÌNH HOÀN CHỈNH]</div><div class="ph rv">[CHÈN ẢNH 2: CHI TIẾT CỔNG XÊ &amp; 3 NHÂN VẬT]</div><div class="ph rv"></div></div></section>

<section id="qr"><div class="eb r">TRẢI NGHIỆM SỐ HÓA &amp; MÃ QR</div>
<h2>QUÉT MÃ ĐỂ LẮNG NGHE VÀ CHIA SẺ CẢM XÚC</h2>
<div class="qr">
<div class="qc rv" style="background:linear-gradient(135deg,#c8140f,#8a0d14)"><h4>▣ PODCAST</h4><p>Lắng nghe cuộc đối thoại chia tay đầy cảm xúc giữa Héc-to và Ăng-đrô-mác.</p><div class="box">[Mã QR Podcast]</div></div>
<div class="qc rv" style="background:linear-gradient(135deg,#b8860b,#8a5f00)"><h4>▣ KHẢO SÁT CẢM NHẬN</h4><p>Chia sẻ cảm nhận và suy nghĩ của bạn sau khi tìm hiểu câu chuyện.</p><div class="box">[Mã QR Khảo sát]</div></div>
</div></section>
</main>

<footer><div class="wrap">
<h5>CHUYÊN TRANG ĐIỆN TỬ: TIẾNG LÒNG HẬU PHƯƠNG</h5>
<p>TRƯỜNG THPT HÀ HUY TẬP - TP. HỒ CHÍ MINH | DỰ ÁN STEAM NGỮ VĂN – TỔ 2</p>
<p>Địa chỉ trường: Đường 7, khu phố Nhị Đồng 2, phường Dĩ An, Thành phố Hồ Chí Minh</p>
<p>Trân trọng cảm ơn quý thầy cô, ban giám khảo và khách tham quan đã trải nghiệm sản phẩm của Tổ 2!</p>
<div class="fb"><span>© 2026 - Tổ 2 - Trường THPT Hà Huy Tập</span><a href="#top">VỀ ĐẦU TRANG ↑</a></div></div></footer>

<script>
const root=document.documentElement,tb=document.getElementById('theme');
tb.onclick=()=>{const dark=getComputedStyle(root).getPropertyValue('--bg').trim()==='#160a0c';root.dataset.theme=dark?'light':'dark';tb.textContent=dark?'🌙':'☀️'};
const words=['người vợ','người mẹ','hậu phương'];let wi=0,ci=0,del=false;const ty=document.getElementById('ty');
(function t(){const w=words[wi];ty.textContent=w.slice(0,ci);
if(!del&&ci<w.length){ci++;setTimeout(t,110)}else if(!del){del=true;setTimeout(t,1300)}
else if(ci>0){ci--;setTimeout(t,55)}else{del=false;wi=(wi+1)%words.length;setTimeout(t,300)}})();
addEventListener('scroll',()=>{const h=document.documentElement;document.getElementById('bar').style.width=(h.scrollTop/(h.scrollHeight-h.clientHeight||1)*100)+'%'});
const g=document.getElementById('glow');
addEventListener('pointermove',e=>{g.style.left=e.clientX+'px';g.style.top=e.clientY+'px'});
document.querySelectorAll('.flip').forEach(f=>f.onclick=()=>f.classList.toggle('tap'));
const lt=document.getElementById('lt'),tg=document.getElementById('tg');
tg.onclick=()=>{const c=lt.classList.toggle('c');tg.textContent=c?'MỞ RỘNG BẢN ĐỌC':'THU GỌN BẢN ĐỌC'};
const io=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting){e.target.classList.add('show');io.unobserve(e.target)}}),{threshold:.12});
document.querySelectorAll('.rv').forEach(el=>io.observe(el));
</script>
</body>
</html>
