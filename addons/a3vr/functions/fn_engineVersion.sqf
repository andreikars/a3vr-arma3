/*
    Numeric Arma engine version, e.g. 212 for 2.12.150301. A few commands used
    by this addon do not exist on 2.12 (setAngularVelocity, throwables) and
    cannot even appear literally in a function that 2.12 must compile, so those
    call sites compare this value and use an older form below it. An unknown
    productVersion reports 999, i.e. "newest".
*/
private _product = productVersion;
if (_product isEqualType [] && {count _product > 2} &&
    {(_product # 2) isEqualType 0}) exitWith {_product # 2};

999
