require "test_helper"

class NotificationMailerTest < ActionMailer::TestCase
  test "new_user" do
    mail = NotificationMailer.new_user
    assert_equal "New user", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end

  test "new_article" do
    mail = NotificationMailer.new_article
    assert_equal "New article", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end
end
