local QBCore = exports['qb-core']:GetCoreObject()
local serverStartTime = os.time()

local function GetFormattedUptime()
    local secs = os.time() - serverStartTime
    local hours = math.floor(secs / 3600)
    local minutes = math.floor((secs % 3600) / 60)
    return string.format("%dh %02dm", hours, minutes)
end

QBCore.Functions.CreateCallback("scoreboard:getCounts", function(_, cb)
    local counts, jobsConfig = {}, {}

    for _, jobKey in ipairs(Config.JobOrder) do
        local jobData = Config.Jobs[jobKey]

        counts[jobKey] = 0
        jobsConfig[#jobsConfig + 1] = {
            key = jobKey,
            title = jobData.title,
            high = jobData.high_count,
            medium = jobData.medium_count
        }
    end

    local players = QBCore.Functions.GetPlayers()
    for _, id in ipairs(players) do
        local Player = QBCore.Functions.GetPlayer(id)
        if Player then
            local job = Player.PlayerData.job
            if job and job.onduty and counts[job.name] ~= nil then
                counts[job.name] = counts[job.name] + 1
            end
        end
    end

    cb({
        total = #players,
        slots = Config.ServerSlots,
        uptime = GetFormattedUptime(),
        counts = counts,
        jobs = jobsConfig
    })
end)

QBCore.Functions.CreateCallback("scoreboard:getRobberyStatus", function(_, cb)
    local players = QBCore.Functions.GetPlayers()
    local jobCounts = {}

    for _, robbery in pairs(Config.Robberies) do
        if not jobCounts[robbery.job_count] then
            jobCounts[robbery.job_count] = 0
        end
    end

    for _, id in ipairs(players) do
        local Player = QBCore.Functions.GetPlayer(id)
        if Player then
            local job = Player.PlayerData.job
            if job and job.onduty and jobCounts[job.name] ~= nil then
                jobCounts[job.name] = jobCounts[job.name] + 1
            end
        end
    end

    local robberyData = {}

    for _, key in ipairs(Config.RobberOrder) do
        local rob = Config.Robberies[key]
        local online = jobCounts[rob.job_count] or 0
        robberyData[#robberyData+1] = {
            key = key,
            title = rob.title,
            job = rob.job_count,
            required = rob.online_count,
            current = online
        }
    end

    cb(robberyData)
end)

RegisterNetEvent("scoreboard:requestData", function()
    local src = source
    QBCore.Functions.TriggerCallback("scoreboard:getCounts", src, function(data)
        TriggerClientEvent("scoreboard:updateUI", src, data)
    end)
end)

RegisterNetEvent("scoreboard:refreshForAll", function()
    local players = GetPlayers()

    local counts, jobsConfig = {}, {}

    for _, jobKey in ipairs(Config.JobOrder) do
        local jobData = Config.Jobs[jobKey]

        counts[jobKey] = 0
        jobsConfig[#jobsConfig + 1] = {
            key = jobKey,
            title = jobData.title,
            high = jobData.high_count,
            medium = jobData.medium_count
        }
    end

    for _, id in ipairs(players) do
        local Player = exports.qbx_core:GetPlayer(tonumber(id))
        if Player then
            local job = Player.PlayerData.job
            if job and job.onduty and counts[job.name] ~= nil then
                counts[job.name] = counts[job.name] + 1
            end
        end
    end

    for _, id in ipairs(players) do
        TriggerClientEvent("scoreboard:updateUI", tonumber(id), {
            total = #players,
            slots = Config.ServerSlots,
            uptime = GetFormattedUptime(),
            counts = counts,
            jobs = jobsConfig
        })
    end
end)