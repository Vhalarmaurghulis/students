require "test_helper"

class StudentMailerTest < ActionMailer::TestCase
  test "arrived" do
    mail = StudentMailer.arrived
    assert_equal "Arrived", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end

  test "left" do
    mail = StudentMailer.left
    assert_equal "Left", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end
end
