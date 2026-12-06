require("scripts.logic.logic_helper")

function has_airship()
    return has("progressive_airship")
end

function has_invincible()
    return has("progressive_airship", 2)
end

function has_blue_narciss()
    return has("blue_narciss")
end

function has_stellazzio(amount)
    return has("stellazzio", amount)
end