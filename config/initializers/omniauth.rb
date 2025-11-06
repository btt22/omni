Rails.application.config.middleware.use OmniAuth::Builder do
  provider :github, "a1284bbaea3abb5cede1", "feab65929ffbf8003deb4d005eb521d6cd96d77b", scope: "user:email"
  provider :google_oauth2, ENV["GOOGLE_CLIENT_ID"], ENV["GOOGLE_CLIENT_SECRET"]
end
