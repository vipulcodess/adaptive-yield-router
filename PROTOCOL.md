adapative yield router

- Goal
Non-custodial yield routing across Aave / Compound (v1).

- Non-goals (important)

No leverage

No cross-chain

No governance token (yet)

- Assets supported (v1)

USDC

WETH

- Who can move funds?
→ Only the Vault contract (never EOAs)

--------------------------------------------------------------


- Example invariants

User shares never decrease unless they withdraw

Vault balance = Σ(strategy balances)

No strategy can pull funds without Vault approval

Emergency withdraw always available

Rebalancing cannot steal value from users

--------------------------------------------------------------

Vault standard : ERC4626 Vault

- Why

Industry standard

Clean accounting

Recruiters love it

Integrates with other DeFi protocols

- Trade-off

Slightly complex math

Requires precision handling

---------------------------------------------------------------------

