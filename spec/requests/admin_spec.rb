require 'rails_helper'

RSpec.describe "Admins", type: :request do
  describe "GET /admin" do
    it "redirects to home when not logged in" do
      get "/admin"

      expect(response).to redirect_to(home_path)
    end

    it "redirects to home when logged in as a non-admin" do
      user = create(:user)
      allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(user)

      get "/admin"

      expect(response).to redirect_to(home_path)
    end

    context "when logged in as an admin" do
      let(:admin) { create(:user, role: :admin) }

      before do
        allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(admin)
      end

      it "returns http success" do
        get "/admin"

        expect(response).to have_http_status(:success)
      end

      it "renders the funnel and stats counts" do
        approved_setup_user = create(:user, hackatime_token: "token")
        project = create(:project, user: approved_setup_user)
        create(:ship, project: project, status: :approved)
        hackatime_project = create(:hackatime_project, user: approved_setup_user, name: "Hackatime", seconds: 15 * 60)
        ProjectHackatimeProject.create!(project: project, hackatime_project: hackatime_project)
        create(:devlog, project: project)

        pending_setup_user = create(:user, hackatime_token: "token")
        project = create(:project, user: pending_setup_user)
        create(:ship, project: project, status: :pending)
        short_hackatime_project = create(:hackatime_project, user: pending_setup_user, name: "Short", seconds: 60)
        ProjectHackatimeProject.create!(project: project, hackatime_project: short_hackatime_project)

        project_only_setup_user = create(:user, hackatime_token: "token")
        create(:project, user: project_only_setup_user)

        create(:user)

        referred_approved = create(:user, hackatime_token: "token", referred_by: admin)
        project = create(:project, user: referred_approved)
        create(:ship, project: project, status: :approved)

        create(:user, referred_by: admin)

        get "/admin"

        expect(response).to have_http_status(:success)

        document = response.parsed_body
        funnel_counts = document.css(".funnel-list__count").map { |el| el.text.strip }
        stat_counts = document.css(".stat-item p").map { |el| el.text.strip }

        expect(funnel_counts).to eq(%w[7 4 4 1 1 3 2])
        expect(stat_counts).to eq(%w[7 4 1 1])
      end
    end
  end
end
