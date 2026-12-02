defmodule Pento.Repo.Migrations.AddRolesToUser do
  use Ecto.Migration

  def change do
    alter table(:users) do
      add :user_roles, {:array, :string}, default: ["player"], null: false
    end
  end
end
