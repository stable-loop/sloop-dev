require "pundit/rspec"
require 'pundit/matchers'

def is_expected_not_to_allow
  expect(self.response).not_to be_successful
  expect(self.response).to have_http_status(:found)
  expect(self.flash[:alert]).to eq(I18n.t("user.error.unauthorized"))
end
