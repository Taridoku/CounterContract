use crate::{test::utils, Counter};

#[test]
unconstrained fn test_increment_public(){
    let (env, counter_address, user) = utils::setup_counter(0);
    let counter = Counter::at(counter_address);
    
    let increment_call_pub = counter.increment_pub();
    let pub_counter_getter = counter.get_pub_counter(user);

    let counter_before = env.view_public(pub_counter_getter);

    assert(counter_before == 0, "Counter should be initialized to 0");

    env.call_public(user, increment_call_pub);

    let counter_after = env.view_public(pub_counter_getter);

    assert(counter_after == counter_before + 1, "Counter should have been incremented by 1");
}