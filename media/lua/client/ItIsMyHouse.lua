local function onCreatePlayer(index, player)
	local data = player:getModData()
	if data.ItIsMyHouse_index == index then
		return
	end

	local building = player:getCurrentBuildingDef()
	if not building then
		return print("ItIsMyHouse: No Building; skip.")
	end

	local keyId = building:getKeyId()
	if not keyId then
		return print("ItIsMyHouse: No KeyId on Building; skip.")
	end

	local key = InventoryItemFactory.CreateItem("Base.Key1")
	key:setKeyId(keyId)

	player:getInventory():addItem(key)

	data.ItIsMyHouse_index = index
end

Events.OnCreatePlayer.Add(onCreatePlayer)
