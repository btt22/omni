class User < ApplicationRecord
  # ⏱️ Costanti per scadenze token
  CONFIRMATION_TOKEN_EXPIRATION = 10.minutes
  PASSWORD_RESET_TOKEN_EXPIRATION = 10.minutes
  MAILER_FROM_EMAIL = "no-reply@example.com"

  # 🔐 Autenticazione
  has_secure_password
  attr_accessor :current_password
  validates :password, length: { minimum: 5 }, if: -> { password.present? }


  # 📦 Associazioni
  has_many :active_sessions, dependent: :destroy
  has_many :reviews, dependent: :nullify

  # 🧹 Normalizzazione email
  before_save :downcase_email
  before_save :downcase_unconfirmed_email

  # ✅ Validazioni
  validates :email,
            presence: true,
            format: { with: URI::MailTo::EMAIL_REGEXP },
            uniqueness: { case_sensitive: false }

  validates :unconfirmed_email,
            format: { with: URI::MailTo::EMAIL_REGEXP },
            allow_blank: true

  # 🎓 Ruoli utente
  enum :role, { student: 0, educator: 1, superuser: 2 }

  # 🔐 Autenticazione personalizzata
  def self.authenticate_by(attributes)
    passwords, identifiers = attributes.to_h.partition do |name, _|
      !has_attribute?(name) && has_attribute?("#{name}_digest")
    end.map(&:to_h)

    raise ArgumentError, "One or more password arguments are required" if passwords.empty?
    raise ArgumentError, "One or more finder arguments are required" if identifiers.empty?

    if (record = find_by(identifiers))
      record if passwords.count { |name, value| record.public_send(:"authenticate_#{name}", value) } == passwords.size
    else
      new(passwords)
      nil
    end
  end

  # 📧 Conferma email
  def confirm!
    return false unless unconfirmed_or_reconfirming?

    if unconfirmed_email.present?
      return false unless update(email: unconfirmed_email, unconfirmed_email: nil)
    end

    update_columns(confirmed_at: Time.current)
  end

  def confirmed?
    confirmed_at.present?
  end

  def confirmable_email
    unconfirmed_email.presence || email
  end

  def generate_confirmation_token
    signed_id expires_in: CONFIRMATION_TOKEN_EXPIRATION, purpose: :confirm_email
  end

  def generate_password_reset_token
    signed_id expires_in: PASSWORD_RESET_TOKEN_EXPIRATION, purpose: :reset_password
  end

  def send_confirmation_email!
    token = generate_confirmation_token
    UserMailer.confirmation(self, token).deliver_now
  end

  def send_password_reset_email!
    token = generate_password_reset_token
    UserMailer.password_reset(self, token).deliver_now
  end

  # 🔄 Stato conferma
  def reconfirming?
    unconfirmed_email.present?
  end

  def unconfirmed?
    !confirmed?
  end

  def unconfirmed_or_reconfirming?
    unconfirmed? || reconfirming?
  end

  private

  def downcase_email
    self.email = email.downcase
  end

  def downcase_unconfirmed_email
    self.unconfirmed_email = unconfirmed_email&.downcase
  end
end
