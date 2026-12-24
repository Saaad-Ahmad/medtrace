// SPDX-License-Identifier: MIT
pragma solidity 0.8.39;

import {Test} from "forge-std/Test.sol";
import {MerkleProof} from "@openzeppelin/contracts/utils/cryptography/MerkleProof.sol";

/// @dev Checks that the compiler, forge-std and OpenZeppelin are wired up correctly.
contract SanityTest is Test {
    /// @dev Same leaf formula the registry and the shared package will use.
    function _leaf(bytes32 serialHash) private pure returns (bytes32) {
        return keccak256(bytes.concat(keccak256(abi.encode(serialHash))));
    }

    function test_SingleLeafTreeVerifies() public pure {
        bytes32 leaf = _leaf(keccak256("SERIAL-1"));
        bytes32[] memory proof = new bytes32[](0);

        // In a one-leaf tree the root is the leaf itself
        assertTrue(MerkleProof.verify(proof, leaf, leaf));
    }

    function test_WrongLeafIsRejected() public pure {
        bytes32 root = _leaf(keccak256("SERIAL-1"));
        bytes32[] memory proof = new bytes32[](0);

        assertFalse(MerkleProof.verify(proof, root, _leaf(keccak256("SERIAL-2"))));
    }
}
