// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest d6360371707850f03fb8482e01b3f361117a4e4785406d48a35a5c39cc6ce1eb.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension Mountaya {
  /// agent is every operation of the contract's `agent` group.
  public var agent: Agent {
    Agent(sender: sender)
  }

  /// Agent is the `agent` group's resources, one accessor to a resource.
  public struct Agent: Sendable {
    let sender: any OperationSending

    /// runs is every operation of `agent.runs`.
    public var runs: Runs {
      Runs(sender: sender)
    }
  }
}
