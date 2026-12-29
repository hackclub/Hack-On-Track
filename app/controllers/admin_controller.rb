class AdminController < ApplicationController
  before_action :require_login
  before_action :require_admin

  def index
    summary = Rails.cache.fetch("admin_summary", expires_in: 30.minutes, race_condition_ttl: 10.seconds) do
      setup_users = User.where.not(hackatime_token: nil)

      funnel = [
        User.count, # Total Sign Ups
        setup_users.count, # Total Setup
        setup_users.joins(:projects).distinct.count, # With Project
        setup_users.joins(projects: :hackatime_projects).where("hackatime_projects.seconds >= ?", 15 * 60).distinct.count, # With 15mins Hackatime
        setup_users.joins(:devlogs).distinct.count, # With Devlog
        setup_users.joins(:ships).distinct.count, # With Project Ship
        setup_users.joins(:ships).where(ships: { status: :approved }).distinct.count # With Approved Project Ship
        # With Shop Item Ordered  - To be added later
        # With Shop Item Fufilled - To be added later
      ]

      total_approved_referrals = User.joins(projects: :ships)
                                     .where(ships: { status: :approved })
                                     .where.not(referred_by_id: nil)
                                     .distinct
                                     .count(:id)
      total_pending_referrals = User.where.not(referred_by_id: nil).count - total_approved_referrals

      {
        funnel: funnel,
        total_approved_referrals: total_approved_referrals,
        total_pending_referrals: total_pending_referrals,
        users_count: User.count,
        projects_count: Project.count
      }
    end

    @funnel = summary[:funnel]
    @total_approved_referrals = summary[:total_approved_referrals]
    @total_pending_referrals = summary[:total_pending_referrals]
    @users_count = summary[:users_count]
    @projects_count = summary[:projects_count]
  end
end
