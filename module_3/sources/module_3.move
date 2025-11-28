module module_3::hero; 
    // ========= IMPORTS =========
    use std::string::String;
    use sui::coin::{Self, Coin};
    use sui::sui::SUI;
    use sui::event;
    use std::debug::print_stack_trace;
    use sui::transfer_policy::TransferPolicyDestroyed;
    
    // ========= STRUCTS =========
    public struct Hero has key, store {
        id: UID,
        name: String,
        image_url: String,
        power: u64,
    }

    public struct ListHero has key, store {
        // TODO: Add the fields for the ListHero
        // 1. The id of the ListHero
        id: UID,
        nft: Hero,
        price: u64,
        seller: address,
        // 2. The nft object
        // 3. The price of the Hero
        // 4. The seller of the Hero
    }

    public struct HeroMetadata has key, store {
        // TODO: Add the fields for the HeroMetadata
        id: UID,
        timestamp: u64,
        // 1. The id of the HeroMetadata
        // 2. The timestamp of the HeroMetadata
    }

    // ========= EVENTS =========

    public struct HeroListed has copy, drop {
        // TODO: Add the fields for the HeroListed

        id: ID,
        price: u64,
        seller: address,
        timestamp: u64,
        // 1. The id of the listing
        // 2. The price of the Hero
        // 3. The seller of the Hero
        // 4. The timestamp of the HeroListed
    }

    public struct HeroBought has copy, drop {
        // TODO: Add the fields for the HeroBought
        id: ID,
        price: u64,
        buyer: address,
        seller: address,
        timestamp: u64,
        // 2. The price of the Hero
        // 3. The buyer of the Hero
        // 4. The seller of the Hero
        // 5. The timestamp of the HeroBought
    }

    // ========= FUNCTIONS =========

    #[allow(lint(self_transfer))]
    public entry fun create_hero(name: String, image_url: String, power: u64,  ctx: &mut TxContext) {
        let hero = Hero {
            id: object::new(ctx),
            name,
            image_url,
            power
        };

        let hero_metadata = HeroMetadata{
            id: object::new(ctx),
            timestamp: ctx.epoch_timestamp_ms(),
        };


        transfer::transfer(hero, ctx.sender());

         transfer::freeze_object(hero_metadata);
        
    }



    public entry fun list_hero(nft: Hero, price: u64, ctx: &mut TxContext) {
        // TODO: Define the ListHero object,
        let list_hero = ListHero {
            seller: ctx.sender(),
            id:object :: new(ctx),
            nft,
            price,
        };

        event::emit(HeroListed{
            id: object::id(&list_hero),
            price,
            seller: ctx.sender(),
            timestamp: ctx.epoch_timestamp_ms(),

        });

        transfer::share_object(list_hero);
        // TODO: Emit the HeroListed event

        // TODO: Share the ListHero object 
        
    }


    public entry fun buy_hero(list_hero: ListHero, coin: Coin<SUI>, ctx: &mut TxContext) {
        // TODO: Deconstruct the ListHero object
        let ListHero{id,nft, price, seller } = list_hero;
        assert!(coin::value(&coin) == price, 0);

        transfer::public_transfer(coin, seller);
        transfer::public_transfer(nft, ctx.sender());
        // TODO: Assert the price of the Hero is equal to the coin amount
        // TODO: Transfer the coin to the seller
        // TODO: Transfer the Hero object to the sender
        event::emit(HeroBought{
            id: id.to_inner(),
            price,
            timestamp: ctx.epoch_timestamp_ms(),
            buyer: ctx.sender(),
            seller,
        });
        id.delete();

        // TODO: Emit the HeroBought event
        // TODO: Destroy the ListHero object
    }

    public entry fun transfer_hero(hero: Hero, to: address) {
        transfer::public_transfer(hero, to);
    }

    // ========= GETTER FUNCTIONS =========
    
    #[test_only]
    public fun hero_name(hero: &Hero): String {
        hero.name
    }

    #[test_only]
    public fun hero_image_url(hero: &Hero): String {
        hero.image_url
    }

    #[test_only]
    public fun hero_power(hero: &Hero): u64 {
        hero.power
    }

    #[test_only]
    public fun hero_id(hero: &Hero): ID {
        object::id(hero)
    }





