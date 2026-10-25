// Smoothed visual fill value (lerps toward true EXP)
display_exp = 0;

// Bar dimensions and screen position
bar_x = 24;
bar_y = 24;
bar_w = 210;
bar_h = 18;

// Journal / Herbarium state
journal_page = 0; // 0 = Spring, 1 = Summer, 2 = Autumn, 3 = Winter
book_sprites = [Sprite_Book_first, Sprite_Book_second2, Sprite_Book_third, Sprite_Book_fourth];

// Botanical Herbarium catalog
catalog_spring = [
    { id: "spring_01", name: "Common Daisy", latin: "Bellis perennis", fact: "Composite flower structure. Petals open at dawn and close at dusk." },
    { id: "spring_02", name: "Primrose", latin: "Primula vulgaris", fact: "Earliest spring flower. Displays heterostyly (pin & thrum forms) for pollination." },
    { id: "spring_03", name: "Wood Anemone", latin: "Anemone nemorosa", fact: "'Windflowers'. Ancient ephemerals blooming before tree canopies close." },
    { id: "spring_04", name: "Ginkgo Biloba", latin: "Ginkgo biloba", fact: "Living fossil gymnosperm unfurling fan leaves in early spring." }
];

catalog_summer = [
    { id: "summer_01", name: "Ghost Plant", latin: "Monotropa uniflora", fact: "Non-photosynthetic flowering plant drawing nutrients from fungal networks." },
    { id: "summer_02", name: "Lavender", latin: "Lavandula angustifolia", fact: "Fragrant Mediterranean aromatic shrub rich in essential oils." },
    { id: "summer_03", name: "Marigold", latin: "Tagetes patula", fact: "Vibrant summer blooms producing natural pyrethrum insect deterrent." },
    { id: "summer_04", name: "Sunflower", latin: "Helianthus annuus", fact: "Displays heliotropism in youth, tracking the arc of the summer sun." }
];

catalog_autumn = [
    { id: "autumn_01", name: "Fly Agaric", latin: "Amanita muscaria", fact: "Iconic red-capped fungus forming mycorrhizal networks with birch roots." },
    { id: "autumn_02", name: "Ghost Orchid", latin: "Dendrophylax lindenii", fact: "Rare leafless epiphyte photosynthesizing solely through green roots." },
    { id: "autumn_03", name: "Witch Hazel", latin: "Hamamelis virginiana", fact: "Blooms late autumn with golden spider-like petals as leaves fall." },
    { id: "autumn_04", name: "Goldenrod", latin: "Solidago", fact: "Vital late autumn nectar lifeline for migrating Monarch butterflies." }
];

catalog_winter = [
    { id: "winter_01", name: "Holly Bush", latin: "Ilex aquifolium", fact: "Evergreen shrub bearing scarlet berries providing crucial winter forage." },
    { id: "winter_02", name: "St. John's Wort", latin: "Hypericum perforatum", fact: "Frost-hardy herb whose translucent leaf dots contain hypericin oil." },
    { id: "winter_03", name: "Chaga Fungus", latin: "Inonotus obliquus", fact: "Parasitic charcoal conk growing on frozen winter birch trees." },
    { id: "winter_04", name: "Snowdrops", latin: "Galanthus nivalis", fact: "Contains natural antifreeze proteins allowing blooms to pierce snow." }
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
        sway_spd: 0.02 + random(0.04)
    };
}

// Botanical Compass state
compass_angle = 0;

// Season Announcement Banner
season_banner_timer = 0;
season_banner_text = "";