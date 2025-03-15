class StaticController < ApplicationController
  def icon
    send_file 'icon.png', type: 'image/png', disposition: 'inline'
  end
end