local QBCore = exports['qb-core']:GetCoreObject()

QBCore.Functions.CreateCallback('dj_jobcenter:server:getJobs', function(source, cb)
    local jobsData = {}
    
    for jobName, jobData in pairs(QBCore.Shared.Jobs) do
        if jobData.grades and jobData.grades["0"] then
            jobsData[jobName] = jobData.grades["0"].payment
        end
    end
    
    cb(jobsData)
end)

RegisterNetEvent('dj_jobcenter:server:setJob', function(jobName, jobLabel)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end

    Player.Functions.SetJob(jobName, 0)
    TriggerClientEvent('QBCore:Notify', src, "You have been hired as a " .. jobLabel, "success")
end)
