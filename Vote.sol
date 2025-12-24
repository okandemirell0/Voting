// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract oyVer{
    struct Aday{
        uint256 aday_id;
        string isim;
        uint256 oySayisi;
    }
        mapping (address => bool) public oyKullandiMi;

    Aday[] public adayListesi;
    address public owner;
    bool public SecimAktifMi;

    event OyKullanildi(address indexed secmen , uint256 aday_id);

    constructor() {
        owner = msg.sender;
        SecimAktifMi = true;
    }

modifier onlyOwner() {
    require(msg.sender == owner);
    _;
}

function adayEkle(string memory _isim) public onlyOwner{
    adayListesi.push(Aday(adayListesi.length , _isim , 0));
}

function OyVer(uint256 _aday_id) public {
    require(SecimAktifMi == true , "Secim kapandi");
    require(oyKullandiMi[msg.sender] == false , "Oy kullanilmis.");
    require(_aday_id < adayListesi.length, "Gecersiz aday ID'si girdiniz.");
    adayListesi[_aday_id].oySayisi++;
    oyKullandiMi[msg.sender] = true;
    emit OyKullanildi(msg.sender, _aday_id);
}

function SecimBiter() public onlyOwner{
    SecimAktifMi = false;
}

function adaySayisi() public view returns (uint256) {
    return adayListesi.length;
}


























}
