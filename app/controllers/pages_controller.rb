class PagesController < ApplicationController
  def home
    @statistics = Statistic.all_stats
  end

  def privacy
    @site_name = SiteSetting.site_name
    @contact_email = SiteSetting.contact_email
  end
end