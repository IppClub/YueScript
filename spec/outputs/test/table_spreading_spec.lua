return describe("table spreading", function()
	it("list and dict", function()
		local template = {
			foo = "Hello",
			bar = "World",
			"!"
		}
		local specialized
		do
			local _tab_0 = {
				"a",
				"b",
				"c"
			}
			local _idx_0 = 1
			for _key_0, _value_0 in pairs(template) do
				if _idx_0 == _key_0 then
					_tab_0[#_tab_0 + 1] = _value_0
					_idx_0 = _idx_0 + 1
				else
					_tab_0[_key_0] = _value_0
				end
			end
			_tab_0.bar = "Bob"
			specialized = _tab_0
		end
		return assert.same(specialized, {
			"a",
			"b",
			"c",
			"!",
			foo = "Hello",
			bar = "Bob"
		})
	end)
	return it("assigns quoted keys after a spread", function()
		local t = {
			a = 1,
			b = 0
		}
		local key = "d"
		local x
		do
			local _tab_0 = { }
			local _idx_0 = 1
			for _key_0, _value_0 in pairs(t) do
				if _idx_0 == _key_0 then
					_tab_0[#_tab_0 + 1] = _value_0
					_idx_0 = _idx_0 + 1
				else
					_tab_0[_key_0] = _value_0
				end
			end
			_tab_0['b'] = 2
			_tab_0["c"] = 3
			_tab_0[tostring(key)] = 4
			x = _tab_0
		end
		assert.same({
			a = 1,
			b = 2,
			c = 3,
			d = 4
		}, x)
		return assert.equal(0, t.b)
	end)
end)
