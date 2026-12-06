-- Grounded in passer-ubiquitous-client (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def passer_ubiquitous_clientUnitCostWei : Nat := 100000
def passer_ubiquitous_clientMaxCap : Nat := 10000
def passer_ubiquitous_clientDecimals : Nat := 18
inductive PasserUbiquitousClientErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
