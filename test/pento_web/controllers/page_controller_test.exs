defmodule PentoWeb.PageControllerTest do
  use PentoWeb.ConnCase

  test "GET / redirects unauthenticated users to login", %{conn: conn} do
    conn = get(conn, ~p"/")

    assert redirected_to(conn, 302) == ~p"/users/log-in"
  end
end
