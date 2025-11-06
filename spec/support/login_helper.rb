# spec/support/login_helper.rb
module LoginHelper
    def login_as(user)
      page.driver.submit :post, login_path, { email: user.email, password: user.password }
    end
  end
  