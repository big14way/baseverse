// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";

interface IGasback {
    function gasback() external;
}

interface IDungeon {
    function mintToken(address to, uint256 score) external;
}

contract DarkestDungeon is ERC721Enumerable, Ownable, Pausable {
    struct PlayRecord {
        string id;
        uint256 timestamp;
        uint256 totalRounds;
        uint256 totalScore;
    }

    struct RoundTime {
        uint256 startTime;
        uint256 endTime;
        uint256 round;
    }

    struct PlayRecordWithTimes {
        string id;
        PlayRecord record;
        RoundTime[] times;
    }

    IGasback public gasback;
    IDungeon public dungeonToken;

    mapping(address => PlayRecord[]) public playRecords;
    mapping(string => RoundTime[]) public roundTimes;
    mapping(address => uint256) public tokenIdForPlayer;

    uint256 private _nextTokenId;

    event PlayRecordAdded(PlayRecord record, RoundTime[] times, address player);
    event TokensMinted(address player, uint256 amount);

    constructor(
        address initialOwner,
        address _gasback,
        address _dungeonToken
    ) ERC721("DarkestDungeon", "DDNG") Ownable(initialOwner) {
        gasback = IGasback(_gasback);
        dungeonToken = IDungeon(_dungeonToken);
    }

    function addPlayScore(
        PlayRecord memory record,
        RoundTime[] memory times,
        address player
    ) external whenNotPaused {
        playRecords[player].push(record);

        for (uint256 i = 0; i < times.length; i++) {
            roundTimes[record.id].push(times[i]);
        }

        if (tokenIdForPlayer[player] == 0) {
            uint256 tokenId = _nextTokenId++;
            _safeMint(player, tokenId);
            tokenIdForPlayer[player] = tokenId;
        }

        dungeonToken.mintToken(player, record.totalScore);

        emit PlayRecordAdded(record, times, player);
        emit TokensMinted(player, record.totalScore);
    }

    function getPlayRecords(address player)
        external
        view
        returns (PlayRecordWithTimes[] memory)
    {
        PlayRecord[] memory records = playRecords[player];
        PlayRecordWithTimes[] memory result = new PlayRecordWithTimes[](
            records.length
        );

        for (uint256 i = 0; i < records.length; i++) {
            result[i] = PlayRecordWithTimes({
                id: records[i].id,
                record: records[i],
                times: roundTimes[records[i].id]
            });
        }

        return result;
    }

    function burn(uint256 tokenId) external {
        require(
            ownerOf(tokenId) == msg.sender,
            "Only token owner can burn"
        );
        _burn(tokenId);
    }

    function pause() external onlyOwner {
        _pause();
    }

    function unpause() external onlyOwner {
        _unpause();
    }

    function tokenURI(uint256 tokenId)
        public
        view
        override
        returns (string memory)
    {
        _requireOwned(tokenId);
        return
            string(
                abi.encodePacked(
                    "https://baseverse.app/api/metadata/",
                    _toString(tokenId)
                )
            );
    }

    function _toString(uint256 value) internal pure returns (string memory) {
        if (value == 0) {
            return "0";
        }
        uint256 temp = value;
        uint256 digits;
        while (temp != 0) {
            digits++;
            temp /= 10;
        }
        bytes memory buffer = new bytes(digits);
        while (value != 0) {
            digits -= 1;
            buffer[digits] = bytes1(uint8(48 + uint256(value % 10)));
            value /= 10;
        }
        return string(buffer);
    }
}
