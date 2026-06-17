#!/bin/bash
# Figma MCP 에셋 일괄 다운로드 스크립트
# 실행 전: Figma 앱을 열고 professional 섹션 프레임을 선택하세요

DEST="/Users/imac/Desktop/0602_홈페이지 제작/svg"
mkdir -p "$DEST"

BASE="http://localhost:3845/assets"

# 확인
echo "🔍 MCP 서버 연결 확인..."
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$BASE/859e7a49b36c91aeb8510a95db9219da6018cbef.svg")
if [ "$STATUS" != "200" ]; then
  echo "❌ MCP 서버에서 에셋을 가져올 수 없어요 (HTTP $STATUS)"
  echo "   → Figma 앱에서 Dev Mode MCP 서버가 활성화되어 있는지 확인하세요"
  echo "   → Figma → 메뉴 → Preferences → Enable Dev Mode MCP Server"
  exit 1
fi
echo "✅ 연결 성공!"

download() {
  local hash=$1
  local name=$2
  local url="$BASE/$hash.svg"
  local file="$DEST/$name.svg"
  curl -s -o "$file" "$url"
  if [ -s "$file" ]; then
    echo "  ✓ $name.svg"
  else
    echo "  ✗ $name.svg (실패)"
    rm -f "$file"
  fi
}

echo ""
echo "📥 카드 에셋 다운로드..."
download "859e7a49b36c91aeb8510a95db9219da6018cbef" "card-stars"
download "b6e6fef8ce2f77880c865ee1a6f28863129840a0" "card-pin"

echo ""
echo "📥 트로피 일러스트 다운로드..."
download "dbf5c2072cebbc52d326d0001832cd78faf0ef44" "trophy-left-handle"
download "89d6a56747eacc5b33f3f29b0c85fad2d1f2fb13" "trophy-right-handle"
download "2445fcd227eef26ca851145b64e6424060316d7e" "trophy-cosmetics-top"
download "95b653cfa0b83fa38a8b388f585dd843b0c3d4fa" "trophy-cosmetics-right"
download "f75621b66d0a86b70e32bc5f1e7d0330829aad2c" "trophy-figure"
download "3a6d24dd58c23e1d47c54231f13133a3e624b784" "trophy-body"

echo ""
echo "📥 진열 스탠드 다운로드..."
download "641d9d9d026ceb4e65ce689f8c7385977df4d08b" "desk-man"
download "0b6dccb70b49e5e10926444f76cfe252d361b17e" "desk-stage"
download "653320e163abc53d7a8008d48507f941695e3c49" "desk-shelf"
download "20b33412b4750a723a7263228f2c57ba6a1f8986" "desk-ribbon"
download "df61180c7728f480fb9ea0bcac76dd86e46eafe2" "product-cream"
download "8d14f8c4c49f195bd8eb6ce929fb37c016c3604f" "product-pink-bottle"
download "7eb672128e41d0ecb974dca4c557a9b15226a0e9" "product-yellow-bottle"
download "8d330ef41101ab273bf6bf73240fb60c8483eae0" "product-toothpaste"
download "7680c98e04cf81bcc8d81ab7c2febeff414f10a6" "product-red-bottle"
download "3a0d1145cb3acbe8a60028a715fef4bf10dfce4b" "product-blue-bottle"
download "c9dd355ce0b53e39abaadbc1fe3bc0f7d278036d" "product-red-bottle2"
download "849c99611b0bf87ff3765db772186dc9d60f0a86" "product-blue-bottle2"
download "3382f7a8c87e4f6cc6a61bf9807801fd96dbb064" "product-scrub"
download "656795c7c790a2c2e89c9ee36fc03fbc2c0dba96" "desk-shelf-line"

echo ""
echo "📥 마을 배경 다운로드..."
download "4a27d70e680bba796350136fee3e7da617777287" "town-building-A"
download "dba3e7224397cb8d3858d22af426d8f917f1be7b" "town-window-1"
download "b79efce57b498b523d85d581f1df59cda2680a7f" "town-window-2"
download "af6f0c311acec807f0d91179dc2ce1ebd774b2e4" "town-window-3"
download "d9775ccf017c19037f4bfa1fde280b1671f0ed90" "town-window-4"
download "e2bfdfd7c796f470233f6cb674715080fc2fb87e" "town-window-5"
download "f9f396516e86902046a162faca1af20cea819f5c" "town-window-6"
download "1c68a55b0f4ea3ae4447e7f336da718b22c81f60" "town-building-top"
download "5d1499b0bd1d43abaad7230e8d3424d77107d96b" "town-building-B"
download "93615dd9111d576509850661d0ca38d61a346409" "town-building-C"
download "1e176442379688dde0ffb35d3666700b2ce15b14" "town-building-D"
download "e8b90fec912b1bd6bbb758833e0939b9a37fcb80" "town-shop-1"
download "1c471b5b02f585b915ca80e82d68da260182a5d6" "town-shop-2"
download "97120a6d311172e51885b48176e8c5682f29b4ed" "town-shop-3"
download "d7a8e8ea83a915b24b2869d9696234199bcf9fd1" "town-shop-4"
download "bc537c96d5b85cc392e9ee5d62786216265416b5" "town-shop-5"
download "1a0c5f8aedee12092be6766e81037c7fd3bb8687" "town-building-E"
download "3f5c092e94d08e002c46b98f52ac37cdefdf27dd" "town-building-F"
download "44f327c289be4e30f3802adbf5618c611414f178" "town-building-G"
download "87e19590029c5b7699dd06db2640c662a9aba7d5" "town-shop-6"
download "4522966c4b9f534ec5244c5bf3548be157640ca1" "town-shop-7"
download "c7e7b658082d31cba1f1c608007929c615d3455f" "town-shop-8"
download "c631f23488ab37339d07d22b3f1d97e877816a48" "town-building-big"
download "33c7dcf5c0d254020131bbfe1e28541496e6f908" "town-building-H"
download "b43fbbc1ad8cc8eb8f47c20a93a54d154077fb7c" "town-building-I"
download "00c1a22dccf387967d43340278f667dd79f144f8" "town-building-J"
download "f19f99c700b62daca1d5ad8b4b9c224745ff0404" "town-building-K"
download "245986e126d3938699b521d6eda769746cc91102" "town-building-L"
download "b0491195aeebd4e3c6eee2d45ff445d3a0f10385" "town-building-M"
download "25755cca6f25c3fec1fa0fdae28152a707f7576b" "town-building-N"
download "5113570b27029041ef788c46e6252eabe263130e" "town-building-O"
download "99a5bde9f9f145c048138e3bd5cb8072de250555" "town-building-P"
download "dbf5c2072cebbc52d326d0001832cd78faf0ef44" "town-building-Q"
download "89d6a56747eacc5b33f3f29b0c85fad2d1f2fb13" "town-building-R"

echo ""
echo "📥 캐릭터 다운로드..."
download "a8f6ad50f196c78463003abf25dc033ab39a35c1" "grass-03"
download "156ddb7e58f7a882d6665b41051c47a00e686f3a" "grass-02"
download "43cb72c96172070694ea041b30c8aa4885d2e739" "grass-01"
download "625bfbe326daef4ae590c08365fb79c6c3280285" "char-kid"
download "e787d7618248aacfdfb13bbc6a3ce8ca503ccab5" "char-mother"
download "d2797c20ce2efe3544826e14a0d025935369b3c6" "char-cushion-head"
download "0d6cfca4f05821f127bfc9a538e9caf8854f4e25" "char-cushion-body"
download "85124402915dc7e38585dfce8ca981ed742d5db9" "char-cream"
download "aac00dce4a22bce699d99010d998e3e7e4fc0d40" "char-kid-running-01"
download "0bbfcf2643154273ecdc2658f2ed57606cf0801e" "char-kid-running-02"
download "a815b578e7f760a0d3ad07840787aec485bb8861" "char-spray"

echo ""
COUNT=$(ls "$DEST"/*.svg 2>/dev/null | wc -l | tr -d ' ')
echo "🎉 완료! $COUNT개 SVG 파일 저장됨 → $DEST"
