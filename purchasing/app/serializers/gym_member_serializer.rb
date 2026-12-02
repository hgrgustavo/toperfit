class GymMemberSerializer
  include ActiveModel::Serializers::JSON

  def self.collection(members)
    members.map { |member| new(member).as_json }
  end

  def initialize(member)
    @member = member
  end

  def as_json(*)
    {
      id: @member.id,
      name: @member.name.to_s,
      birthdate: @member.birthdate.to_s,
      gender: @member.gender.to_s,
      created_at: @member.created_at,
      updated_at: @member.updated_at
    }
  end
end
