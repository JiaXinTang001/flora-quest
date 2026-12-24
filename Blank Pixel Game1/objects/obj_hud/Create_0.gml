// FIX: this object is persistent. If a copy already exists (e.g. returning to
// starting_point), destroy this new duplicate so only one ever exists.
if (instance_number(object_index) > 1) {
    instance_destroy();
    exit;
}

// Smoothed visual fill value (lerps toward true EXP)
display_exp = 0;

// Bar dimensions and screen position
bar_x = 24;
bar_y = 24;
bar_w = 210;
bar_h = 18;

// Journal / Herbarium state
journal_page = 0; // 0 = Spring, 1 = Summer, 2 = Autumn, 3 = Winter
journal_selected_idx = 0; // 0 to 3 selected plant on left page
book_sprites = [Sprite_Book_first, Sprite_Book_second2, Sprite_Book_third, Sprite_Book_fourth];

// Botanical Herbarium catalog with authentic real-world ethnobotanical & medicinal data
catalog_spring = [
    {
        id: "spring_01",
        name: "Common Daisy",
        latin: "Bellis perennis",
        general_use: "Edible fresh in salads and brewed into delicate floral teas.",
        hidden_use: "Traditional European poultice ('Bruisewort') for bruises and wounds; its extracts calm inflammation in lab tests.",
        fact: "Composite flower structure. Ray florets open at dawn and close at dusk."
    },
    {
        id: "spring_02",
        name: "Primrose",
        latin: "Primula vulgaris",
        general_use: "Blossoms garnish spring dishes and are fermented into herbal wine.",
        hidden_use: "Rhizomes contain cyclamen-type saponins historically used as an expectorant for lung ailments.",
        fact: "Earliest spring flower. Displays heterostyly (pin & thrum forms) to ensure cross-pollination."
    },
    {
        id: "spring_03",
        name: "Wood Anemone",
        latin: "Anemone nemorosa",
        general_use: "Iconic bio-indicator of ancient undisturbed forests; early nectar source for wild bees.",
        hidden_use: "Contains protoanemonin; dried preparations were applied externally as counter-irritant for gout.",
        fact: "'Windflower' ephemeral that blooms before the forest tree canopy closes."
    },
    {
        id: "spring_04",
        name: "Ginkgo Biloba",
        latin: "Ginkgo biloba",
        general_use: "Cultivated ornamental shade tree renowned for deep urban pollution tolerance.",
        hidden_use: "Leaves contain ginkgolides and bilobalide. Sold to support memory, but a large trial found it did not prevent dementia.",
        fact: "Living fossil gymnosperm unfurling fan leaves unchanged for 200 million years."
    }
];

catalog_summer = [
    {
        id: "summer_01",
        name: "Ghost Plant",
        latin: "Monotropa uniflora",
        general_use: "Striking rare woodland myco-heterotroph that thrives in deep shade without chlorophyll.",
        hidden_use: "Historically brewed as 'Fit Root' nervine tincture to calm severe acute spasms and nerve pain.",
        fact: "Parasitic flowering plant drawing all energy directly from fungal networks connected to tree roots."
    },
    {
        id: "summer_02",
        name: "Lavender",
        latin: "Lavandula angustifolia",
        general_use: "Aromatic flavoring for teas, honeys, and soothing sleep aromatherapy.",
        hidden_use: "Its oil is mostly linalool and linalyl acetate. Studies suggest it may ease anxiety; how it works is still being researched.",
        fact: "Fragrant Mediterranean evergreen shrub rich in essential oils and pollinator attraction."
    },
    {
        id: "summer_03",
        name: "Marigold",
        latin: "Tagetes patula",
        general_use: "Companion plant in organic agriculture; petals fed to poultry to enhance natural yolk color.",
        hidden_use: "Roots release alpha-terthienyl, which can kill root-knot nematodes. Works best when grown in the soil before vegetables.",
        fact: "Vibrant composite blooms producing natural pyrethrum insect deterrents."
    },
    {
        id: "summer_04",
        name: "Sunflower",
        latin: "Helianthus annuus",
        general_use: "Edible nutrient-dense seeds and culinary vegetable oil production.",
        hidden_use: "Used in phytoremediation: floating sunflowers took radioactive metals from ponds near Chernobyl. Far less useful in soil.",
        fact: "Displays heliotropism in youth, actively tracking the arc of the summer sun across the sky."
    }
];

catalog_autumn = [
    {
        id: "autumn_01",
        name: "Fly Agaric",
        latin: "Amanita muscaria",
        general_use: "Iconic forest toadstool forming beneficial mycorrhizal networks with birch and pine.",
        hidden_use: "Contains muscimol. Historically mixed with milk to kill flies, though a test in 1784 could not make it work.",
        fact: "Iconic crimson-capped fungus with white veil remnants, steeped in Siberian shamanic folklore."
    },
    {
        id: "autumn_02",
        name: "Ghost Orchid",
        latin: "Dendrophylax lindenii",
        general_use: "Rare protected swamp epiphyte pollinated exclusively by the giant sphinx moth.",
        hidden_use: "Completely leafless; photosynthetic velamen roots absorb humidity and canopy atmospheric nutrients.",
        fact: "Ghostly white blossom suspended in mid-air, resembling a floating white frog."
    },
    {
        id: "autumn_03",
        name: "Witch Hazel",
        latin: "Hamamelis virginiana",
        general_use: "Fragrant winter-blooming garden shrub bearing spider-like golden ribbons.",
        hidden_use: "Bark is rich in astringent tannins that tighten the skin; a traditional remedy for minor skin irritation.",
        fact: "Blooms in late autumn as leaves drop, ejecting ripe seed capsules up to 30 feet away."
    },
    {
        id: "autumn_04",
        name: "Goldenrod",
        latin: "Solidago",
        general_use: "Vital late nectar source for migrating Monarch butterflies; its pollen feeds autumn bees.",
        hidden_use: "Historically brewed as a diuretic tea to dissolve kidney stones and relieve urinary tract inflammation.",
        fact: "Often mistakenly blamed for seasonal allergies; its heavy pollen is carried solely by insects."
    }
];

catalog_winter = [
    {
        id: "winter_01",
        name: "Holly Bush",
        latin: "Ilex aquifolium",
        general_use: "Traditional winter evergreen greenery; scarlet berries provide essential winter bird forage.",
        hidden_use: "Inner bark boiled into sticky 'birdlime' adhesive; leaves contain caffeine-like xanthine fever tonics.",
        fact: "Dioecious evergreen with prickly lower leaves that smooth out higher up the canopy."
    },
    {
        id: "winter_02",
        name: "St. John's Wort",
        latin: "Hypericum perforatum",
        general_use: "Herbal tea plant; flowers infused in olive oil to create a vibrant ruby-red topical wound salve.",
        hidden_use: "Contains hypericin and hyperforin, studied for mild depression with mixed results. It clashes with many medicines.",
        fact: "Translucent dots on petals are glandular storage vesicles containing concentrated essential resin."
    },
    {
        id: "winter_03",
        name: "Chaga Fungus",
        latin: "Inonotus obliquus",
        general_use: "Charcoal-like birch parasitic conk brewed into an earthy vanilla-scented herbal tonic.",
        hidden_use: "Contains antioxidants and betulinic acid gathered from birch. Its health benefits in people are not proven.",
        fact: "Sterile mycelial conk surviving arctic temperatures by drawing and concentrating birch host sap."
    },
    {
        id: "winter_04",
        name: "Snowdrops",
        latin: "Galanthus nivalis",
        general_use: "First late-winter bloom, piercing through frozen ground to signal the coming thaw.",
        hidden_use: "Source of galantamine, a medicine that can ease the symptoms of Alzheimer's disease. It is not a cure.",
        fact: "Produces specialized antifreeze proteins in sap, preventing ice crystals from rupturing cell walls."
    }
];

catalogs = [catalog_spring, catalog_summer, catalog_autumn, catalog_winter];

// -------------------------------------------------------------
// Atmospheric Season Weather Particles
// -------------------------------------------------------------
particle_count = 50;
weather_particles = array_create(particle_count);

for (var i = 0; i < particle_count; i++) {
    weather_particles[i] = {
        x: random(1280),
        y: random(720),
        spd: 0.8 + random(1.6),
        size: 2 + random(3),
        alpha: 0.3 + random(0.5),
        sway_offset: random(360),
        sway_spd: 0.02 + random(0.04),
        rot: random(360),          // NEW: rotation for petals / leaves
        rot_spd: random_range(-3, 3),
        col_idx: irandom(2)        // NEW: leaf colour variant
    };
}

// Botanical Compass state
compass_angle = 0;

// Season Announcement Banner
season_banner_timer = 0;
season_banner_text = "";
// NEW: full-screen map toggle ([M])
map_open = false;

// NEW: journal animation state (see Draw GUI)
jr_was_open = false;
jr_open_t = 0;
jr_write_t = 0;
jr_flip_t = -1;
jr_last_page = 0;
jr_last_entry = "";
global.journal_anim_busy = false;
global.journal_anim_skip = false;
