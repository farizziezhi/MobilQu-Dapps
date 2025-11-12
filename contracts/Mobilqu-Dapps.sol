// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract MyCarsMobil {
    // Properti di
    string public namaMobil;
    string public warnaMobil;
    uint public tahunPembuatan;
    address public pemilikMobil;

    constructor(string memory _namaMobil, string memory _warnaMobil, uint _tahunPembuatan) {
        namaMobil = _namaMobil;
        warnaMobil = _warnaMobil;
        tahunPembuatan = _tahunPembuatan;
        pemilikMobil = msg.sender;
    }

    // Modifier untuk membatasi akses
    modifier onlyOwner() {
        require(msg.sender == pemilikMobil, "Hanya pemilik yang bisa mengakses");
        _;
    }

    // Fungsi view (tidak tercatat di Etherscan)
    function getStnk() public view returns (string memory, string memory, uint, address) {
        return (namaMobil, warnaMobil, tahunPembuatan, pemilikMobil);
    }

    // Fungsi write (akan tercatat di Etherscan sebagai transaksi)
    function updateWarnaMobil(string memory _warnaBaru) public onlyOwner {
        warnaMobil = _warnaBaru;
    }

    // Fungsi aksi mobil (hanya mengembalikan string)
    function maju() public pure returns (string memory) {
        return "Mobil sedang maju";
    }

    function mundur() public pure returns (string memory) {
        return "Mobil sedang mundur ";
    }

    function belokKiri() public pure returns (string memory) {
        return "Mobil berbelok ke kiri";
    }

    function belokKanan() public pure returns (string memory) {
        return "Mobil berbelok ke kanan ";
    }
}
