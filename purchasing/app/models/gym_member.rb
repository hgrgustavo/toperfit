class GymMember < ApplicationRecord
  composed_of :name,
              class_name: "GymMemberAggregate::Name",
              converter: ->(string) {
                string.is_a?(GymMemberAggregate::Name) ? string : GymMemberAggregate::Name.new(string)
              }

  composed_of :birthdate,
              class_name: "GymMemberAggregate::Birthdate",
              converter: ->(value) {
                case value
                when Date
                  GymMemberAggregate::Birthdate.new(value)
                when String
                  GymMemberAggregate::Birthdate.new(Date.parse(value))
                else
                  nil
                end
              }

  composed_of :gender,
              class_name: "GymMemberAggregate::Gender",
              converter: ->(gender) {
                gender.is_a?(GymMemberAggregate::Gender) ? gender : GymMemberAggregate::Gender.new(gender)
              }

  # refactor: optimize scope query
  # fix: why query 'chris' doesnt return christopher 
  scope :search_by_query, ->(query) {
    if query.present?
      sanitized_query = "%#{sanitize_sql_like(query.strip)}%"
      where(
        "name ILIKE :q OR gender ILIKE :q OR TO_CHAR(birthdate, 'YYYY-MM-DD') ILIKE :q",
        q: sanitized_query
      )
    end
  }
end
