defmodule WatchmanHeartbeatTest do
  use ExUnit.Case, async: false

  test "heartbeat test" do
    TestUDPServer.wait_for_clean_message_box()
    TestUDPServer.flush()

    {:ok, _hb} = Watchman.Heartbeat.start_link(interval: 1)
    # Half a second away from the next heartbeat
    :timer.sleep(4500)
    assert last_heartbeat() in 4..5

    :timer.sleep(3000)

    assert last_heartbeat() in 7..8
  end

  # Uptime is counted in whole clock seconds, so it can read one second high
  defp last_heartbeat do
    "tagged.watchman.test.no_tag.no_tag.no_tag.heartbeat:" <> value = TestUDPServer.last_message()
    {seconds, "|g"} = Integer.parse(value)
    seconds
  end
end
