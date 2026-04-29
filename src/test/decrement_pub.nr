use crate::{test::utils, Counter};

#[test]
unconstrained fn test_decrement_public(){
    let (env, counter_address, user) = utils::setup_counter(0);
    let counter = Counter::at(counter_address);

    let pub_counter_getter =counter.get_pub_counter(user);
    let decrement_call_pub = counter.decrement_pub();
    let increment_call_pub = counter.increment_pub();

    env.call_public(user, increment_call_pub);

    let counter_before = env.view_public(pub_counter_getter);
    assert(counter_before == 1, "Counter should be initialized to 1");

    env.call_public(user, decrement_call_pub);
    let counter_after = env.view_public(pub_counter_getter);
    assert(counter_after == counter_before - 1, "Counter should have been decremented by 1");
}

#[test(should_fail_with = "Counter value is zero")]
unconstrained fn test_decrement_zero_public_revert(){
    let (env, counter_address, user) = utils::setup_counter(0);
    let counter = Counter::at(counter_address);

    let pub_counter_getter = counter.get_pub_counter(user);
    let decrement_call_pub = counter.decrement_pub();

    let counter_before = env.view_public(pub_counter_getter);
    assert(counter_before == 0, "Counter should be initialized to 0");

    env.call_public(user, decrement_call_pub);
}