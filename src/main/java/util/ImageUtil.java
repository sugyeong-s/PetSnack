package util;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import java.io.File;
import java.util.Random;
import dto.Snack;

public class ImageUtil {
    // 24 Curated High-Quality Dog Unsplash Photo IDs
    private static final String[] DOG_IMAGES = {
        "1543466835-00a7907e9de1", // Beagle looking cute
        "1537151625747-768eb6cf92b2", // Corgi
        "1583511655857-d19b40a7a54e", // Golden Retriever
        "1587300003388-59208cc962cb", // Cute white puppy
        "1517849845537-4d257902454a", // Pug
        "1534361960057-19889db9621e", // Two dogs playing
        "1544568100-847a948585b9", // Playful dog
        "1425082661705-1834bfd09dca", // Cute dog sleeping
        "1552053831-71594a27632d", // Golden dog
        "1507146426996-ef05306b995a", // Toy Poodle
        "1518717758536-85ae29035b6d", // Dog looking up
        "1518020382113-a7e8fc38eac9", // Pug tongue
        "1561037404-61cd46aa615b", // Dog running
        "1503256207526-0d5d80fa2f47", // Dog in forest
        "1477884213960-b93714ee124f", // Two dogs on beach
        "1530281700549-e82e7bf110d6", // Dog catching frisbee
        "1548199973-03cce0bbc87b", // Running puppies
        "1598133185509-247a66db8f71", // Dog paws
        "1558788353-f76d92427f16", // Trainer and dog
        "159313425303a-a7f45a3b84de", // Puppy portrait
        "1596208013383-a28a16888def", // Sleeping puppy
        "1588943211346-0908a1fb0b01", // Border Collie portrait
        "1512446813927-4a7bd796ebaf", // Tiny dog
        "1568640347023-a616a30bc3bd"  // Puppy looking at a bone
    };

    // 16 Curated High-Quality Cat Unsplash Photo IDs
    private static final String[] CAT_IMAGES = {
        "1514888286974-6c03e2ca1dba", // Orange cat close up
        "1573865526739-10659fec78a5", // White cat
        "1533738363-b7f9aef128ce", // Cat with sunglasses
        "1495360010541-f48722b34f7d", // Sleepy cat
        "1526336024174-e58f5cdd8e13", // Cat playing with butterfly
        "1592194996308-7b43878e84a6", // Playful kitten
        "1533743983669-94fa5c4338ec", // Cat face portrait
        "1519052537078-e6302a4968d4", // Cozy cat sleeping
        "1574158622643-69d34d72650a", // Fluffy cat
        "1513360309081-36f5e878fc11", // Kitten playing with toy
        "1561948955-570b270e7c36", // Tabby cat looking forward
        "1529778873920-4da4926a72c2", // Cute kitten portrait
        "1488015795646-7e22a770d12a", // Cat silhouette
        "1511044568932-338cba0ad803", // Cat licking paw
        "1548247416-ec66f4900b2e", // Cat looking up
        "1535930891776-0c2dfb7fda1a"  // Cat and dog sleeping together
    };

    // 20 Curated Premium Pet Snacks & Food Unsplash Photo IDs
    private static final String[] FOOD_IMAGES = {
        "1608454509000-195a7b17267c", // Pet biscuits
        "1548767797-d8c844163c4c", // Healthy organic dog treats
        "1568640347023-a616a30bc3bd", // Bone-shaped pet treats
        "1628009368231-7bb7cfcb0def", // Ceramic bowl with pet food
        "1596492784531-6e6eb5ea9993", // Raw organic dry food
        "1601758228041-f3b2795255f1", // Treat cookies
        "1583337130417-3346a1be7dee", // Dog treat selection
        "1589924691995-400dc9ecc119", // Green pet bowl food
        "1545249390-6bdfa286032f", // Bone snacks
        "1581888227599-779811939961", // Hand feeding dog treats
        "1505628346881-b72b27e84530", // Dog bowl with kibble
        "1615678815958-5910c6811c25", // Heart-shaped treats
        "1541599540903-216a46ca1df0", // Dog food portrait close up
        "1585672841961-d701dfaa5b8b", // Premium pet treats jars
        "1632384218671-125027588365", // Pet treats closeup
        "1576201836107-df0844fdf5d6", // Dog crunching biscuit
        "1609167907000-dc21b1408f73", // Premium dry food close-up
        "1554693136-702673322026", // Cat dry food bowl
        "1608096299210-db796e678a5b", // Stack of dog biscuits
        "1625316708539-18c30c24a64d"  // Organic treats close up
    };

    /**
     * Resolve the best image source URL for a given pet snack.
     * Returns local file path if physically uploaded on the server, otherwise fallback
     * to a deterministic high-quality Unsplash pet/snack photo based on the snackId hashing and session seed.
     */
    public static String getSnackImage(HttpServletRequest request, Snack snack) {
        String filename = snack.getFilename();
        
        // If the filename is an absolute URL, return it directly
        if (filename != null && (filename.startsWith("http://") || filename.startsWith("https://"))) {
            return filename;
        }
        
        // 1. Check if a real custom file was uploaded and physically exists on the disk
        if (filename != null && !filename.trim().isEmpty() && !filename.startsWith("mock_") && !filename.equals("placeholder.jpg")) {
            String realPath = request.getServletContext().getRealPath("/resources/images/" + filename);
            if (realPath != null && new File(realPath).exists()) {
                return request.getContextPath() + "/resources/images/" + filename;
            }
        }

        // 2. Generate dynamic deterministic or session-shuffled Unsplash image
        String id = snack.getSnackId();
        String category = snack.getCategory();
        int hash = Math.abs(id == null ? 0 : id.hashCode());

        // Retrieve or generate a session-based random seed to allow shuffling on session changes/refreshes,
        // but keeping it consistent across navigation pages (list, detail, cart) in the same session.
        int sessionOffset = 0;
        try {
            HttpSession session = request.getSession(true);
            if (session != null) {
                Integer seed = (Integer) session.getAttribute("petSnackImageSeed");
                if (seed == null) {
                    seed = new Random().nextInt(100);
                    session.setAttribute("petSnackImageSeed", seed);
                }
                sessionOffset = seed;
            }
        } catch (Exception e) {
            // Safe fallback
        }

        // A query parameter force refresh option
        String forceRefresh = request.getParameter("refreshImages");
        if ("true".equals(forceRefresh)) {
            try {
                HttpSession session = request.getSession(false);
                if (session != null) {
                    int newSeed = new Random().nextInt(100);
                    session.setAttribute("petSnackImageSeed", newSeed);
                    sessionOffset = newSeed;
                }
            } catch (Exception e) {
                // Safe fallback
            }
        }

        int index = hash + sessionOffset;

        String imgId;
        // Diverse distribution based on category
        if ("동결건조".equals(category)) {
            imgId = FOOD_IMAGES[index % FOOD_IMAGES.length];
        } else if ("덴탈껌".equals(category) || "수제껌".equals(category)) {
            imgId = DOG_IMAGES[index % DOG_IMAGES.length];
        } else if ("베이커리".equals(category)) {
            imgId = FOOD_IMAGES[(index + 3) % FOOD_IMAGES.length];
        } else if ("건조간식".equals(category)) {
            imgId = FOOD_IMAGES[(index + 7) % FOOD_IMAGES.length];
        } else if ("자연식".equals(category)) {
            imgId = FOOD_IMAGES[(index + 11) % FOOD_IMAGES.length];
        } else {
            // Default: Alternate between Cats and Dogs
            if (index % 2 == 0) {
                imgId = CAT_IMAGES[(index / 2) % CAT_IMAGES.length];
            } else {
                imgId = DOG_IMAGES[(index / 2) % DOG_IMAGES.length];
            }
        }

        return "https://images.unsplash.com/photo-" + imgId + "?w=600&auto=format&fit=crop&q=80";
    }
}
