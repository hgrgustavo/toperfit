class MembersController < ApplicationController
  def index
    members = GymMember.search_by_query(params[:q])

    @pagy, @members = pagy(:offset, members) 

    render json: {
      members: GymMemberSerializer.collection(@members),
      meta: @pagy.data_hash(data_keys: %i[count]) # refactor: add more pagination metadata when data increase
    }, status: :ok
  end

  def create
    member_params = params.expect(gym_member: [ :name, :birthdate, :gender ])
    @member = GymMember.new(member_params)

    if @member.save
      render json: {},
             status: :created,
             location: member_path(@member.id)
    end
  end

  def show
    @member = GymMember.find(params[:id])

    if @member.is_a?(GymMember)
      render json: {
        member: {
          id: @member.id,
          name: @member.name,
          birthdate: @member.birthdate,
          gender: @member.gender
        }
      }, status: :ok
    end
  end
end
