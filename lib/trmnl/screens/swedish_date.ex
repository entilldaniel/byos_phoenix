defmodule Trmnl.Screens.SwedishDate do
  @months [
    "Januari",
    "Februari",
    "Mars",
    "April",
    "Maj",
    "Juni",
    "Juli",
    "Augusti",
    "September",
    "Oktober",
    "November",
    "December"
  ]

  @days [
    "Måndag",
    "Tisdag",
    "Onsdag",
    "Torsdag",
    "Fredag",
    "Lördag",
    "Söndag"
  ]

  def get_month(date) do
    Enum.at(@months, date.month - 1)
  end

  def get_day(date) do
    Enum.at(@days, Date.day_of_week(date) - 1)
  end

  def get_time(date) do
    {:ok, time} = Timex.format(date, "%H:%M", :strftime)
    time
  end
end
