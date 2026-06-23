package dto;

public class Review {
    private String reviewId;
    private String title;
    private String content;
    private int rating;
    private String date;
    private String authorName;
    private String authorRegion;
    private String snackName;
    private String breed;
    private String weight;
    private String age;
    private String avatarUrl;
    private String concern; // taste, tears, dental, delivery
    private String size; // small, medium, large

    public Review(String reviewId, String title, String content, int rating, String date, 
                  String authorName, String authorRegion, String snackName, String breed, 
                  String weight, String age, String avatarUrl, String concern, String size) {
        this.reviewId = reviewId;
        this.title = title;
        this.content = content;
        this.rating = rating;
        this.date = date;
        this.authorName = authorName;
        this.authorRegion = authorRegion;
        this.snackName = snackName;
        this.breed = breed;
        this.weight = weight;
        this.age = age;
        this.avatarUrl = avatarUrl;
        this.concern = concern;
        this.size = size;
    }

    // Getters and Setters
    public String getReviewId() { return reviewId; }
    public void setReviewId(String reviewId) { this.reviewId = reviewId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public int getRating() { return rating; }
    public void setRating(int rating) { this.rating = rating; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getAuthorName() { return authorName; }
    public void setAuthorName(String authorName) { this.authorName = authorName; }

    public String getAuthorRegion() { return authorRegion; }
    public void setAuthorRegion(String authorRegion) { this.authorRegion = authorRegion; }

    public String getSnackName() { return snackName; }
    public void setSnackName(String snackName) { this.snackName = snackName; }

    public String getBreed() { return breed; }
    public void setBreed(String breed) { this.breed = breed; }

    public String getWeight() { return weight; }
    public void setWeight(String weight) { this.weight = weight; }

    public String getAge() { return age; }
    public void setAge(String age) { this.age = age; }

    public String getAvatarUrl() { return avatarUrl; }
    public void setAvatarUrl(String avatarUrl) { this.avatarUrl = avatarUrl; }

    public String getConcern() { return concern; }
    public void setConcern(String concern) { this.concern = concern; }

    public String getSize() { return size; }
    public void setSize(String size) { this.size = size; }

    // Helpers for tags
    public String getConcernTag() {
        if (snackName != null && snackName.contains("캥거루")) return "입맛까다로움";
        if (snackName != null && snackName.contains("돼지")) return "입맛까다로움";
        if (snackName != null && snackName.contains("메기살")) return "눈물자국";
        if (snackName != null && snackName.contains("치즈 껌")) return "치석케어";
        if (snackName != null && snackName.contains("마들렌")) return "신선배송";
        return "건강간식";
    }

    public String[] getHashtags() {
        if (snackName != null && snackName.contains("캥거루")) {
            return new String[]{"입맛까다로움", "사료거부 안녕!", "기호성최고"};
        } else if (snackName != null && snackName.contains("돼지")) {
            return new String[]{"집사의정성", "오븐속의변화", "기호성폭발"};
        } else if (snackName != null && snackName.contains("메기살")) {
            return new String[]{"눈물자국개선", "알레르기케어"};
        } else if (snackName != null && snackName.contains("치즈 껌")) {
            return new String[]{"치석/양치질", "입냄새예방", "소중한아이들"};
        } else if (snackName != null && snackName.contains("마들렌")) {
            return new String[]{"신선배송/포장", "부드러운식감"};
        }
        return new String[]{"건강간식", "추천간식"};
    }
}
