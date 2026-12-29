require('sidekick').setup({
	nes = { enabled = false },
	cli = {
		tools = {
			-- Gemini Antigravity (agy) and Muse Code not included by default
			agy = {
				cmd = { 'agy' },
			},
			muse = {
				cmd = { 'muse' },
			},
		},
	},
})

-- Remove built-in copilot entry from the CLI tool selector as VS Code can automatically include it
-- Delete this line if you intent to use github copilot with nvim
require('sidekick.config').cli.tools.copilot = nil


function ToggleAiCli()
	require('sidekick.cli').toggle({
		filter = { installed = true } -- Only installed CLIs are available
	})
end

function SendSelectionToAi()
	require('sidekick.cli').send({ msg = '{this}' })
end

function SelectAiPrompt()
	require('sidekick.cli').prompt()
end
