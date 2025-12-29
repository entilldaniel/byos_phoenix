defmodule Trmnl.Screens.SlHelper do
  alias Timex
  @url "https://transport.integration.sl.se/v1/sites/9143/departures?transport=METRO"

  def get_list() do
    {a, b} =
      Req.get!(@url).body["departures"]
      |> Enum.map(fn x ->
        expected =
          case NaiveDateTime.from_iso8601(x["expected"]) do
            {:ok, time} ->
              hour = String.pad_leading("#{time.hour}", 2, "0")
              minute = String.pad_leading("#{time.minute}", 2, "0")
              "#{hour}:#{minute}"

            {:error, _} ->
              "N/A"
          end

        %{
          dest: x["destination"],
          dept: expected,
          dir: x["direction_code"]
        }
      end)
      |> Enum.reduce({[], []}, fn i, {a, b} ->
        if i.dir == 1 do
          {[i | a], b}
        else
          {a, [i | b]}
        end
      end)

    {Enum.reverse(a), Enum.reverse(b)}
  end
end
