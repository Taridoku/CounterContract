use aztec::{macros::aztec};
mod test;

#[aztec]
contract Counter {
    // import needed for the contract 
    use aztec::{
        macros::{storage::storage, functions::{initializer, external, view}},
        messages::message_delivery::MessageDelivery,
        protocol::address::AztecAddress,
        state_vars::{Map, PublicMutable, PrivateMutable, Owned},
    };
    
    use uint_note::UintNote;
    use aztec::history::note;

    // counter storage variable that we want to be private 
    #[storage]

    struct Storage <Context> {
        pub_counters: Map<AztecAddress, PublicMutable<u128, Context>, Context>,
        priv_counters: Owned<PrivateMutable<UintNote, Context>, Context>
    }

    // initialize the state with a constructor. Say the deploy can have a starting value.
    #[initializer]
    #[external("public")]
    
    fn init_public(headstart: u128, owner: AztecAddress) {
        self.storage.pub_counters.at(owner).write(headstart);
    }

    // functions to increment the counter; getter function to read the counter value. The counter should also be decrementable

    // public functions

    #[external("public")]
    fn increment_pub(){
        let curr_value = self.storage.pub_counters.at(self.msg_sender()).read();
        self.storage.pub_counters.at(self.msg_sender()).write(curr_value + 1);
    }

    #[external("public")]   
    fn decrement_pub(){
        let curr_value = self.storage.pub_counters.at(self.msg_sender()).read();
        assert(curr_value > 0, "Counter value is zero");
        self.storage.pub_counters.at(self.msg_sender()).write(curr_value - 1);
    }    

    //private functions
    
    #[external("private")]
    fn increment_priv(){
        self.storage.priv_counters.at(self.msg_sender()).initialize_or_replace(|option_note|{
            let note_value = option_note.unwrap_or(UintNote{value: 0}).value + 1;
            UintNote{value: note_value}
        }).deliver(MessageDelivery.ONCHAIN_UNCONSTRAINED);
    }

    #[external("private")]
    fn decrement_priv(){
        self.storage.priv_counters.at(self.msg_sender()).initialize_or_replace(|option_note|{
            let note_value = option_note.unwrap_or(UintNote{value: 0}).value;
            assert(note_value > 0, "Counter value is zero");
            UintNote{value: note_value - 1}
        }).deliver(MessageDelivery.ONCHAIN_UNCONSTRAINED);
    }

    #[external("public")]
    #[view]
    fn get_pub_counter(owner: AztecAddress) -> u128 {
        self.storage.pub_counters.at(owner).read()
    }

    #[external("utility")]
    unconstrained fn get_priv_counter(owner: AztecAddress) -> u128 {
        let counter = self.storage.priv_counters.at(owner);
        if counter.is_initialized() {
            counter.view_note().value
        } else {
            0
        }
    }
}


// Revise 

// - Macros, state variables, note delivery, traits, the || thingy 
