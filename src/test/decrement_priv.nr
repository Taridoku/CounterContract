use crate::{test::utils, Counter};

#[test]

unconstrained fn test_decrement_private(){
    let (env, counter_address, user) = utils::setup_counter(0);
    let counter = Counter::at(counter_address);

    let increment_call_priv = counter.increment_priv();
    let decrement_call_priv = counter.decrement_priv();
    let priv_counter_getter = counter.get_priv_counter(user);
    
    env.call_private(user, increment_call_priv);
    let counter_before = env.execute_utility(priv_counter_getter);
    assert(counter_before == 1, "Counter should be initialized to 1");

    env.call_private(user, decrement_call_priv);
    let counter_after = env.execute_utility(priv_counter_getter);
    assert(counter_after == counter_before - 1, "Counter should have been decremented by 1");
}

#[test(should_fail_with = "Counter value is zero")]
unconstrained fn test_decrement_zero_revert(){
    let (mut env, counter_address) = utils::deploy_counter_contract(0);
    let user = env.create_light_account();
    let decrement_call_priv = Counter::at(counter_address).decrement_priv();
    let priv_counter_getter = Counter::at(counter_address).get_priv_counter(user);

    let counter_before = env.execute_utility(priv_counter_getter);
    assert(counter_before == 0, "Counter should be initialized to 0");

    env.call_private(user, decrement_call_priv);
}