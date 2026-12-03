// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest ae129dc290be0275335dd1a351710770ffb5d7d931ad1a311dd6679195a2a401.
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
