defmodule PentoWeb.PageController do
  use PentoWeb, :controller

  def home(conn, _params) do
    if conn.assigns.current_scope do
      redirect(conn, to: ~p"/guess")
    else
      redirect(conn, to: ~p"/users/log-in")
    end
  end
end
