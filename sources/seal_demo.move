module seal_demo::seal_demo;

public struct Commitment has key, store {
    id: object::UID,
    data: vector<u8>,
}

public fun simple_verify(_commitment: &vector<u8>, proof: &vector<u8>): bool {
    proof == vector[1]
}

public fun verify_and_store(commitment_data: vector<u8>, proof: vector<u8>, ctx: &mut TxContext) {
    let is_valid = simple_verify(&commitment_data, &proof);
    assert!(is_valid, 1);

    let commitment = Commitment {
        id: object::new(ctx),
        data: commitment_data,
    };
    transfer::transfer(commitment, @0x0);
}