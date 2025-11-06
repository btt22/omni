Rails.application.config.middleware.use OmniAuth::Builder do
  provider :github, "a1284bbaea3abb5cede1", "feab65929ffbf8003deb4d005eb521d6cd96d77b", scope: "user:email"
  provider :google_oauth2, "330300121097-634l9n6bii81l249tgj4uknia40lvgmj.apps.googleusercontent.com", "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"
end
