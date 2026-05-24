import 'models.dart';

final Workout initialWorkout = Workout(
  id: 'w1',
  title: 'Week 1: Lower Body Power',
  subtitle: 'Legs & Core • Strength',
  weekDay: 'Week 1 • Day 3',
  durationMinutes: 45,
  exercisesCount: 6,
  caloriesBurned: 315,
  gymImage: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=700',
  trainerName: 'Coach Marcus Vance',
  trainerAvatar: 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?q=80&w=150',
  exercises: [
    Exercise(
      id: 'e1', name: 'Banded Front Squat', muscleGroup: 'Quads & Glutes',
      imageUrl: 'https://images.unsplash.com/photo-1574680096145-d05b474e2155?q=80&w=300',
      setsCount: 3, repsCount: 15, weight: 65,
      setsData: [SetData(reps: 15, weight: 65), SetData(reps: 15, weight: 65), SetData(reps: 12, weight: 70)],
    ),
    Exercise(
      id: 'e2', name: 'Romanian Deadlifts', muscleGroup: 'Hamstrings & Lower Back',
      imageUrl: 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=300',
      setsCount: 4, repsCount: 10, weight: 80,
      setsData: [SetData(reps: 10, weight: 80), SetData(reps: 10, weight: 80), SetData(reps: 8, weight: 85), SetData(reps: 8, weight: 85)],
    ),
    Exercise(
      id: 'e3', name: 'Walking Lunges', muscleGroup: 'Quads & Hip Flexors',
      imageUrl: 'https://images.unsplash.com/photo-1526506118085-60ce8714f8c5?q=80&w=300',
      setsCount: 3, repsCount: 12, weight: 0,
      setsData: [SetData(reps: 12, weight: 0), SetData(reps: 12, weight: 0), SetData(reps: 10, weight: 0)],
    ),
    Exercise(
      id: 'e4', name: 'Calf Raises (Smith)', muscleGroup: 'Calves',
      imageUrl: 'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?q=80&w=300',
      setsCount: 4, repsCount: 20, weight: 40,
      setsData: [SetData(reps: 20, weight: 40), SetData(reps: 20, weight: 40), SetData(reps: 18, weight: 45), SetData(reps: 15, weight: 45)],
    ),
    Exercise(
      id: 'e5', name: 'Leg Press Machine', muscleGroup: 'Full Legs',
      imageUrl: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=300',
      setsCount: 3, repsCount: 15, weight: 120,
      setsData: [SetData(reps: 15, weight: 120), SetData(reps: 15, weight: 120), SetData(reps: 12, weight: 130)],
    ),
    Exercise(
      id: 'e6', name: 'Plank Core Hold', muscleGroup: 'Core & Abs',
      imageUrl: 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=300',
      setsCount: 3, repsCount: 1, weight: 0,
      setsData: [SetData(reps: 1, weight: 0), SetData(reps: 1, weight: 0), SetData(reps: 1, weight: 0)],
    ),
  ],
);

final List<FoodItem> initialFoodItems = [
  FoodItem(id: 'f1', name: 'Overnight Protein Oats', calories: 420, protein: 32, carbs: 48, fats: 8, category: 'Breakfast', time: '07:30'),
  FoodItem(id: 'f2', name: 'Grilled Chicken & Quinoa Bowl', calories: 580, protein: 52, carbs: 38, fats: 14, category: 'Lunch', time: '12:15'),
  FoodItem(id: 'f3', name: 'ISO-Pump Protein Bar', calories: 210, protein: 24, carbs: 12, fats: 6, category: 'Snacks', time: '15:00'),
  FoodItem(id: 'f4', name: 'Wild Salmon Fillet & Asparagus', calories: 480, protein: 46, carbs: 8, fats: 22, category: 'Dinner', time: '19:30'),
  FoodItem(id: 'f5', name: 'Greek Yogurt + Blueberries', calories: 180, protein: 18, carbs: 22, fats: 2, category: 'Snacks', time: '16:00'),
];

final List<Recipe> initialRecipes = [
  Recipe(
    id: 'r1', title: 'High-Protein Salmon Power Bowl', calories: 620, protein: 52, carbs: 45, fats: 18,
    prepTime: '25 min', rating: 4.9, difficulty: 'Easy',
    image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=400',
    ingredients: ['200g Wild Atlantic Salmon', '1 cup Brown Quinoa', '100g Edamame beans', 'Avocado slices', 'Lime & ginger dressing', 'Sesame seeds'],
    steps: ['Preheat grill to 220°C. Season salmon with sea salt & pepper.', 'Cook quinoa according to package directions — fluff with fork.', 'Grill salmon 4–5 min each side until internal temp hits 65°C.', 'Assemble bowl: quinoa base, salmon, edamame, avocado.', 'Drizzle lime-ginger dressing, top with sesame seeds.'],
  ),
  Recipe(
    id: 'r2', title: 'Anabolic Beef & Sweet Potato Stir', calories: 710, protein: 58, carbs: 62, fats: 12,
    prepTime: '35 min', rating: 4.7, difficulty: 'Medium',
    image: 'https://images.unsplash.com/photo-1547592180-85f173990554?q=80&w=400',
    ingredients: ['250g Lean ground beef', '2 medium sweet potatoes', 'Bell peppers', 'Spinach', 'Garlic & ginger', 'Coconut aminos'],
    steps: ['Dice sweet potatoes, roast at 200°C for 20 min.', 'Brown ground beef in pan over high heat.', 'Add peppers, garlic, ginger — cook 3 min.', 'Fold in roasted sweet potato & spinach.', 'Finish with coconut aminos, serve immediately.'],
  ),
];

final List<Product> initialProducts = [
  Product(
    id: 'p1', name: 'ISO-Pump Premium Whey Protein 2.5kg', category: 'Supplements',
    priceUSD: 59.99, priceCoins: 6000, oldPriceUSD: 74.99,
    image: 'https://images.unsplash.com/photo-1593095948071-474c5cc2989d?q=80&w=300',
    description: 'Ultra-pure cold-filtered whey isolate with 27g protein per serving. Zero lactose. NSF certified batch testing.',
    rating: 4.9, discountBadge: 'SAVE 20%',
  ),
  Product(
    id: 'p2', name: 'Elite Heavy-Duty Lifting Straps', category: 'Merch',
    priceUSD: 19.99, priceCoins: 2000, oldPriceUSD: 24.99,
    image: 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=300',
    description: 'Reinforced cotton-nylon composite straps with padded wrist guard. Rated to 400kg pull loads.',
    rating: 4.8,
  ),
  Product(
    id: 'p3', name: 'PUMP Amino Force EAA Complex', category: 'Supplements',
    priceUSD: 39.99, priceCoins: 3800,
    image: 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?q=80&w=300',
    description: 'Complete essential amino acid matrix with 9 EAAs including leucine-spiked BCAAs for peak muscle protein synthesis.',
    rating: 4.7,
  ),
  Product(
    id: 'p4', name: '12-Week Hypertrophy Blueprint Program', category: 'Programs',
    priceUSD: 89.00, priceCoins: 9000,
    image: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=300',
    description: 'Coach Marcus Vance\'s complete 12-week muscle building protocol. Periodized training, nutrition templates, and video demos.',
    rating: 5.0,
  ),
  Product(
    id: 'p5', name: '1-on-1 Personal Training Session (60 min)', category: 'PT Sessions',
    priceUSD: 75.00, priceCoins: 7500,
    image: 'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?q=80&w=300',
    description: 'One private coaching session with a certified CSCS trainer. Biomechanics analysis, program review, and goal-setting included.',
    rating: 4.9,
  ),
  Product(
    id: 'p6', name: 'Pump Platform Compression Hoodie', category: 'Merch',
    priceUSD: 54.99, priceCoins: 5500,
    image: 'https://images.unsplash.com/photo-1544025162-d76694265947?q=80&w=300',
    description: 'Ultra-premium technical hoodie with moisture-wicking 4-way stretch fabric. Embroidered Pump Platform logo on chest.',
    rating: 4.6,
  ),
];

final List<Reward> initialRewards = [
  Reward(id: 'rw1', title: 'Complimentary Grass-Fed Protein Shake', description: 'Redeem for a fresh, post-workout signature shake at our health bar counters. Choose from 8 flavors.', coinCost: 650, expiryDays: 7, badge: 'Most Redeemed', category: 'shake'),
  Reward(id: 'rw2', title: 'Free 1-Week Dynamic Gym VIP Access', description: 'Invite your training partner to lift on our premium platform for a full week. No joining fee required.', coinCost: 1500, expiryDays: 14, badge: 'Social Reward', category: 'pass'),
  Reward(id: 'rw3', title: '\$20 Off Store Supplements & Nutrition', description: 'Instant high-value voucher applicable towards any raw protein powders or branded gym supplements.', coinCost: 1800, expiryDays: 30, badge: 'Value Promo', category: 'discount'),
  Reward(id: 'rw4', title: '1-on-1 Elite Biomechanics & Posture Review', description: 'Spend 45 minutes with a master coach auditing your squat posture and deadlift mechanics on the lifting floor.', coinCost: 3500, expiryDays: 14, badge: 'Expert Coach', category: 'session'),
];

final List<Trainer> initialTrainers = [
  Trainer(
    id: 't1', name: 'Coach Marcus Vance', specialty: 'Strength & Hypertrophy', experienceYears: 12, rating: 4.97, reviewsCount: 284,
    avatar: 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?q=80&w=150',
    bio: 'Marcus Vance is a CSCS-certified strength and conditioning specialist with 12+ years of elite coaching experience. Former national-level powerlifter turned biomechanics performance coach, Marcus has trained 400+ athletes across competitive sports, bodybuilding, and functional fitness. His data-driven approach combines periodized programming with advanced movement quality auditing.',
    certificates: ['NSCA-CSCS Certified', 'Precision Nutrition Level 2', 'FMS Level 2 Movement Specialist', 'USAW Olympic Weightlifting Coach'],
    transformationPhoto: 'https://images.unsplash.com/photo-1517838277536-f5f99be501cd?q=80&w=300',
    availableTimes: ['Mon 06:00 AM', 'Mon 07:30 AM', 'Wed 12:00 PM', 'Thu 05:00 PM', 'Fri 06:30 AM', 'Sat 09:00 AM'],
    pricePerSessionUSD: 75.00,
  ),
];

final List<Challenge> initialChallenges = [
  Challenge(id: 'ch1', title: 'Summer Shred: 30-Day Fat Burn Protocol', description: 'Complete 20 sessions in 30 days. Log all meals. Earn a leaderboard badge.', coinReward: 2500, progressPercent: 0.63, type: 'workout', timeLeft: '12 days left'),
  Challenge(id: 'ch2', title: '7-Day Protein Target Streak', description: 'Hit your daily 160g protein goal for 7 consecutive days using the nutrition journal.', coinReward: 800, progressPercent: 0.71, type: 'nutrition', timeLeft: '2 days left'),
  Challenge(id: 'ch3', title: 'Refer a Gym Partner Challenge', description: 'Invite 3 friends to join the platform via your personal referral link to unlock the social badge.', coinReward: 1200, progressPercent: 0.33, type: 'social', timeLeft: '30 days left'),
  Challenge(id: 'ch4', title: 'Iron Warrior: 21-Day Streak', description: 'Train at least 5 days per week for 3 consecutive weeks without breaking your streak.', coinReward: 3000, progressPercent: 0.43, type: 'streak', timeLeft: '18 days left'),
];
