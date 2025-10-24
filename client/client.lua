local QBCore = exports['qb-core']:GetCoreObject()
local jobNPC = nil

CreateThread(function()
    local model = Config.NPC.model
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(50)
    end

    jobNPC = CreatePed(0, model, Config.NPC.coords.x, Config.NPC.coords.y, Config.NPC.coords.z - 1.0, Config.NPC.coords.w, false, false)
    SetEntityAsMissionEntity(jobNPC, true, true)
    SetPedFleeAttributes(jobNPC, 0, 0)
    SetPedDiesWhenInjured(jobNPC, false)
    SetPedKeepTask(jobNPC, true)
    SetBlockingOfNonTemporaryEvents(jobNPC, true)
    SetEntityInvincible(jobNPC, true)
    FreezeEntityPosition(jobNPC, true)
    TaskStartScenarioInPlace(jobNPC, Config.NPC.scenario, 0, true)

    exports.ox_target:addBoxZone({
        coords = vector3(Config.NPC.coords.x, Config.NPC.coords.y, Config.NPC.coords.z),
        size = vector3(2, 2, 2),
        rotation = Config.NPC.coords.w,
        debug = false,
        options = {
            {
                name = 'job_center',
                icon = 'fas fa-briefcase',
                label = 'Browse Jobs',
                onSelect = function()
                    OpenJobMenu()
                end
            }
        }
    })
end)

function OpenJobMenu()
    QBCore.Functions.TriggerCallback('dj_jobcenter:server:getJobs', function(jobsData)
        local options = {}

        for _, job in ipairs(Config.Jobs) do
            local paycheck = jobsData[job.name] or 0
            
            table.insert(options, {
                title = job.label,
                description = job.description .. ' | Paycheck: $' .. paycheck,
                icon = job.icon,
                onSelect = function()
                    ShowJobConfirmation(job, paycheck)
                end
            })
        end

        lib.registerContext({
            id = 'job_center_menu',
            title = '💼 Job Center',
            options = options
        })

        lib.showContext('job_center_menu')
    end)
end

function ShowJobConfirmation(job, paycheck)
    local PlayerData = QBCore.Functions.GetPlayerData()
    local currentJob = PlayerData.job.label
    
    local alert = lib.alertDialog({
        header = job.label,
        content = string.format(
            '**Current Job:** %s\n\n**New Job:** %s\n\n**Description:** %s\n\n**Paycheck:** $%s\n\nAre you sure you want to change your job?',
            currentJob,
            job.label,
            job.description,
            paycheck
        ),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Take Job',
            cancel = 'Cancel'
        }
    })

    if alert == 'confirm' then
        TriggerServerEvent('dj_jobcenter:server:setJob', job.name, job.label)
    else
        OpenJobMenu()
    end
end

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        if DoesEntityExist(jobNPC) then
            DeleteEntity(jobNPC)
        end
    end
end)
