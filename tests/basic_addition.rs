use apks_lab1::add;

#[test]
#[allow(non_snake_case)]
fn BasicAddition() {
    assert_eq!(add(2, 3), 5);
    assert_eq!(add(-1, 1), 0);
}
