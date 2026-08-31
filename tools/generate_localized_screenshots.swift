import AppKit
import Foundation

struct Copy {
    let s1Title: [String]; let s1Subtitle: [String]; let proof: String
    let s2: [String]; let s3: [String]; let s4: [String]
}

let copies: [String: Copy] = [
    "en": .init(s1Title:["PHOTO TO VIDEO","WITH AI"], s1Subtitle:["Turn your photo into video","effortlessly"], proof:"Videos created from photos", s2:["TEXT-TO-VIDEO","GENERATION"], s3:["90+ CREATIVE","AI TEMPLATES"], s4:["MULTIPLE","LANGUAGES"]),
    "tr": .init(s1Title:["YAPAY ZEKÂ İLE","FOTOĞRAFTAN VİDEOYA"], s1Subtitle:["Fotoğrafını zahmetsizce","videoya dönüştür"], proof:"Fotoğraftan oluşturulan video", s2:["METİNDEN VİDEO","OLUŞTURMA"], s3:["90+ YARATICI","YAPAY ZEKÂ ŞABLONU"], s4:["BİRDEN FAZLA","DİL"]),
    "de": .init(s1Title:["MIT KI VOM FOTO","ZUM VIDEO"], s1Subtitle:["Verwandle dein Foto mühelos","in ein Video"], proof:"Aus Fotos erstellte Videos", s2:["TEXT-ZU-VIDEO-","GENERIERUNG"], s3:["90+ KREATIVE","KI-VORLAGEN"], s4:["MEHRERE","SPRACHEN"]),
    "es": .init(s1Title:["DE FOTO A VIDEO","CON IA"], s1Subtitle:["Convierte tu foto en video","sin esfuerzo"], proof:"Videos creados a partir de fotos", s2:["GENERACIÓN DE VIDEO","DESDE TEXTO"], s3:["MÁS DE 90 PLANTILLAS","CREATIVAS DE IA"], s4:["VARIOS","IDIOMAS"]),
    "fr": .init(s1Title:["DE LA PHOTO À LA VIDÉO","AVEC L’IA"], s1Subtitle:["Transformez votre photo en vidéo","sans effort"], proof:"Vidéos créées à partir de photos", s2:["GÉNÉRATION VIDÉO","PAR TEXTE"], s3:["PLUS DE 90 MODÈLES","IA CRÉATIFS"], s4:["PLUSIEURS","LANGUES"]),
    "id": .init(s1Title:["FOTO JADI VIDEO","DENGAN AI"], s1Subtitle:["Ubah foto menjadi video","dengan mudah"], proof:"Video dibuat dari foto", s2:["PEMBUATAN VIDEO","DARI TEKS"], s3:["90+ TEMPLATE AI","KREATIF"], s4:["BERBAGAI","BAHASA"]),
    "it": .init(s1Title:["DA FOTO A VIDEO","CON L’IA"], s1Subtitle:["Trasforma la tua foto in video","senza sforzo"], proof:"Video creati dalle foto", s2:["GENERAZIONE VIDEO","DA TESTO"], s3:["OLTRE 90 MODELLI","IA CREATIVI"], s4:["PIÙ","LINGUE"]),
    "ja": .init(s1Title:["AIで写真を","動画に"], s1Subtitle:["写真をかんたんに","動画へ変換"], proof:"写真から作成された動画", s2:["テキストから","動画を生成"], s3:["90種類以上の","AIテンプレート"], s4:["多言語に","対応"]),
    "ko": .init(s1Title:["AI로 사진을","동영상으로"], s1Subtitle:["사진을 손쉽게","동영상으로 바꾸세요"], proof:"사진으로 만든 동영상", s2:["텍스트로","동영상 생성"], s3:["90개 이상의 창의적인","AI 템플릿"], s4:["다양한","언어 지원"]),
    "pt": .init(s1Title:["DE FOTO PARA VÍDEO","COM IA"], s1Subtitle:["Transforme sua foto em vídeo","sem esforço"], proof:"Vídeos criados a partir de fotos", s2:["GERAÇÃO DE VÍDEO","POR TEXTO"], s3:["MAIS DE 90 MODELOS","CRIATIVOS DE IA"], s4:["VÁRIOS","IDIOMAS"]),
    "ru": .init(s1Title:["ИЗ ФОТО В ВИДЕО","С ПОМОЩЬЮ ИИ"], s1Subtitle:["Превратите фото в видео","без усилий"], proof:"Видео, созданные из фото", s2:["СОЗДАНИЕ ВИДЕО","ИЗ ТЕКСТА"], s3:["БОЛЕЕ 90 ТВОРЧЕСКИХ","ИИ-ШАБЛОНОВ"], s4:["МНОЖЕСТВО","ЯЗЫКОВ"]),
    "vi": .init(s1Title:["BIẾN ẢNH THÀNH VIDEO","BẰNG AI"], s1Subtitle:["Biến ảnh thành video","thật dễ dàng"], proof:"Video được tạo từ ảnh", s2:["TẠO VIDEO","TỪ VĂN BẢN"], s3:["HƠN 90 MẪU AI","SÁNG TẠO"], s4:["ĐA","NGÔN NGỮ"]),
    "zh": .init(s1Title:["AI 照片转视频"], s1Subtitle:["轻松将照片","变成视频"], proof:"使用照片创建的视频", s2:["文字生成","视频"], s3:["90+ 创意","AI 模板"], s4:["支持多种","语言"])
]

let appStoreNames: [String: String] = [
    "de":"German", "en":"English (U.S.)", "es":"Spanish (Spain)",
    "fr":"French", "id":"Indonesian", "it":"Italian", "ja":"Japanese",
    "ko":"Korean", "pt":"Portuguese (Brazil)", "ru":"Russian",
    "tr":"Turkish", "vi":"Vietnamese", "zh":"Chinese (Simplified)"
]

let pink = NSColor(calibratedRed: 1.0, green: 0.20, blue: 0.70, alpha: 1)
let white = NSColor.white
let width = 1284, height = 2778

func font(_ size: CGFloat, bold: Bool = true) -> NSFont {
    NSFont.systemFont(ofSize: size, weight: bold ? .heavy : .regular)
}

func drawCentered(_ text: String, y: CGFloat, maxWidth: CGFloat, size: CGFloat, color: NSColor, bold: Bool = true) {
    var actual = size
    var attrs: [NSAttributedString.Key: Any] = [.font: font(actual, bold: bold), .foregroundColor: color]
    while (text as NSString).size(withAttributes: attrs).width > maxWidth && actual > 36 {
        actual -= 2; attrs[.font] = font(actual, bold: bold)
    }
    let measured = (text as NSString).size(withAttributes: attrs)
    (text as NSString).draw(at: NSPoint(x: (CGFloat(width)-measured.width)/2, y: CGFloat(height)-y-measured.height), withAttributes: attrs)
}

func render(master: String, output: String, slide: Int, copy: Copy) throws {
    guard let image = NSImage(contentsOfFile: master) else { throw NSError(domain:"Image", code:1) }
    guard let rep = NSBitmapImageRep(bitmapDataPlanes:nil, pixelsWide:width, pixelsHigh:height, bitsPerSample:8, samplesPerPixel:4, hasAlpha:true, isPlanar:false, colorSpaceName:.deviceRGB, bytesPerRow:0, bitsPerPixel:32) else { throw NSError(domain:"Bitmap", code:2) }
    let context = NSGraphicsContext(bitmapImageRep: rep)!
    NSGraphicsContext.saveGraphicsState(); NSGraphicsContext.current = context
    NSColor.black.setFill(); NSRect(x:0,y:0,width:width,height:height).fill()
    image.draw(in:NSRect(x:0,y:0,width:width,height:height), from:.zero, operation:.copy, fraction:1)
    if slide == 1 {
        for (i,line) in copy.s1Title.enumerated() { drawCentered(line, y: 1980 + CGFloat(i)*130, maxWidth:1120, size:112, color:i == 0 ? pink : white) }
        for (i,line) in copy.s1Subtitle.enumerated() { drawCentered(line, y: 2245 + CGFloat(i)*67, maxWidth:1060, size:55, color:white, bold:false) }
        drawCentered("10M+", y:2415, maxWidth:700, size:104, color:white)
        drawCentered(copy.proof, y:2540, maxWidth:1000, size:46, color:white, bold:false)
    } else {
        let lines = slide == 2 ? copy.s2 : (slide == 3 ? copy.s3 : copy.s4)
        for (i,line) in lines.enumerated() {
            let color: NSColor = slide == 3 ? (i == 0 ? pink : white) : (i == 0 ? white : pink)
            drawCentered(line, y: 185 + CGFloat(i)*150, maxWidth:1120, size:118, color:color)
        }
    }
    context.flushGraphics(); NSGraphicsContext.restoreGraphicsState()
    let data = rep.representation(using:.png, properties:[:])!
    try FileManager.default.createDirectory(at:URL(fileURLWithPath:output).deletingLastPathComponent(), withIntermediateDirectories:true)
    try data.write(to:URL(fileURLWithPath:output))
}

guard CommandLine.arguments.count == 4 else { fatalError("usage: script masters-dir output-dir manifest") }
let masters = CommandLine.arguments[1], out = CommandLine.arguments[2]
for (locale, copy) in copies.sorted(by: {$0.key < $1.key}) {
    for slide in 1...4 {
        try render(master:"\(masters)/0\(slide).png", output:"\(out)/\(appStoreNames[locale]!)/0\(slide).png", slide:slide, copy:copy)
    }
}
let manifest = copies.keys.sorted().map { "\(appStoreNames[$0]!): 01.png, 02.png, 03.png, 04.png" }.joined(separator:"\n") + "\n"
try manifest.write(toFile:CommandLine.arguments[3], atomically:true, encoding:.utf8)
