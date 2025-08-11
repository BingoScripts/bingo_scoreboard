Config = {}

Config.ServerName = "Bingo Scripts" -- Title Of Scoreboard

Config.ServerSlots = 60 -- Server Slots

Config.JobOrder = { 'police', 'ambulance', 'mechanic' } -- Order Of Jobs

Config.Jobs = {
    police = { -- Job ID
        title = "NSW Police Force", -- Title Of Job
        high_count = 9, -- High Online Count
        medium_count = 5, -- Medium Online Count
    },
    ambulance = {
        title = "Ambulance NSW",
        high_count = 7,
        medium_count = 3,
    },
    mechanic = {
        title = "Los Santos Custom",
        high_count = 8,
        medium_count = 3,
    }
}

Config.RobberOrder = { 'store', 'house' } -- Order Of Robberies Displayed On Robbery Status

Config.Robberies = {
    store = { -- Robbery ID
        title = "Store Robberies", -- Robbery Title
        job_count = 'police', -- Job That Counts online_count
        online_count = 2 -- Amount Of job_count To Turn Online
    },
    house = {
        title = "House Robberies",
        job_count = 'police',
        online_count = 3
    }
}