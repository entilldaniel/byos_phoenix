defmodule Trmnl.Screens.HelloWorld do
  @moduledoc """
  A simple screen that says hello.
  """

  @behaviour Trmnl.Screen

  use Phoenix.Component
  import TrmnlWeb.CoreComponents
  alias Trmnl.Screens.SlHelper, as: Sl
  alias Trmnl.Screens.SwedishDate, as: Sd

  def render(assigns) do
    {goin_in, goin_out} = Sl.get_list()
    time = Timex.now("Europe/Stockholm")

    assigns =
      assigns
      |> Map.put(:generated_at, DateTime.utc_now())
      |> Map.put(:goin_in, goin_in)
      |> Map.put(:goin_out, goin_out)
      |> Map.put(:month, Sd.get_month(time))
      |> Map.put(:day, Sd.get_day(time))
      |> Map.put(:day_number, time.day)
      |> Map.put(:time, Sd.get_time(time))

    ~H"""
    <div class="text-9xl p-4 mb-24 flex">
      <div class="flex-none">{@day}</div>
      <div class="flex-1"></div>
      <div class="flex-none text-6xl pt-14">
        {@day_number} {@month}
      </div>
    </div>
    <div class="text-6xl grid grid-cols-2 gap-2 p-4">
      <div class="">
        <div class="text-center text-[256px] pt-12">
          {@time}
        </div>
      </div>
      <div class="">
        <div class="pb-4 border-b-2 border-black">Mot T-Centralen:</div>
        <div :for={departure <- @goin_in} class="flex pt-4 pr-4">
          <div class="flex-none">{departure.dest}</div>
          <div class="flex-1"></div>
          <div class="flex-none">{departure.dept}</div>
        </div>
        <div class="pb-4 pt-20 border-b-2 border-black">Mot Skarpnäck:</div>
        <div :for={departure <- @goin_out} class="flex pt-4 pr-4">
          <div class="flex-none">{departure.dest}</div>
          <div class="flex-1"></div>
          <div class="flex-none">{departure.dept}</div>
        </div>
      </div>
    </div>
    """
  end
end
