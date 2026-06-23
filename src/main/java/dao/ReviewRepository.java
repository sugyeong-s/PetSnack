package dao;

import java.util.ArrayList;
import dto.Review;

public class ReviewRepository {
    private ArrayList<Review> listOfReviews = new ArrayList<Review>();
    private static ReviewRepository instance = new ReviewRepository();

    public static ReviewRepository getInstance() {
        return instance;
    }

    private static final String[] BREEDS = {
        "말티즈", "토이푸들", "포메라니안", "웰시코기", "시바견", "비글", "시츄", "요크셔테리어", "치와와", "코카스파니엘", "닥스훈트", "스피츠", "골든리트리버", "래브라도리트리버", "믹스견"
    };

    private static final String[] NAMES = {
        "보리", "초코", "코코", "콩이", "사랑이", "구름이", "두부", "몽이", "해피", "까미", "마루", "하루", "토리", "레오", "루이", "양송이", "쿠키", "호두", "단추", "버터"
    };

    private static final String[] SUFFIXES = {
        "맘", "아빠", "언니", "형아", "누나", "이모", "집사"
    };

    private static final String[] REGIONS = {
        "서울 강남", "서울 마포", "경기 용인", "경기 분당", "부산 해운대", "인천 송도", "대구 수성", "대전 유성", "광주 서구", "울산 남구", "제주 노형", "강원 강릉"
    };

    // Review Photos Pool (High Quality dog eating/portrait photos from Unsplash)
    private static final String[] REVIEW_IMAGES = {
        "1583511655857-d19b40a7a54e", // Cute retriever
        "1543466835-00a7907e9de1", // Beagle looking up
        "1537151625747-768eb6cf92b2", // Corgi portrait
        "1587300003388-59208cc962cb", // Cute white puppy
        "1517849845537-4d257902454a", // Pug close-up
        "1534361960057-19889db9621e", // Happy dog playing
        "1552053831-71594a27632d", // Golden retriever portrait
        "1507146426996-ef05306b995a", // Toy poodle
        "1596208013383-a28a16888def", // Sleeping puppy
        "1588943211346-0908a1fb0b01"  // Border collie portrait
    };

    public ReviewRepository() {
        // Generate 50 realistic reviews using the 5 core menu items
        for (int i = 1; i <= 50; i++) {
            String reviewId = "R" + (2000 + i);
            String date = "2026.06." + String.format("%02d", Math.max(1, 23 - (i / 2)));
            int rating = 4 + (i % 2); // 4 or 5 stars

            // Pick details deterministically based on index
            String breed = BREEDS[i % BREEDS.length];
            String name = NAMES[i % NAMES.length];
            String suffix = SUFFIXES[i % SUFFIXES.length];
            String authorName = name + suffix;
            String authorRegion = REGIONS[i % REGIONS.length];
            
            // Map to 5 core products
            String snackName;
            String concern;
            String title = "";
            String content = "";
            
            int productIndex = i % 5;
            if (productIndex == 0) {
                snackName = "[PetSnack] 캥거루 고기 야채 오븐 화식";
                concern = "taste"; // #입맛까다로움 #사료거부 안녕! #기호성최고
                String[] tasteTitles = {
                    "사료 거부하던 아이인데 토핑으로 섞어줬더니 난리 났어요!",
                    "진짜 입 짧은 푸들인데 식기를 싹싹 비웠습니다",
                    "캥거루 고기라 소화도 잘 되고 눈곱도 안 껴요",
                    "밥투정이 심했는데 이젠 밥때만 기다립니다"
                };
                String[] tasteContents = {
                    "사료 냄새만 맡아도 도망가던 애였는데, 이 캥거루 화식 살짝 전자레인지에 데워서 토핑으로 슥슥 섞어줬더니 언제 밥투정했냐는 듯 그릇 밑바닥까지 싹싹 핥아먹네요 ㅠㅠ 진짜 감동입니다.",
                    "입이 워낙 짧아서 영양 보충용 화식을 찾다가 캥거루 고기로 시켜봤어요. 지방 함량이 적어서 소화에도 부담 없고 알레르기 걱정 없이 순삭하네요. 강추합니다!",
                    "아침마다 사료 안 먹으려고 뻐기는 전쟁을 치렀는데 이거 한 숟가락이면 게임 끝입니다. 냄새도 고소하고 영양 밸런스가 좋은지 모질도 윤기가 돌기 시작했어요."
                };
                title = tasteTitles[i % tasteTitles.length];
                content = tasteContents[i % tasteContents.length];
            } else if (productIndex == 1) {
                snackName = "[PetSnack] 동해 메기살 동결건조 트릿";
                concern = "tears"; // #눈물자국개선 #알레르기케어
                String[] tearsTitles = {
                    "눈물자국이 확실히 옅어지고 뽀송해졌어요",
                    "단일 단백질이라 알레르기 안심하고 먹입니다",
                    "눈물 냄새도 싹 사라지고 털도 뽀얗게 올라와요",
                    "메기살이라 지방 부담도 없고 성분 최고네요"
                };
                String[] tearsContents = {
                    "말티즈라 눈물자국 때문에 스트레스 엄청 받았거든요. 밀가루 들어간 다른 간식 다 끊고 이 메기살 트릿만 단일 단백질 보상용으로 줬더니 한 달 만에 눈물자국이 옅어지고 뽀송뽀송하게 털이 올라와요!",
                    "알레르기가 심한 아이라 간식 고르기 어려웠는데 100% 천연 메기살이라 믿고 구매했어요. 알레르기 반응도 없고 기호성이 너무 좋습니다.",
                    "피부 긁는 증상이 눈에 띄게 줄어들고 눈 주변이 항상 건조하게 잘 유지돼요. 훈련용 트릿 크기로 크기도 앙증맞아 보상하기 편해요."
                };
                title = tearsTitles[i % tearsTitles.length];
                content = tearsContents[i % tearsContents.length];
            } else if (productIndex == 2) {
                snackName = "[PetSnack] 락토프리 자이언트 치즈 껌";
                concern = "dental"; // #치석/양치질 #입냄새예방 #소중한아이들
                String[] dentalTitles = {
                    "치석 관리에 직빵이고 엄청 오래 씹어먹어요",
                    "양치질 싫어해서 골머리 썩혔는데 드디어 탈출!",
                    "락토프리라 장 예민한 아기인데도 변 상태가 좋네요",
                    "단단하고 구수해서 스트레스 해소용으로 딱입니다"
                };
                String[] dentalContents = {
                    "우유 성분 때문에 유당불내증 걱정했는데 락토프리라 설사도 안 하고 변 상태가 아주 예쁩니다. 무엇보다 양치질 끔찍이도 싫어하는 녀석인데 이 치즈 껌 씹으면서 어금니 치석이 많이 떨어졌어요!",
                    "자이언트 사이즈라 대형견인 저희 애한테도 안성맞춤이네요. 꼬숩한 치즈 냄새가 나고, 씹는 재미가 있어서 그런지 이거 하나 주면 얌전히 혼자 잘 가지고 놀아서 집사 개인 시간이 생겨서 너무 좋습니다.",
                    "양치 시킬 때마다 물려서 상처투성이였는데 덴탈껌으로 자연스럽게 치아 관리 중이에요. 치석 제거에 효과가 좋은지 입 냄새가 신기하게 안 나네요."
                };
                title = dentalTitles[i % dentalTitles.length];
                content = dentalContents[i % dentalContents.length];
            } else if (productIndex == 3) {
                snackName = "[PetSnack] 촉촉 고구마 오트밀 마들렌";
                concern = "delivery"; // #신선배송/포장 #부드러운식감
                String[] deliveryTitles = {
                    "아이스팩 가득 신선 배송에 빵이 엄청 부드러워요",
                    "기념일 선물로 준비했는데 기호성 완전 폭발합니다",
                    "냉장 탑차 배송이라 여름철에도 상할 걱정 없어요",
                    "소화 능력이 떨어진 노령견인데도 보드랍게 잘 삼켜요"
                };
                String[] deliveryContents = {
                    "여름이라 수제빵이 상하진 않을까 고민했는데 보냉 보관 상태가 감동입니다. 아이스팩이 땡땡 얼어서 배송 왔고 뜯자마자 고구마의 달콤 고소한 향이 나요. 엄청 촉촉해서 노령견인 저희 아이가 편하게 먹네요.",
                    "생일이라 사줘봤는데 너무 좋아해요! 부드럽게 잘 부서져서 급여하기도 편하고, 기호성도 장난 아닙니다. 다 먹으면 다음 생일에도 또 구매할 예정입니다.",
                    "밀가루 ZERO 쌀가루 베이스라 예민한 피부인데도 가려움증 없이 지나갔어요. 신선하게 잘 와서 안심하고 식탁에 둘 수 있었습니다."
                };
                title = deliveryTitles[i % deliveryTitles.length];
                content = deliveryContents[i % deliveryContents.length];
            } else {
                snackName = "[PetSnack] 무항생제 돼지 안심 져키";
                concern = "taste"; // #집사의정성 #오븐속의변화 #기호성폭발
                String[] taste2Titles = {
                    "기호성이 진짜 폭발하네요! 오븐 져키 최고",
                    "수제 져키라 그런지 식감도 쫀득하고 진짜 잘 먹어요",
                    "집사 정성이 담긴 간식이라 그런지 아이 반응이 다릅니다",
                    "돼지 안심이라 기름기 없이 담백하고 순삭이에요"
                };
                String[] taste2Contents = {
                    "무항생제 돼지 안심이라 기름기 싹 빠진 쫀득한 식감이에요. 오븐에서 어떻게 건조했는지 고기 결이 그대로 살아있어서 아이가 환장하고 먹습니다. 수제 간식 전문점 느낌 물씬 나요.",
                    "항상 수제 간식 살 때 첨가물이 걱정인데 보존료도 전혀 없고 아주 신선하게 왔어요. 집에서 오븐으로 말려주던 정성 그대로 만들어진 것 같아 대만족입니다.",
                    "뜯자마자 고기 냄새가 정말 꼬숩게 나요. 저희 집 강아지가 기력이 좀 딸려 보였는데 져키 한 개 뚝딱하고 신나서 뛰어다닙니다. 기호성 폭발이에요!"
                };
                title = taste2Titles[i % taste2Titles.length];
                content = taste2Contents[i % taste2Contents.length];
            }

            // Age and weight
            String age = (1 + (i % 12)) + "살";

            // Determine size based on weight (small, medium, large)
            double rawWeight;
            String weight;
            String size;
            
            int sizeType = i % 3;
            if (sizeType == 0) {
                // Large dog: 15kg ~ 32kg
                rawWeight = 16.0 + ((i * 7) % 17) * 0.9;
                weight = String.format("%.1fkg", rawWeight);
                size = "large";
            } else if (sizeType == 1) {
                // Small dog: 1.5kg ~ 4.9kg
                rawWeight = 1.5 + ((i * 3) % 7) * 0.5;
                weight = String.format("%.1fkg", rawWeight);
                size = "small";
            } else {
                // Medium dog: 5.0kg ~ 14.8kg
                rawWeight = 5.2 + ((i * 5) % 12) * 0.8;
                weight = String.format("%.1fkg", rawWeight);
                size = "medium";
            }

            // Image file path referencing curated high quality puppy photos
            String imgId = REVIEW_IMAGES[i % REVIEW_IMAGES.length];
            String avatarUrl = "https://images.unsplash.com/photo-" + imgId + "?w=400&auto=format&fit=crop&q=80";

            listOfReviews.add(new Review(reviewId, title, content, rating, date, authorName, authorRegion, 
                                         snackName, breed, weight, age, avatarUrl, concern, size));
        }
    }

    public ArrayList<Review> getAllReviews() {
        return listOfReviews;
    }
}
