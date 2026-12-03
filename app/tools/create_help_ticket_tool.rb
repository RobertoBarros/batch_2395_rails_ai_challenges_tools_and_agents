class CreateHelpTicketTool < RubyLLM::Tool
  description "Creates a help ticket for the current user on a given challenge."
  parameter :challenge_id, description: "The ID of the challenge", type: :integer
  parameter :teacher_name, description: "The name of the available teacher"

  def initialize(user:)
    @user = user
  end

  def execute(challenge_id:, teacher_name:)
    challenge = Challenge.find(challenge_id)
    ticket = HelpTicket.create!(
      user: @user,
      challenge: challenge,
      teacher_name: teacher_name,
      status: "pending"
    )
    { status: "created", ticket_id: ticket.id, challenge: challenge.name, teacher: teacher_name }
  rescue ActiveRecord::RecordNotFound
    { error: "Challenge not found" }
  rescue ActiveRecord::RecordInvalid => e
    { error: e.message }
  end
end
