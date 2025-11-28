module module_2::hero {
    use std::string::String;
    use sui_system::validator::image_url;
    
     public struct Hero has key, store {
        // TODO: Add the fields for the Hero
        id : UID, 
        name: String,
        image_url: String,
        power: u64,
        
    }

    #[allow(lint(self_transfer))]
    public entry fun create_hero(name: String, image_url: String, power: u64,  ctx: &mut TxContext) {
        let hero = Hero{
            id : object::new(ctx),
            name : name,
            image_url : image_url,
            power : power,
        };
        transfer::transfer(hero, ctx.sender());
    }

    public entry fun transfer_hero(hero: Hero, to: address) {
        transfer::transfer(hero,to);
        // TODO: Transfer the Hero object to the recipient
    }
    
    // ========= GETTER FUNCTIONS =========

    #[test_only]
    public fun hero_name(hero: &Hero): String {
        hero.name
    }

    #[test_only]
    public fun hero_power(hero: &Hero): u64 {
        hero.power
    }
    
    #[test_only]
    public fun hero_image_url(hero: &Hero): String {
        hero.image_url
    }
}
