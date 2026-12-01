GlowLib:Define("models/player/castle/castle_by_impy.mdl", {
	Attachment = "EYES",
	Position = function(self, ent)
		local attachmentData = ent:GetAttachment(ent:LookupAttachment("EYES"))

		return attachmentData.Pos + attachmentData.Ang:Forward() * 2 + attachmentData.Ang:Up() * 1 + attachmentData.Ang:Right() * 2
	end,
	Color = {
        [0] = Color(255, 255, 0, 255), // [0] is the skin, do [1] = Color(200, 200, 200), for skin 1.
        [1] = Color(200, 200, 200)
	},
})

