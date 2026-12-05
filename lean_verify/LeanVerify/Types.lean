-- Grounded in simulation-theory (contracts/SimulationTheoryToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def simulation_theoryUnitCostWei : Nat := 100000
def simulation_theoryMaxCap : Nat := 10000
def simulation_theoryDecimals : Nat := 18
inductive SimulationTheoryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
