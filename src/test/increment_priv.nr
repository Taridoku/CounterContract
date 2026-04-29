use crate::{test::utils, Counter};

#[test]
unconstrained fn test_increment_priv(){
    let (env, counter_address, user) = utils::setup_counter(0);
    let counter = Counter::at(counter_address);

    let priv_getter = counter.get_priv_counter(user);
    let increment_call_priv = counter.increment_priv();

    let counter_before = env.execute_utility(priv_getter);

    assert(counter_before == 0, "Counter should be initialized to 0");

    env.call_private(user, increment_call_priv);
    let counter_after = env.execute_utility(priv_getter);
    
    assert(counter_after == counter_before + 1, "Counter should have been incremented by 1");
}