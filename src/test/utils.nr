use crate::Counter;
use aztec::{
    test::helpers::test_environment::TestEnvironment,
    protocol::address::AztecAddress
};

pub unconstrained fn deploy_counter_contract(headstart: u128) -> (TestEnvironment, AztecAddress) {
    let mut env = TestEnvironment::new();
    let owner = env.create_contract_account();

    let init_call_interface = Counter::interface().init_public(headstart, owner);
    let counter_address = env.deploy("Counter").with_public_initializer(owner, init_call_interface);
    (env, counter_address)
}  

pub unconstrained fn setup_counter(headstart: u128) -> (TestEnvironment, AztecAddress, AztecAddress) {
    let (mut env, counter_address) = deploy_counter_contract(headstart);
    let user = env.create_light_account();

    (env, counter_address, user)
}
