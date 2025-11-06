// app/javascript/application.js

import Rails from "@rails/ujs"
import * as ActiveStorage from "@rails/activestorage"
import "@hotwired/turbo-rails"
import "channels"
import "bootstrap"

Rails.start()
ActiveStorage.start()
