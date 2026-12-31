local str = "https://banana-hub.xyz";
local str2 = "route:farmfruit";
local str3 = "1aff2f0cf382d76da545eebe8f98338e";
local str4 = "b2eb151b6ee809f554fc9778a3a7acb88039e4e6305422a9251f364b5b80fca5514eeebb282bc3ec1cd69a5bd006722719f2191ccfa6d0e0e4eea5df475a0ffdfc73c05a49728b8d596b19ca95a26d01d38cc9a12661cff275a6e73f3a3d6e52111f326bdca6fbf18cfc1136dc28673b73c64c009535ae26f051455bf697f998e54256a25f5840869082e4b3dd2e703dcf6ae6483eab1ef7e88f129cd37996811d229233428906f1a89bbf7a0cc60bef2e581dc745f9643c71a665fd63a4aa2b0458df9aa33f517ff00642482a09646311dd2db7ed537a8ee9c78f6d196e8c38c0ddcdf854385ac6601f3eaca88f163e1a251fee646251ce659b9b16044b7e1d";
local str5 = "1.0";
local str6 = "[Chuoi Hub] ";
local _rawget = rawget;
local _rawset = rawset;
local _getmetatable = getmetatable;
local v = os and os.clock;
local _warn = type(warn) == "function" and warn or function()
end;
if type(v) ~= "function" then
	_warn("[Chuoi Hub] Monotonic clock is unavailable.");
	return false;
end;
local v2 = v();
local fn = function(arg)
	return type(arg) == "number" and arg == arg and arg > -math.huge and arg < math.huge;
end;
if not fn(v2) then
	_warn("[Chuoi Hub] Invalid monotonic clock.");
	return false;
end;
local fn2 = function(arg, arg2)
	return type(arg) == "string" and #arg == arg2 and arg:find("[^0-9a-f]") == nil;
end;
local v3 = _G;
if type(getgenv) == "function" then
	local ok, result = pcall(getgenv);
	if ok and type(result) == "table" then
		v3 = result;
	else
		_warn("[Chuoi Hub] Client environment is unavailable.");
		return false;
	end;
end;
if type(v3) ~= "table" then return false; end;
local flag = type(hidefromgc) == "function" and hidefromgc or nil;
local flag2 = type(protectfunction) == "function" and protectfunction or nil;
local v4;
if flag and debug and debug.info then
	local ok, result = pcall(debug.info, flag, "s");
	if ok and result ~= "[C]" and result ~= "=[C]" then
		v4 = nil;
	else
		v4 = flag;
	end;
else
	v4 = flag;
end;
if flag2 and debug and debug.info then
	local ok, result = pcall(debug.info, flag2, "s");
	if ok and result ~= "[C]" and result ~= "=[C]" then
		flag2 = nil;
	end;
end;
local v5 = flag2;
local fn3 = function(arg)
	if arg == nil then return nil; end;
	if v4 then
		pcall(v4, arg);
	end;
	if v5 and type(arg) == "function" then
		pcall(v5, arg);
	end;
	return arg;
end;
fn3(fn3);
local fn4 = function(arg)
	if type(arg) == "table" then
		if type(table.clear) == "function" then
			pcall(table.clear, arg);
		else
			for k in pairs(arg) do
				arg[k] = nil;
			end;
		end;
	end;
end;
fn3(fn4);
local flag3 = type(islclosure) == "function" and islclosure or nil;
local fn5 = function(arg)
	if flag3 then
		local ok, result = pcall(flag3, arg);
		if ok and result then return false; end;
	end;
	if type(setfenv) == "function" then
		local v6, v7, tbl;
		if type(getfenv) == "function" then
			tbl = select(2, pcall(getfenv, arg)) or nil;
			v6 = pcall;
			v7 = setfenv;
			if type(tbl) ~= "table" or not tbl then
				tbl = {};
			end;
		else
			v6 = pcall;
			v7 = setfenv;
			tbl = {};
		end;
		if v6(v7, arg, tbl) then return false; end;
	end;
	if not (debug and debug.info) then return true; end;
	local ok, result = pcall(debug.info, arg, "s");
	if ok and result ~= "[C]" and result ~= "=[C]" then return false; end;
	return true;
end;
local tbl = {
	tostring, string.byte, string.char, string.format, pcall, _getmetatable, string.sub, math.floor,
	type, _rawget, tonumber, xpcall, error,
};
for i = 1, #tbl do
	if not fn5(tbl[i], 131501777) then
		_warn("[Chuoi Hub] " .. "Client integrity check failed (native-builtin#" .. tostring(i) .. ").");
		return false;
	end;
end;
local fn6 = function()
	local v6 = string;
	local v7 = table;
	local v8 = math;
	local v9 = os;
	local v10 = bit32;
	local v11 = debug;
	local _task = task;
	local _type = type;
	local _pcall = pcall;
	local _xpcall = xpcall;
	local _error = error;
	local _tostring = tostring;
	local _setmetatable = setmetatable;
	local _tonumber = tonumber;
	local string_sub = string.sub;
	local string_find = string.find;
	local string_char = string.char;
	local string_byte = string.byte;
	local string_format = string.format;
	local string_rep = string.rep;
	local os_clock = os.clock;
	local math_floor = math.floor;
	local string_match = string.match;
	local string_gsub = string.gsub;
	local string_lower = string.lower;
	local table_concat = table.concat;
	local bit32_bxor = bit32.bxor;
	local _bit32_band = bit32.band;
	local bit32_bor = bit32.bor;
	local bit32_bnot = bit32.bnot;
	local bit32_lshift = bit32.lshift;
	local bit32_rshift = bit32.rshift;
	local bit32_rrotate = bit32.rrotate;
	local v12 = debug and debug.info;
	local v13 = debug and debug.getinfo;
	local v14 = getinfo;
	local v15 = hookfunction;
	local v16 = replaceclosure;
	local v17 = hookmetamethod;
	local _spawn = task and task.spawn;
	local wait = task and task.wait;
	local cancel = task and task.cancel;
	local _print = print;
	local _getgenv = getgenv;
	local v18 = isfunctionhooked;
	local flag4 = _type(islclosure) == "function" and islclosure or nil;
	local flag5 = _type(setfenv) == "function" and setfenv or nil;
	local flag6 = _type(getfenv) == "function" and getfenv or nil;
	local flag7 = _type(getrawmetatable) == "function" and getrawmetatable or nil;
	local flag8 = _type(newproxy) == "function" and newproxy or nil;
	local tbl2 = {
		{ string, "sub", string_sub },
		{ string, "char", string_char },
		{ string, "find", string_find },
		{ string, "lower", string_lower },
		{ string, "byte", string_byte },
		{ string, "format", string_format },
		{ string, "rep", string_rep },
		{ string, "gsub", string_gsub },
		{ string, "match", string_match },
		{ math, "floor", math_floor },
		{ os, "clock", os_clock },
		{ table, "concat", table_concat },
		{ bit32, "bxor", bit32_bxor },
		{ bit32, "band", _bit32_band },
		{ bit32, "bor", bit32_bor },
		{ bit32, "bnot", bit32_bnot },
		{ bit32, "lshift", bit32_lshift },
		{ bit32, "rshift", bit32_rshift },
		{ bit32, "rrotate", bit32_rrotate },
	};
	local tbl3 = {
		_pcall, _xpcall, _error, _type, _tostring, _setmetatable, _getmetatable, _tonumber,
		_rawget, string_sub, string_char, string_find, string_lower, string_byte, string_format, string_rep,
		string_gsub, string_match, math_floor, table_concat, bit32_bxor, _bit32_band, bit32_bor, bit32_bnot,
		bit32_lshift, bit32_rshift, bit32_rrotate,
	};
	local tbl4 = {};
	local n = 0;
	local n2 = 0;
	local tbl5 = {};
	local tbl6 = {};
	local flag9 = false;
	local v19;
	local fn7 = function(arg)
		v19 = v19 or arg;
		return false, v19;
	end;
	local fn8 = function(arg)
		return arg == "[C]" or arg == "=[C]";
	end;
	local fn9 = function(arg)
		if _type(arg) ~= "function" then
			return false;
		elseif _type(v12) ~= "function" then
			return nil;
		end;
		local v20, v21, v22, v23 = _pcall(v12, arg, "slf");
		if not v20 or _type(v21) ~= "string" then
			return nil;
		elseif not fn8(v21) or _type(v22) == "number" and v22 > 0 or v23 ~= nil and v23 ~= arg then
			return false;
		end;
		return true;
	end;
	local fn10 = function(arg, arg2, arg3, arg4)
		local v20, v21 = _pcall(arg, arg2);
		if not v20 or _type(v21) ~= "table" then return false; end;
		local v22 = _rawget(v21, "what");
		local v23 = _rawget(v21, "func");
		local v24 = _rawget(v21, "source");
		local v25 = _rawget(v21, "currentline");
		local v26 = _rawget(v21, "nups");
		if v22 ~= arg3 or v23 ~= nil and v23 ~= arg2 then return false; end;
		if arg3 == "C" then
			if _type(v24) == "string" and not fn8(v24) or _type(v25) == "number" and v25 > 0 or arg4 and _type(v26) == "number" and v26 ~= 0 then
				return false;
			end;
		elseif _type(v24) == "string" and fn8(v24) then
			return false;
		end;
		return true;
	end;
	local fn11 = function()
		local tbl7 = {};
		if _type(v13) == "function" then
			tbl7[#tbl7 + 1] = v13;
		end;
		if _type(v14) == "function" and v14 ~= v13 then
			tbl7[#tbl7 + 1] = v14;
		end;
		if #tbl7 == 0 then return true; end;
		local n3 = 1337;
		local fn12 = function(arg, arg2)
			return arg, arg2, n3;
		end;
		local flag10 = typeof and typeof(game) == "Instance";
		for _, v20 in ipairs(tbl7) do
			if fn9(v20) == false then return fn7("non-native-getinfo"); end;
			if fn10(v20, _pcall, "C", true) then
				if fn10(v20, fn12, "Lua", false) then
					for _, v21 in ipairs(tbl3) do
						if fn10(v20, v21, "C", true) then continue; end;
						return fn7("hooked-native-getinfo");
					end;
					if flag10 then
						for _, v21 in ipairs(tbl6) do
							if fn10(v20, v21, "C", false) then continue; end;
							return fn7("hooked-service-getinfo");
						end;
					end;
					continue;
				end;
				return fn7("spoofed-getinfo-lua");
			end;
			return fn7("spoofed-getinfo-c");
		end;
		return true;
	end;
	local fn12 = function()
		for _, v20 in ipairs(tbl5) do
			local v21 = v20.fn;
			if _type(isfunctionhooked) == "function" then
				local v22, v23 = _pcall(isfunctionhooked, v21);
				if v22 and v23 == true then return fn7("hooked-internal"); end;
			end;
			if _type(v12) == "function" and v20.src ~= nil then
				local v22, v23, v24, v25 = _pcall(v12, v21, "sa");
				if not v22 or fn8(v23) or v23 ~= v20.src or v24 ~= v20.nparams or v25 ~= v20.vararg then
					return fn7("tampered-internal");
				end;
			end;
			if _type(v13) == "function" then
				if v20.giWhat == nil then continue; end;
				local v22, v23 = _pcall(v13, v21);
				local str7 = "tampered-internal-getinfo";
				if v22 then
					if _type(v23) == "table" then
						if _rawget(v23, "what") == "Lua" then
							if _rawget(v23, "func") == nil or _rawget(v23, "func") == v21 then
								local v24 = v20.giParams;
								if _rawget(v23, "numparams") == v24 then
									local v25 = v20.giVararg;
									if _rawget(v23, "is_vararg") == v25 then continue; end;
									return fn7(str7);
								end;
							end;
							return fn7(str7);
						end;
						return fn7(str7);
					end;
					return fn7(str7);
				end;
				return fn7(str7);
			end;
		end;
		return true;
	end;
	local v20;
	local fn13 = function()
		if pcall ~= _pcall or xpcall ~= _xpcall or error ~= _error or type ~= _type or tostring ~= _tostring or tonumber ~= _tonumber or _rawget ~= _rawget
			or setmetatable ~= _setmetatable or _getmetatable ~= _getmetatable or print ~= _print or _warn ~= _warn or getgenv ~= _getgenv
			or v18 ~= nil and _type(isfunctionhooked) ~= "function" or flag9 and isfunctionhooked ~= v18 or debug ~= v11
			or (debug and debug.info) ~= v12 or (debug and debug.getinfo) ~= v13 or getinfo ~= v14 or hookfunction ~= v15
			or replaceclosure ~= v16 or hookmetamethod ~= v17 or flag4 ~= nil and islclosure ~= flag4 or flag5 ~= nil and setfenv ~= flag5
			or flag7 ~= nil and getrawmetatable ~= flag7 or flag8 ~= nil and newproxy ~= flag8 or task ~= _task or (task and task.spawn) ~= _spawn
			or (task and task.wait) ~= wait or (task and task.cancel) ~= cancel or string ~= v6 or table ~= v7 or math ~= v8 or os ~= v9
			or bit32 ~= v10
		then
			return fn7("references");
		end;
		for _, v21 in ipairs(tbl2) do
			if v21[1][v21[2]] == v21[3] then continue; end;
			return fn7("references");
		end;
		if _type(isfunctionhooked) == "function" then
			local v21, v22 = _pcall(isfunctionhooked, function()
				return 1;
			end);
			if v21 and v22 == true then return fn7("broken-hookcheck"); end;
			local tbl7 = {
				v12, v13, v14, v18, flag4, flag5, flag7, flag8,
				v15, v16, v17, _spawn, wait, cancel, _getgenv, _print,
				_warn,
			};
			for i = 1, #tbl3 + #tbl7 do
				local v23 = tbl3[i] or tbl7[i - #tbl3];
				if _type(v23) == "function" then
					local v24, v25 = _pcall(isfunctionhooked, v23);
					if v24 and v25 == true then return fn7("hooked-function"); end;
				end;
			end;
			local n3 = v20 and #v20;
			if n3 then
				for i = 1, n3 do
					local v23, v24 = _pcall(isfunctionhooked, v20[i]);
					if v23 and v24 == true then return fn7("hooked-request"); end;
				end;
			end;
			for i = 1, #tbl4 do
				local v23, v24 = _pcall(isfunctionhooked, tbl4[i]);
				if v23 and v24 == true then return fn7("hooked-ws"); end;
			end;
			for i = 1, #tbl6 do
				local v23, v24 = _pcall(isfunctionhooked, tbl6[i]);
				if v23 and v24 == true then return fn7("hooked-service"); end;
			end;
		end;
		if flag4 then
			for _, v21 in ipairs(tbl3) do
				local v22, v23 = _pcall(flag4, v21);
				if v22 and v23 == true then return fn7("lclosure-builtin"); end;
			end;
		end;
		if flag5 then
			for _, v21 in ipairs(tbl3) do
				local v22, v23, tbl7;
				if flag6 then
					local v24, v25 = _pcall(flag6, v21);
					v22 = _pcall;
					v23 = flag5;
					tbl7 = v24 and _type(v25) == "table" and v25 or {};
				else
					v22 = _pcall;
					v23 = flag5;
					tbl7 = {};
				end;
				if v22(v23, v21, tbl7) then return fn7("setfenv-builtin"); end;
			end;
		end;
		for _, v21 in ipairs({ "sub", "byte", "char", "format", "find", "gsub", "match", "lower", "rep" }) do
			if ("")[v21] == v6[v21] then continue; end;
			return fn7("string-metatable-mismatch");
		end;
		if flag7 then
			local v21, v22 = _pcall(flag7, "");
			if not v21 or _type(v22) ~= "table" then
				if fn11() and fn12() then return true; end;
				return false, v19;
			end;
			local v23, v24 = _pcall(flag7, v22);
			if not (v23 and v24 ~= nil) and _rawget(v22, "__index") == v6 then
				if fn11() and fn12() then return true; end;
				return false, v19;
			end;
		else
			local v21, v22 = _pcall(_getmetatable, "");
			if not v21 or _type(v22) ~= "table" or _rawget(v22, "__index") == v6 then
				if fn11() and fn12() then return true; end;
				return false, v19;
			end;
		end;
		return fn7("string-metatable");
	end;
	local v21;
	local fn14 = function()
		local v22 = os_clock();
		if _type(v22) ~= "number" or v22 ~= v22 then return fn7("timing"); end;
		repeat
			if v22 == math.huge then return fn7("timing"); end;
			if v22 < 0 or v21 and v22 < v21 then return fn7("timing"); end;
		until v22 >= -1;
		v21 = v22;
		return true;
	end;
	local fn15 = function()
		local v22 = _pcall(function()
			_pcall();
		end);
		local v23;
		if v22 then
			v23 = v22;
		else
			v23 = _pcall(function()
				_xpcall();
			end);
		end;
		if v23 or _pcall(string_byte, {}) or _pcall(table_concat, 1) or _pcall(bit32_bxor, {}) or _pcall(_rawget, 1, "a") then
			return fn7("pcall-behavior");
		end;
		local v24, v25 = _xpcall(function()
			_error("hdp-probe", 0);
		end, function()
			return 29;
		end);
		if v24 then return fn7("xpcall"); end;
		if v25 ~= 29 then return fn7("xpcall"); end;
		local v26 = string_rep("a", 128);
		local tbl7 = {
			"01", "02", "03", "04", "05", "06", "07", "08",
			"09", "0a", "0b", "0c", "0d", "0e", "0f", "10",
		};
		local flag10;
		if _tonumber("00ff", 16) == 255 then
			flag10 = _tonumber("zzzz", 16) ~= nil;
		else
			flag10 = true;
		end;
		if flag10 or string_sub("abcd", 2, 3) ~= "bc" or string_sub(v26, 1, 64) ~= string_rep("a", 64) or string_format("%04x", 43981) ~= "abcd"
			or string_rep("ff", 4) ~= "ffffffff" or table_concat({ "00", "ff", "ab" }) ~= "00ffab" or table_concat(tbl7) ~= "0102030405060708090a0b0c0d0e0f10"
			or bit32_bxor(85, 0xFF) ~= 170 or bit32_bor(bit32_lshift(18, 8), 52) ~= 4660
		then
			return fn7("crypto-behavior");
		end;
		if _rawget(_setmetatable({}, {
			__index = function()
				return 1;
			end,
		}), "a") ~= nil then
			return fn7("rawget-behavior");
		end;
		if flag4 then
			local v27, v28 = _pcall(flag4, function()
				return 1;
			end);
			if v27 and v28 ~= true then return fn7("spoofed-islclosure"); end;
		end;
		if flag5 and not _pcall(flag5, function()
			return 1;
		end, {}) then
			return fn7("spoofed-setfenv");
		end;
		if flag8 then
			local v27 = flag8(true);
			local v28 = _getmetatable(v27);
			if _type(v28) == "table" then
				local v29;
				for _, v30 in ipairs({ "__index", "__tostring", "__newindex", "__namecall", "__call", "__len" }) do
					v28[v30] = function()
						v29 = v30;
						return "";
					end;
				end;
				for _, v30 in ipairs({ "sub", "byte", "char", "format", "find", "gsub", "match", "lower", "rep" }) do
					if not _pcall(v6[v30], v27) and v29 == nil then continue; end;
					return fn7("dummy-proxy-trap");
				end;
			end;
		end;
		return true;
	end;
	local n3 = 133869383;
	local v22;
	return {
		begin = function(arg, arg2)
			local tbl7 = {};
			if n ~= 0 or v19 then
				return fn7("phase");
			elseif _type(arg) ~= "table" or #arg == 0 then
				return fn7("missing-request");
			end;
			local slot4 = #arg + 0;
			local slot1 = 1;
			local flag10 = false;
			local v23;
			if slot4 >= 1 then
				local n4 = 1;
				while true do
					local v24 = arg[n4];
					if _type(v24) ~= "function" or tbl7[v24] then
						return fn7("invalid-request-set");
					end;
					tbl7[v24] = true;
					if fn9(v24) ~= false then
						for i = slot1 + 1, slot4 do
							local v25 = arg[i];
							if _type(v25) ~= "function" or tbl7[v25] then
								return fn7("invalid-request-set");
							end;
							tbl7[v25] = true;
							fn9(v25);
						end;
						if v23 then return fn7(v23); end;
						tbl4 = {};
						if _type(arg2) == "table" then
							local slot10 = #arg2 + 0;
							local slot8 = 1;
							if slot10 >= 1 then
								local n5 = 1;
								while true do
									if _type(arg2[n5]) == "function" then
										tbl4[#tbl4 + 1] = arg2[n5];
									end;
									local n6 = slot8 + 1;
									slot8 = n6;
									if n6 > slot10 then break; end;
									n5 = n6;
								end;
							end;
						end;
						if v23 then return fn7(v23); end;
						for _, v25 in ipairs(tbl3) do
							if fn9(v25) == false then
								return fn7("native-function");
							end;
						end;
						if v23 then
							return fn7(v23);
						elseif typeof and typeof(game) == "Instance" then
							for _, v25 in ipairs(tbl6) do
								if fn9(v25) == false then
									return fn7("non-native-service");
								end;
							end;
						end;
						break;
					end;
					local n5 = slot1 + 1;
					slot1 = n5;
					if n5 > slot4 then
						flag10 = true;
						break;
					end;
					n4 = n5;
				end;
			else
				flag10 = true;
			end;
			if flag10 then
				if v23 then return fn7(v23); end;
				tbl4 = {};
				if _type(arg2) == "table" then
					local slot15 = #arg2 + 0;
					local slot13 = 1;
					if slot15 >= 1 then
						local n4 = 1;
						while true do
							if _type(arg2[n4]) == "function" then
								tbl4[#tbl4 + 1] = arg2[n4];
							end;
							local n5 = slot13 + 1;
							slot13 = n5;
							if n5 > slot15 then break; end;
							n4 = n5;
						end;
					end;
				end;
				if v23 then return fn7(v23); end;
				for _, v24 in ipairs(tbl3) do
					if fn9(v24) == false then return fn7("native-function"); end;
				end;
				if v23 then
					return fn7(v23);
				elseif typeof and typeof(game) == "Instance" then
					return fn7("non-native-request");
				end;
			end;
			if v23 then return fn7(v23); end;
			flag9 = _type(v18) == "function" and fn9(v18) == true;
			v20 = arg;
			v22 = tbl7;
			if not (fn13() and fn14() and fn15()) then return false, v19; end;
			n = 1;
			return true;
		end,
		watch = function(arg)
			local v23 = _type(arg);
			if v23 ~= "function" then return; end;
			local tbl7 = { fn = arg };
			if _type(v12) == "function" then
				local v24, v25, v26, v27 = _pcall(v12, arg, "sa");
				if v24 then
					if _type(v25) == "string" then
						tbl7.src = v25;
						tbl7.nparams = v26;
						tbl7.vararg = v27;
					end;
					if v23 then
						local v28 = _type(v13);
						if bit32.bxor(n3, 0x19568C74) == 514597683 then
							v23 = v28;
						else
							v23 = v28;
							n3 = bit32.bxor(n3, 0xEF76733D);
						end;
					else
						n3 = bit32.bxor(n3, 0xEF76733D);
					end;
				else
					local v28 = _type(v13);
					if bit32.bxor(n3, 0x19568C74) == 514597683 then
						v23 = v28;
					else
						v23 = v28;
						n3 = bit32.bxor(n3, 0xEF76733D);
					end;
				end;
			else
				local v24 = _type(v13);
				if bit32.bxor(n3, 0x19568C74) == 514597683 then
					v23 = v24;
				else
					v23 = v24;
					n3 = bit32.bxor(n3, 0xEF76733D);
				end;
			end;
			if v23 == "function" then
				local v24, v25 = _pcall(v13, arg);
				if v24 and _type(v25) == "table" then
					tbl7.giWhat = _rawget(v25, "what");
					tbl7.giParams = _rawget(v25, "numparams");
					tbl7.giVararg = _rawget(v25, "is_vararg");
				end;
			end;
			tbl5[#tbl5 + 1] = tbl7;
		end,
		watchService = function(arg)
			if _type(arg) == "function" then
				tbl6[#tbl6 + 1] = arg;
			end;
		end,
		check = function()
			if v19 or n ~= 1 then
				local v23 = v19;
				return fn7(v23 or "integrity-phase");
			elseif fn13() and fn14() and fn15() then
				return true;
			end;
			return false, v19;
		end,
		request = function(arg, arg2)
			if not (not v19 and n == 1 and v22 and v22[arg] == true and fn13() and fn14()) then
				return false, v19 or "request-phase";
			end;
			local v23, v24 = _pcall(arg, arg2);
			if not v19 and fn13() and fn14() then
				n2 += 1;
				return v23, v24;
			end;
			return false, v19 or "tampered-during-request";
		end,
		finish = function()
			if v19 or n ~= 1 or n2 < 1 then
				local v23 = v19;
				if v23 then
					fn7(v23);
					return false, v19;
				end;
				fn7("incomplete-flow");
			elseif fn13() and fn14() and fn15() then
				n = 2;
				return true;
			end;
			return false, v19;
		end,
		safeCall = _pcall,
		failure = function()
			return v19;
		end,
	};
end;
local v6 = fn6(44570856);
fn3(v6);
fn3(v6.begin);
fn3(v6.check);
fn3(v6.request);
fn3(v6.finish);
local ok, result, result2 = pcall(function()
	return game:GetService("HttpService"), game:GetService("Workspace");
end);
local fn7 = function()
	local fn8 = function()
		local _pairs = pairs;
		local _type = type;
		local _tostring = tostring;
		local _tonumber = tonumber;
		local v7 = _getmetatable;
		local _setmetatable = setmetatable;
		local _error = error;
		local _select = select;
		local math_floor = math.floor;
		local math_huge = math.huge;
		local string_rep = string.rep;
		local string_gsub = string.gsub;
		local string_sub = string.sub;
		local string_byte = string.byte;
		local string_char = string.char;
		local string_find = string.find;
		local string_len = string.len;
		local string_format = string.format;
		local string_match = string.match;
		local table_concat = table.concat;
		local tbl2 = { version = "dkjson 2.8" };
		local tbl3 = {};
		local v8;
		pcall(function()
			local v9 = v8("debug").getmetatable;
			if v9 then
				v7 = v9;
			end;
		end);
		tbl2.null = _setmetatable({}, {
			__tojson = function()
				return "null";
			end,
		});
		local fn9 = function(arg)
			local n = 0;
			local n2 = 0;
			local n3 = 0;
			for k, v9 in _pairs(arg) do
				if k == "n" and _type(v9) == "number" then
					if n2 < v9 then
						n = v9;
						n2 = v9;
					else
						n = v9;
					end;
					continue;
				end;
				if _type(k) ~= "number" or k < 1 or math_floor(k) ~= k then return false; end;
				if n2 < k then
					n2 = k;
				end;
				n3 += 1;
			end;
			if n2 > 10 and n < n2 and n3 * 2 < n2 then return false; end;
			return true, n2;
		end;
		local tbl4 = {
			["\""] = "\\\"",
			["\\"] = "\\\\",
			["\8"] = "\\b",
			["\12"] = "\\f",
			["\n"] = "\\n",
			["\r"] = "\\r",
			["\t"] = "\\t",
		};
		local fn10 = function(arg)
			local v9 = tbl4[arg];
			if v9 then return v9; end;
			local v10, v11, v12, v13 = string_byte(arg, 1, 4);
			local n = v10 or 0;
			local n2 = v11 or 0;
			local n3 = v12 or 0;
			local n4 = v13 or 0;
			if not (n <= 127) then
				if n >= 192 and n <= 223 and n2 >= 128 then
					n = (n - 192) * 64 + n2 - 128;
				elseif n >= 224 and n <= 239 and n2 >= 128 and n3 >= 128 then
					n = ((n - 224) * 64 + n2 - 128) * 64 + n3 - 128;
				else
					if not (n >= 240 and n <= 247 and n2 >= 128 and n3 >= 128 and n4 >= 128) then
						return "";
					end;
					n = (((n - 240) * 64 + n2 - 128) * 64 + n3 - 128) * 64 + n4 - 128;
				end;
			end;
			if n <= 65535 then
				return string_format("\\u%.4x", n);
			elseif not (n <= 1114111) then
				return "";
			end;
			local n5 = n - 0x10000;
			return string_format("\\u%.4x\\u%.4x", 55296 + math_floor(n5 / 1024), 56320 + n5 % 1024);
		end;
		local fn11 = function(arg, arg2, arg3)
			if not string_find(arg, arg2) then return arg; end;
			return string_gsub(arg, arg2, arg3);
		end;
		local fn12 = function(arg)
			local v9 = fn11(arg, "[%z\1-\31\"\\\127]", fn10);
			if string_find(v9, "[\194\216\220\225\226\239]") then
				v9 = fn11(fn11(fn11(fn11(fn11(fn11(fn11(fn11(v9, "\194[\128-\159\173]", fn10), "\216[\128-\132]", fn10), "\u{70F}", fn10), "\225\158[\180\181]", fn10), "\226\128[\140-\143\168-\175]", fn10), "\226\129[\160-\175]", fn10), "\u{FEFF}", fn10), "\239\191[\176-\191]", fn10);
			end;
			return "\"" .. v9 .. "\"";
		end;
		tbl2.quotestring = fn12;
		local fn13 = function(arg, arg2, arg3)
			local v9, v10 = string_find(arg, arg2, 1, true);
			if not v9 then return arg; end;
			return string_sub(arg, 1, v9 - 1) .. arg3 .. string_sub(arg, v10 + 1, -1);
		end;
		local v9, str7;
		local fn14 = function()
			v9 = string_match(_tostring(0.5), "([^05+])");
			str7 = "[^0-9%-%+eE" .. string_gsub(v9, "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0") .. "]+";
		end;
		fn14();
		local fn15 = function(arg)
			return fn13(fn11(_tostring(arg), str7, ""), v9, ".");
		end;
		local fn16 = function(arg)
			local v10 = _tonumber(fn13(arg, ".", v9));
			if v10 then return v10; end;
			fn14();
			return (_tonumber(fn13(arg, ".", v9)));
		end;
		local fn17 = function(arg, arg2, arg3)
			arg2[arg3 + 1] = "\n";
			arg2[arg3 + 2] = string_rep("  ", arg);
			return arg3 + 2;
		end;
		tbl2.addnewline = function(arg)
			if arg.indent then
				arg.bufferlen = fn17(arg.level or 0, arg.buffer, arg.bufferlen or #arg.buffer);
			end;
		end;
		local fn18;
		local fn19 = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
			local v10 = _type(arg);
			if v10 ~= "string" and v10 ~= "number" then
				return nil, "type '" .. v10 .. "' is not supported as a key by JSON.";
			end;
			if arg3 then
				arg7 += 1;
				arg6[arg7] = ",";
			end;
			local v11;
			if arg4 then
				v11 = fn17(arg5, arg6, arg7);
			else
				v11 = arg7;
			end;
			arg6[v11 + 1] = fn12(arg);
			arg6[v11 + 2] = ":";
			return fn18(arg2, arg4, arg5, arg6, v11 + 2, arg8, arg9, arg10);
		end;
		local fn20 = function(arg, arg2, arg3)
			local v10 = arg3.bufferlen;
			if _type(arg) == "string" then
				v10 += 1;
				arg2[v10] = arg;
			end;
			return v10;
		end;
		local fn21 = function(arg, arg2, arg3, arg4, arg5, arg6)
			local v10 = arg6 or arg;
			local v11 = arg3.exception;
			if not v11 then return nil, v10; end;
			arg3.bufferlen = arg5;
			local v12, v13 = v11(arg, arg2, arg3, v10);
			if v12 then
				return fn20(v12, arg4, arg3);
			elseif v13 then
				return nil, v13;
			end;
			return nil, v10;
		end;
		tbl2.encodeexception = function(arg, arg2, arg3, arg4)
			return fn12("<" .. arg4 .. ">");
		end;
		fn18 = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
			local v10 = _type(arg);
			local v11 = v7(arg);
			local flag4 = _type(v11) == "table" and v11;
			if flag4 then
				local v12 = flag4.__tojson;
				if v12 then
					if arg6[arg] then
						return fn21("reference cycle", arg, arg8, arg4, arg5);
					end;
					arg6[arg] = true;
					arg8.bufferlen = arg5;
					local v13, v14 = v12(arg, arg8);
					if not v13 then
						return fn21("custom encoder failed", arg, arg8, arg4, arg5, v14);
					end;
					arg6[arg] = nil;
					return fn20(v13, arg4, arg8);
				end;
			end;
			if arg == nil then
				local n = arg5 + 1;
				arg4[n] = "null";
				return n;
			elseif v10 == "number" then
				local n;
				if arg ~= arg or math_huge <= arg or math_huge <= -arg then
					n = arg5 + 1;
					arg4[n] = "null";
				else
					n = arg5 + 1;
					arg4[n] = fn15(arg);
				end;
				return n;
			elseif v10 == "boolean" then
				local n = arg5 + 1;
				if arg then
					arg4[n] = "true";
				else
					arg4[n] = "false";
				end;
				return n;
			elseif v10 == "string" then
				local n = arg5 + 1;
				arg4[n] = fn12(arg);
				return n;
			elseif v10 ~= "table" then
				return fn21("unsupported type", arg, arg8, arg4, arg5, "type '" .. v10 .. "' is not supported by JSON.");
			elseif arg6[arg] then
				return fn21("reference cycle", arg, arg8, arg4, arg5);
			end;
			arg6[arg] = true;
			local n = arg3 + 1;
			local v12, v13 = fn9(arg);
			local n2;
			if flag4 and flag4.__jsontype == "object" or not v12 then
				local n3 = arg5 + 1;
				arg4[n3] = "{";
				local v14 = flag4 and flag4.__jsonorder or arg7;
				if v14 then
					local tbl5 = {};
					local flag5 = false;
					for i = 1, #v14 do
						local v15 = v14[i];
						local v16 = arg[v15];
						if v16 ~= nil then
							tbl5[v15] = true;
							local v17, v18 = fn19(v15, v16, flag5, arg2, n, arg4, n3, arg6, arg7, arg8);
							if not v17 then return nil, v18; end;
							flag5 = true;
							n3 = v17;
						end;
					end;
					for k, v15 in _pairs(arg) do
						if not tbl5[k] then
							local v16, v17 = fn19(k, v15, flag5, arg2, n, arg4, n3, arg6, arg7, arg8);
							if not v16 then return nil, v17; end;
							flag5 = true;
							n3 = v16;
						end;
					end;
				else
					local flag5 = false;
					for k, v15 in _pairs(arg) do
						local v16, v17 = fn19(k, v15, flag5, arg2, n, arg4, n3, arg6, arg7, arg8);
						if not v16 then return nil, v17; end;
						flag5 = true;
						n3 = v16;
					end;
				end;
				if arg2 then
					n2 = fn17(n - 1, arg4, n3) + 1;
				else
					n2 = n3 + 1;
				end;
				arg4[n2] = "}";
			else
				local n3 = arg5 + 1;
				arg4[n3] = "[";
				for i = 1, v13 do
					local v14, v15 = fn18(arg[i], arg2, n, arg4, n3, arg6, arg7, arg8);
					if not v14 then
						return nil, v15;
					elseif i < v13 then
						n3 = v14 + 1;
						arg4[n3] = ",";
					else
						n3 = v14;
					end;
				end;
				n2 = n3 + 1;
				arg4[n2] = "]";
			end;
			arg6[arg] = nil;
			return n2;
		end;
		tbl2.encode = function(arg, arg2)
			local tbl5 = arg2 or {};
			local v10 = tbl5.buffer;
			local tbl6 = v10 or {};
			tbl5.buffer = tbl6;
			fn14();
			local v11, v12 = fn18(arg, tbl5.indent, tbl5.level or 0, tbl6, tbl5.bufferlen or 0, tbl5.tables or {}, tbl5.keyorder, tbl5);
			if not v11 then
				_error(v12, 2);
			elseif v10 == tbl6 then
				tbl5.bufferlen = v11;
				return true;
			else
				tbl5.bufferlen = nil;
				tbl5.buffer = nil;
				return table_concat(tbl6);
			end;
		end;
		local fn22 = function(arg, arg2)
			local n = 1;
			local n2 = 0;
			local v10 = string_find(arg, "\n", 1, true);
			while v10 and v10 < arg2 do
				n += 1;
				n2 = v10;
				v10 = string_find(arg, "\n", v10 + 1, true);
			end;
			return string_format("line %d, column %d", n, arg2 - n2);
		end;
		local fn23 = function(arg, arg2, arg3)
			return nil, string_len(arg) + 1, "unterminated " .. arg2 .. " at " .. fn22(arg, arg3);
		end;
		local fn24 = function(arg, arg2)
			while true do
				local v10 = string_find(arg, "%S", arg2);
				if not v10 then break; end;
				local v11 = string_sub(arg, v10, v10 + 1);
				if v11 == "\239\187" and string_sub(arg, v10 + 2, v10 + 2) == "\191" then
					arg2 = v10 + 3;
					continue;
				end;
				if v11 ~= "//" then
					if v11 ~= "/*" then return v10; end;
					local v12 = string_find(arg, "*/", v10 + 2);
					if v12 then
						arg2 = v12 + 2;
						continue;
					end;
					break;
				end;
				arg2 = string_find(arg, "[\n\r]", v10 + 2);
				if arg2 then continue; end;
				break;
			end;
			return nil;
		end;
		local tbl5 = {
			["\""] = "\"",
			["\\"] = "\\",
			["/"] = "/",
			b = "\8",
			f = "\12",
			n = "\n",
			r = "\r",
			t = "\t",
		};
		local fn25 = function(arg)
			if arg < 0 then
				return nil;
			elseif arg <= 127 then
				return string_char(arg);
			elseif arg <= 2047 then
				return string_char(192 + math_floor(arg / 64), 128 + math_floor(arg) % 64);
			elseif arg <= 65535 then
				return string_char(224 + math_floor(arg / 4096), 128 + math_floor(arg / 64) % 64, 128 + math_floor(arg) % 64);
			elseif not (arg <= 1114111) then
				return nil;
			end;
			return string_char(240 + math_floor(arg / 0x40000), 128 + math_floor(arg / 4096) % 64, 128 + math_floor(arg / 64) % 64, 128 + math_floor(arg) % 64);
		end;
		local fn26 = function(arg, arg2)
			local n = arg2 + 1;
			local tbl6 = {};
			local n2 = 0;
			while true do
				local v10 = string_find(arg, "[\"\\]", n);
				if not v10 then break; end;
				if n < v10 then
					n2 += 1;
					tbl6[n2] = string_sub(arg, n, v10 - 1);
				end;
				if string_sub(arg, v10, v10) ~= "\"" then
					local v11 = string_sub(arg, v10 + 1, v10 + 1);
					local v12;
					if v11 == "u" then
						local v13 = _tonumber(string_sub(arg, v10 + 2, v10 + 5), 16);
						if v13 then
							if v13 >= 55296 and v13 <= 56319 then
								if string_sub(arg, v10 + 6, v10 + 7) == "\\u" then
									local v14 = _tonumber(string_sub(arg, v10 + 8, v10 + 11), 16);
									if v14 and v14 >= 56320 and v14 <= 57343 then
										v12 = fn25((v13 - 55296) * 1024 + (v14 - 56320) + 0x10000);
										if v12 then
											n = v10 + 12;
										else
											n = v10 + 2;
											n2 += 1;
											tbl6[n2] = tbl5.u or "u";
											continue;
										end;
									else
										local v15 = fn25(v13);
										if v15 then
											n = v10 + 6;
											n2 += 1;
											tbl6[n2] = v15;
											continue;
										end;
										n = v10 + 2;
										n2 += 1;
										tbl6[n2] = tbl5.u or "u";
										continue;
									end;
								else
									v12 = fn25(v13);
									if v12 then
										n = v10 + 6;
									else
										n = v10 + 2;
										n2 += 1;
										tbl6[n2] = tbl5[v11] or v11;
										continue;
									end;
								end;
							else
								local v14 = fn25(v13);
								if v14 then
									n = v10 + 6;
									n2 += 1;
									tbl6[n2] = v14;
									continue;
								end;
								n = v10 + 2;
								n2 += 1;
								tbl6[n2] = tbl5.u or "u";
								continue;
							end;
						else
							n = v10 + 2;
							n2 += 1;
							tbl6[n2] = tbl5.u or "u";
							continue;
						end;
					else
						v12 = tbl5[v11] or v11;
						n = v10 + 2;
					end;
					n2 += 1;
					tbl6[n2] = v12;
					continue;
				end;
				local n3 = v10 + 1;
				if n2 ~= 1 then
					if n2 > 1 then return table_concat(tbl6), n3; end;
					return "", n3;
				end;
				return tbl6[1], n3;
			end;
			return fn23(arg, "string", arg2);
		end;
		local fn27;
		local fn28 = function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
			local tbl6 = {};
			local n = arg4 + 1;
			if arg == "object" then
				_setmetatable(tbl6, arg6);
			else
				_setmetatable(tbl6, arg7);
			end;
			local n2 = 0;
			local v10;
			while true do
				v10 = fn24(arg3, n);
				if not v10 then return fn23(arg3, arg, arg4); end;
				if string_sub(arg3, v10, v10) ~= arg2 then
					local v11, v12, v13 = fn27(arg3, v10, arg5, arg6, arg7);
					if v13 then return nil, v12, v13; end;
					n = fn24(arg3, v12);
					if n then
						local v14 = string_sub(arg3, n, n);
						if v14 == ":" then
							if v11 == nil then
								return nil, n, "cannot use nil as table index (at " .. fn22(arg3, n) .. ")";
							end;
							local v15 = fn24(arg3, n + 1);
							if not v15 then return fn23(arg3, arg, arg4); end;
							local v16, v17, v18 = fn27(arg3, v15, arg5, arg6, arg7);
							if v18 then return nil, v17, v18; end;
							tbl6[v11] = v16;
							n = fn24(arg3, v17);
							if not n then return fn23(arg3, arg, arg4); end;
							if string_sub(arg3, n, n) ~= "," then continue; end;
						else
							n2 += 1;
							tbl6[n2] = v11;
							if v14 ~= "," then continue; end;
						end;
						n += 1;
						continue;
					end;
					return fn23(arg3, arg, arg4);
				end;
				break;
			end;
			return tbl6, v10 + 1;
		end;
		fn27 = function(arg, arg2, arg3, arg4, arg5)
			local v10 = fn24(arg, arg2 or 1);
			if not v10 then
				return nil, string_len(arg) + 1, "no valid JSON value (reached the end)";
			end;
			local v11 = string_sub(arg, v10, v10);
			if not v11 or v11 == "{" then
				return fn28("object", "}", arg, v10, arg3, arg4, arg5);
			end;
			if v11 == "[" then
				return fn28("array", "]", arg, v10, arg3, arg4, arg5);
			end;
			if v11 == "\"" then return fn26(arg, v10); end;
			local v12, v13 = string_find(arg, "^%-?[%d%.]+[eE]?[%+%-]?%d*", v10);
			if v12 then
				local v14 = fn16(string_sub(arg, v12, v13));
				if v14 then return v14, v13 + 1; end;
			end;
			local v14, v15 = string_find(arg, "^%a%w*", v10);
			if v14 then
				local v16 = string_sub(arg, v14, v15);
				if v16 == "true" then
					return true, v15 + 1;
				elseif v16 == "false" then
					return false, v15 + 1;
				elseif v16 == "null" then
					return arg3, v15 + 1;
				end;
			end;
			return nil, v10, "no valid JSON value at " .. fn22(arg, v10);
		end;
		local fn29 = function(...)
			if not (_select("#", ...) > 0) then
				return { __jsontype = "object" }, { __jsontype = "array" };
			end;
			return ...;
		end;
		tbl2.decode = function(arg, arg2, arg3, ...)
			local v10, v11 = fn29(...);
			return fn27(arg, arg2, arg3, v10, v11);
		end;
		tbl2.use_lpeg = function()
			local v10 = v8("lpeg");
			if _type(v10.version) == "function" and v10.version() == "0.11" then
				_error("due to a bug in LPeg 0.11, it cannot be used for JSON matching");
			end;
			local v11 = v10.match;
			local v12 = v10.P;
			local v13 = v10.S;
			local v14 = v10.R;
			local fn30 = function(arg, arg2, arg3, arg4)
				if not arg4.msg then
					arg4.msg = arg3 .. " at " .. fn22(arg, arg2);
					arg4.pos = arg2;
				end;
				return false;
			end;
			local fn31 = function(arg)
				return v10.Cmt(v10.Cc(arg) * v10.Carg(2), fn30);
			end;
			local fn32 = function(arg, arg2, arg3, arg4)
				return fn30(arg, arg2 - 1, "unterminated " .. arg3, arg4);
			end;
			local n = v12("//") * (1 - v13("\n\r")) ^ 0;
			local n2 = v12("/*") * (1 - v12("*/")) ^ 0 * v12("*/");
			local n3 = (v13(" \n\r\t") + v12("\u{FEFF}") + n + n2) ^ 0;
			local fn33 = function(arg, arg2)
				return v10.Cmt(v10.Cc(arg2) * v10.Carg(2), fn32);
			end;
			local n4 = 1 - v13("\"\\\n\r");
			local n5 = v12("\\") * v10.C(v13("\"\\/bfnrt") + fn31("unsupported escape sequence", 150408204)) / tbl5;
			local v15 = v14("09", "af", "AF");
			local fn34 = function(arg)
				return fn25(_tonumber(arg, 16));
			end;
			local n6 = v12("\\u") * v10.C(v15 * v15 * v15 * v15);
			local n7 = v10.Cmt(n6 * n6, function(arg, arg2, arg3, arg4)
				local v16 = _tonumber(arg3, 16);
				local v17 = _tonumber(arg4, 16);
				if not (v16 >= 55296 and v16 <= 56319 and v17 >= 56320 and v17 <= 57343) then
					return false;
				end;
				return true, fn25((v16 - 55296) * 1024 + (v17 - 56320) + 0x10000);
			end) + n6 / fn34 + n5 + n4;
			local n8 = v12("\"") * (v10.Cs(n7 ^ 0) * v12("\"") + fn33(133498321, "string"));
			local n9 = v12("-") ^ -1 * (v12("0") + v14("19") * v14("09") ^ 0) * (v12(".") * v14("09") ^ 0) ^ -1 * (v13("eE") * v13("+-") ^ -1 * v14("09") ^ 1) ^ -1 / fn16 + n8 + (v12("true") * v10.Cc(true) + v12("false") * v10.Cc(false) + v12("null") * v10.Carg(1));
			local v16 = v10.Cmt;
			local n10;
			local n11 = v12("[") * v16(v10.Carg(1) * v10.Carg(2), function(arg, arg2, arg3, arg4)
				local tbl6 = {};
				local n11 = 0;
				local v17 = arg2;
				while true do
					local v18, v19, v20 = v11(n10, arg, v17, arg3, arg4);
					if v19 == "end" then break; end;
					if v19 ~= "cont" then
						if v19 == "last" then
							tbl6[n11 + 1] = v18;
							return v20, _setmetatable(tbl6, arg4.arraymeta);
						end;
						return v20, _setmetatable(tbl6, arg4.arraymeta);
					end;
					n11 += 1;
					tbl6[n11] = v18;
					v17 = v20;
				end;
				return fn32(arg, arg2, "array", arg4);
			end);
			local v17 = v10.Cmt;
			local n12;
			local n13 = n3 * (n11 + v12("{") * v17(v10.Carg(1) * v10.Carg(2), function(arg, arg2, arg3, arg4)
				local tbl6 = {};
				local v18 = arg2;
				while true do
					local v19, v20, v21;
					v19, v20, v21, v18 = v11(n12, arg, v18, arg3, arg4);
					if v21 == "end" then break; end;
					if v21 ~= "cont" then
						if v21 ~= "last" then
							if v21 ~= "cont" then
								return v18, _setmetatable(tbl6, arg4.objectmeta);
							end;
							continue;
						end;
						tbl6[v19] = v20;
						return v18, _setmetatable(tbl6, arg4.objectmeta);
					end;
					tbl6[v19] = v20;
				end;
				return fn32(arg, arg2, "object", arg4);
			end) + n9);
			local n14 = n13 + n3 * fn31("value expected", 150408204);
			local n15 = n8 + fn31("key expected", 150408204);
			local n16 = v12(-1) * v10.Cc("end");
			local v18 = fn31("invalid JSON", 150408204);
			n10 = (n13 * n3 * (v12(",") * v10.Cc("cont") + v12("]") * v10.Cc("last") + n16 + v18) + v10.Cc(nil) * (v12("]") * v10.Cc("empty") + n16 + v18)) * v10.Cp();
			local v19 = v10.Cg(n3 * n15 * n3 * (v12(":") + fn31("colon expected", 150408204)) * n14);
			n12 = (v10.Cc(nil) * v10.Cc(nil) * v12("}") * v10.Cc("empty") + n16 + (v19 * n3 * (v12(",") * v10.Cc("cont") + v12("}") * v10.Cc("last") + n16 + v18) + v18)) * v10.Cp();
			local n17 = n14 * v10.Cp();
			tbl3.version = tbl2.version;
			tbl3.encode = tbl2.encode;
			tbl3.null = tbl2.null;
			tbl3.quotestring = tbl2.quotestring;
			tbl3.addnewline = tbl2.addnewline;
			tbl3.encodeexception = tbl2.encodeexception;
			tbl3.using_lpeg = true;
			tbl3.decode = function(arg, arg2, arg3, ...)
				local v20, v21 = fn29(...);
				local tbl6 = { objectmeta = v20, arraymeta = v21 };
				local v22, v23 = v11(n17, arg, arg2, arg3, tbl6);
				if not tbl6.msg then return v22, v23; end;
				return nil, tbl6.pos, tbl6.msg;
			end;
			tbl2.use_lpeg = function()
				return tbl3;
			end;
			tbl3.use_lpeg = tbl2.use_lpeg;
			return tbl3;
		end;
		return tbl2;
	end;
	local v7 = fn8(294210733);
	local fn9 = function()
		return function(arg, arg2)
			local _type = type;
			local _error = error;
			local _pairs = pairs;
			local _setmetatable = setmetatable;
			local string_sub = string.sub;
			local string_byte = string.byte;
			local string_find = string.find;
			local string_match = string.match;
			local tbl2 = { __jsontype = "object" };
			local tbl3 = { __jsontype = "array" };
			local fn10 = function()
				_error("JSON_INVALID", 0);
			end;
			local fn11 = function(arg3)
				local n = 1;
				if #arg3 < 1 then return; end;
				local v8, v9, v10, v11 = string_byte(arg3, 1, 4);
				while true do
					local fn12 = function(arg4, arg5)
						return arg5 and arg5 >= 128 and arg5 <= 191;
					end;
					if v8 < 128 then
						n += 1;
					elseif v8 >= 194 and v8 <= 223 then
						if fn12(235545298, v9) then
							n += 2;
						elseif v8 >= 224 then
							if fn12(235545298, v10) and (v8 ~= 224 or v9 >= 160) and (v8 ~= 237 or v9 < 160) then
								n += 3;
							elseif v8 >= 240 and (v8 ~= 244 or v9 < 144) then
								n += 4;
							else
								fn10();
							end;
						else
							fn10();
						end;
					elseif v8 >= 224 and v8 <= 239 then
						if fn12(235545298, v9) then
							if fn12(235545298, v10) and (v8 ~= 224 or v9 >= 160) and (v8 ~= 237 or v9 < 160) then
								n += 3;
							elseif v8 >= 240 and (v8 ~= 244 or v9 < 144) then
								n += 4;
							else
								fn10();
							end;
						else
							fn10();
						end;
					elseif v8 >= 240 and v8 <= 244 and fn12(235545298, v9) and fn12(235545298, v10) and fn12(235545298, v11)
						and (v8 ~= 240 or v9 >= 144) and (v8 ~= 244 or v9 < 144)
					then
						n += 4;
					else
						fn10();
					end;
					if n > #arg3 then break; end;
					v8, v9, v10, v11 = string_byte(arg3, n, n + 3);
				end;
			end;
			local tbl4 = {
				encode = function(arg3)
					local tbl4 = {};
					local n = 0;
					local function fn12(arg4)
						n = 1;
						if arg4 ~= arg.null and _type(arg4) ~= "boolean" then
							if _type(arg4) ~= "number" then
								if _type(arg4) ~= "string" then
									if _type(arg4) ~= "table" or tbl4[arg4] then
										fn10();
									end;
									local v8 = _getmetatable(arg4);
									if v8 and v8 ~= tbl2 and v8 ~= tbl3 then
										fn10();
									end;
									tbl4[arg4] = true;
									local tbl5 = {};
									local n2 = 0;
									local n3 = 0;
									local n4 = 0;
									for k, v9 in _pairs(arg4) do
										if _type(k) == "number" and k >= 1 and k == math.floor(k) then
											n2 += 1;
											n3 = math.max(n3, k);
										elseif _type(k) == "string" then
											n4 += 1;
											fn12(k, 1, 253400373);
										else
											fn10();
										end;
										tbl5[k] = fn12(v9, 1, 253400373);
									end;
									if n3 ~= n2 or n2 > 0 and n4 > 0 or v8 == tbl2 and n2 > 0 or v8 == tbl3 and n4 > 0
									then
										fn10();
									end;
									tbl4[arg4] = nil;
									if not v8 then
										if n2 <= 0 then return _setmetatable(tbl5, tbl2); end;
										v8 = tbl3 or tbl2;
									end;
									return _setmetatable(tbl5, v8);
								end;
								n += #arg4;
								if n > 8192 then
									fn10();
								end;
								fn11(arg4);
								return arg4;
							end;
							if arg4 ~= arg4 or arg4 == math.huge or arg4 == -math.huge then
								fn10();
								return arg4;
							end;
						end;
						return arg4;
					end;
					local v8 = arg.encode(fn12(arg3, 0, 253400373));
					if #v8 > 8192 then
						fn10();
					end;
					return v8;
				end,
				decode = function(arg3)
					if _type(arg3) ~= "string" or #arg3 > 8192 then
						fn10();
					end;
					fn11(arg3);
					local n = 1;
					local n2 = #arg3;
					local fn12 = function(arg4)
						while n <= n2 and string_find(" \t\r\n", string_sub(arg3, n, n), 1, true) do
							n += 1;
						end;
					end;
					local fn13 = function(arg4)
						if string_sub(arg3, n, n) ~= "\"" then
							fn10();
						end;
						local v8 = n;
						n = n + 1;
						while n <= n2 do
							local v9 = string_sub(arg3, n, n);
							if v9 ~= "\"" then
								if string_byte(v9) < 32 then
									fn10();
								end;
								if v9 == "\\" then
									local v10 = string_sub(arg3, n + 1, n + 1);
									if v10 ~= "u" then
										if v10 ~= "" and string_find("\"\\/bfnrt", v10, 1, true) then
											n += 2;
										else
											fn10();
										end;
										continue;
									end;
									local v11 = string_sub(arg3, n + 2, n + 5);
									if #v11 ~= 4 or string_find(v11, "[^0-9a-fA-F]") then
										fn10();
									end;
									local v12 = tonumber(v11, 16);
									n += 6;
									if v12 >= 55296 and v12 <= 56319 then
										local v13 = string_sub(arg3, n + 2, n + 5);
										if string_sub(arg3, n, n + 1) ~= "\\u" or #v13 ~= 4 or string_find(v13, "[^0-9a-fA-F]") then
											fn10();
										end;
										local v14 = tonumber(v13, 16);
										if v14 < 56320 or v14 > 57343 then
											fn10();
										end;
										n += 6;
									elseif v12 >= 56320 and v12 <= 57343 then
										fn10();
									end;
									continue;
								end;
								n += 1;
								continue;
							end;
							n += 1;
							return string_sub(arg3, v8, n - 1);
						end;
						fn10();
					end;
					local function fn14(arg4, arg5)
						fn12(325678871);
						local v8 = string_sub(arg3, n, n);
						if v8 == "\"" then
							fn13(489911741);
							return 243892055;
						elseif v8 == "{" or v8 == "[" then
							if arg5 >= 16 then
								fn10();
							end;
							local flag4 = v8 == "{";
							local tbl4 = {};
							local str7 = flag4 and "}" or "]";
							n += 1;
							fn12(325678871);
							if string_sub(arg3, n, n) == str7 then
								n += 1;
								return 243892055;
							end;
							while true do
								if not flag4 then
									while true do
										fn14(227481092, arg5 + 1);
										fn12(325678871);
										local v9 = string_sub(arg3, n, n);
										n += 1;
										if v9 == str7 then
											return 243892055;
										elseif v9 == "," then
											break;
										end;
										fn10();
									end;
									continue;
								end;
								local flag5;
								repeat
									fn12(325678871);
									local v9 = arg.decode(fn13(489911741));
									if tbl4[v9] then
										fn10();
									end;
									tbl4[v9] = true;
									fn12(325678871);
									if string_sub(arg3, n, n) ~= ":" then
										fn10();
									end;
									n += 1;
									while true do
										fn14(227481092, arg5 + 1);
										fn12(325678871);
										local v10 = string_sub(arg3, n, n);
										n += 1;
										if v10 == str7 then
											return 243892055;
										elseif v10 == "," then
											flag5 = true;
											break;
										end;
										fn10();
										if flag4 then break; end;
									end;
								until flag5;
							end;
						end;
						for _, v9 in ipairs({ "true", "false", "null" }) do
							if string_sub(arg3, n, n + #v9 - 1) == v9 then
								n += #v9;
								return 243892055;
							end;
						end;
						local v9 = n;
						if v8 == "-" then
							n += 1;
						end;
						local v10 = string_sub(arg3, n, n);
						if v10 == "0" then
							n += 1;
						elseif string_match(v10, "[1-9]") then
							repeat
								n += 1;
							until not string_match(string_sub(arg3, n, n), "%d");
						else
							fn10();
						end;
						if string_sub(arg3, n, n) == "." then
							n += 1;
							if not string_match(string_sub(arg3, n, n), "%d") then
								fn10();
							end;
							repeat
								n += 1;
							until not string_match(string_sub(arg3, n, n), "%d");
						end;
						local v11 = string_sub(arg3, n, n);
						if v11 == "e" or v11 == "E" then
							n += 1;
							local v12 = string_sub(arg3, n, n);
							if v12 == "+" or v12 == "-" then
								n += 1;
							end;
							if not string_match(string_sub(arg3, n, n), "%d") then
								fn10();
							end;
							repeat
								n += 1;
							until not string_match(string_sub(arg3, n, n), "%d");
						end;
						local v12 = tonumber(string_sub(arg3, v9, n - 1));
						if not (v12 and v12 ~= math.huge and v12 ~= -math.huge) then
							fn10();
						end;
						return 243892055;
					end;
					bit32.bxor(fn14(227481092, 0), 0x1DE00840);
					fn12(0x10000);
					if n <= n2 then
						fn10();
					end;
					local v8, v9, v10 = arg.decode(arg3, 1, arg.null, tbl2, tbl3);
					if v10 then
						fn10();
					end;
					return v8;
				end,
				null = arg.null,
			};
			local n = 262671899;
			n = bit32.bxor(n, bit32.bxor(arg2, 0x13D41609));
			tbl4.object = function(arg3)
				local v8 = table.pack(_setmetatable(arg3 or {}, tbl2));
				if bit32.bxor(n, 0x1B1DFA03) == 294074098 then
					n = bit32.bxor(n, 0xBB47EC3F);
				end;
				return table.unpack(v8, 1, v8.n);
			end;
			tbl4.array = function(arg3)
				return _setmetatable(arg3 or {}, tbl3);
			end;
			return tbl4;
		end;
	end;
	local v8 = fn9(12355388)(v7, 142088802);
	local v9 = _getmetatable(v8.object());
	return function(arg)
		local v10 = v8.decode(arg);
		if type(v10) ~= "table" or _getmetatable(v10) ~= v9 then
			error("Invalid whitelist JSON object.", 0);
		end;
		return setmetatable(v10, nil);
	end;
end;
local v7 = fn7(515090781);
local fn8 = function()
	local flag4 = ok and result ~= nil;
	if not flag4 then return flag4; end;
	local flag5 = result2 ~= nil;
	if not flag5 then
		return flag5;
	elseif type(result.JSONEncode) ~= "function" or type(result.GenerateGUID) ~= "function" or type(result2.GetServerTimeNow) ~= "function"
		or type(task) ~= "table" or type(task.spawn) ~= "function"
	then
		return false;
	end;
	return type(task.wait) == "function";
end;
if not fn8() then
	_warn("[Chuoi Hub] Required HTTP, JSON, task or server clock API is unavailable.");
	return false;
end;
local tbl2 = {};
local fn9 = function(arg)
	if type(arg) == "function" then
		for _, v8 in ipairs(tbl2) do
			if v8 ~= arg then continue; end;
			return;
		end;
		tbl2[#tbl2 + 1] = arg;
	end;
end;
fn9(request, 370836066);
fn9(http_request, 370836066);
fn9(type(syn) == "table" and syn.request, 370836066);
fn9(type(http) == "table" and http.request, 370836066);
if #tbl2 == 0 then
	_warn("[Chuoi Hub] Executor HTTP request API is unavailable.");
	return false;
end;
local v8 = _rawget(v3, "__BANANA_HDP_STATE");
local v9;
if type(v8) == "table" and _getmetatable(v8) == nil then
	v9 = v8;
else
	local tbl3 = {};
	_rawset(v3, "__BANANA_HDP_STATE", tbl3);
	v9 = tbl3;
end;
local v10 = _rawget(v9, "route:farmfruit");
if type(v10) == "table" and _rawget(v10, "game") == game then
	local v11 = _rawget(v10, "startedAt");
	if _rawget(v10, "ready") == true or fn(v11) and v11 <= v2 and v2 - v11 < 45 then
		return false;
	end;
end;
local tbl3 = { game = game, startedAt = v2 };
_rawset(v9, "route:farmfruit", tbl3);
local n = v2 + 45;
local flag4 = false;
local n2 = 0;
local n3 = 0;
local v11;
local fn10 = function(arg)
	flag4 = false;
	v11 = nil;
	if _rawget(v9, str2) == tbl3 then
		_rawset(v9, str2, nil);
	end;
	_warn(str6 .. tostring(arg or "Whitelist authorization failed."));
	return false;
end;
local fn11 = function()
	local tbl4 = {};
	local fn12 = function(arg)
		local tbl5 = {};
		local v12 = setmetatable({}, tbl5);
		tbl5.__index = function(arg2, arg3)
			local v13 = arg(arg3);
			v12[arg3] = v13;
			return v13;
		end;
		return v12;
	end;
	local fn13 = function(arg, arg2, arg3)
		return function(arg4, arg5)
			local n4 = 0;
			local n5 = 1;
			while arg4 ~= 0 and arg5 ~= 0 do
				local n6 = arg4 % arg3;
				local n7 = arg5 % arg3;
				n4 += arg2[n6][n7] * n5;
				arg4 = (arg4 - n6) / arg3;
				arg5 = (arg5 - n7) / arg3;
				n5 *= arg3;
			end;
			return n4 + (arg4 + arg5) * n5;
		end;
	end;
	local v12 = (function(arg, arg2)
		local v12 = fn13(260537618, arg2, 2);
		local v13 = fn12(function(arg3)
			return fn12(function(arg4)
				return v12(arg3, arg4);
			end);
		end);
		return fn13(260537618, v13, 2 ^ (arg2.n or 1));
	end)(446153843, { [0] = { [0] = 0, 1 }, { [0] = 1, 0 }, n = 4 });
	local function fn14(arg, arg2, arg3, ...)
		if arg2 then
			local v13 = v12(arg % 0x100000000, arg2 % 0x100000000);
			if not arg3 then return v13; end;
			return (fn14(v13, arg3, ...));
		elseif not arg then
			return 0;
		end;
		return arg % 0x100000000;
	end;
	local fn15 = function(arg, arg2, arg3, ...)
		if arg2 then
			local n4 = arg % 0x100000000;
			local n5 = arg2 % 0x100000000;
			local n6 = (n4 + n5 - v12(n4, n5)) / 2;
			if not arg3 then return n6; end;
			return (bit32_band(n6, arg3, ...));
		elseif not arg then
			return 0xFFFFFFFF;
		end;
		return arg % 0x100000000;
	end;
	local fn16 = function(arg)
		return (-1 - arg) % 0x100000000;
	end;
	local fn17 = function(arg, arg2)
		if arg2 < 0 then return lshift(arg, -arg2); end;
		return math.floor(arg % 0x100000000 / 2 ^ arg2);
	end;
	local fn18 = function(arg, arg2)
		if arg2 > 31 or arg2 < -31 then return 0; end;
		return fn17(arg % 0x100000000, arg2);
	end;
	local fn19 = function(arg, arg2)
		if arg2 < 0 then return fn18(arg, -arg2); end;
		return arg * 2 ^ arg2 % 0x100000000;
	end;
	local fn20 = function(arg, arg2)
		local n4 = arg % 0x100000000;
		local n5 = arg2 % 32;
		local v13 = fn15(n4, 2 ^ n5 - 1);
		return fn18(n4, n5) + fn19(v13, 32 - n5);
	end;
	local fn21, fn22, fn23, v13, v14, tbl5;
	local fn24, fn25, fn26;
	if not (bit32 and bit32.band) then
		v13 = fn16;
		v14 = fn20;
		tbl5 = {
			0x428A2F98, 0x71374491, 0xB5C0FBCF, 0xE9B5DBA5, 0x3956C25B, 0x59F111F1, 0x923F82A4, 0xAB1C5ED5,
			0xD807AA98, 0x12835B01, 0x243185BE, 0x550C7DC3, 0x72BE5D74, 0x80DEB1FE, 0x9BDC06A7, 0xC19BF174,
			0xE49B69C1, 0xEFBE4786, 0x0FC19DC6, 0x240CA1CC, 0x2DE92C6F, 0x4A7484AA, 0x5CB0A9DC, 0x76F988DA,
			0x983E5152, 0xA831C66D, 0xB00327C8, 0xBF597FC7, 0xC6E00BF3, 0xD5A79147, 0x06CA6351, 0x14292967,
			0x27B70A85, 0x2E1B2138, 0x4D2C6DFC, 0x53380D13, 0x650A7354, 0x766A0ABB, 0x81C2C92E, 0x92722C85,
			0xA2BFE8A1, 0xA81A664B, 0xC24B8B70, 0xC76C51A3, 0xD192E819, 0xD6990624, 0xF40E3585, 0x106AA070,
			0x19A4C116, 0x1E376C08, 0x2748774C, 0x34B0BCB5, 0x391C0CB3, 0x4ED8AA4A, 0x5B9CCA4F, 0x682E6FF3,
			0x748F82EE, 0x78A5636F, 0x84C87814, 0x8CC70208, 0x90BEFFFA, 0xA4506CEB, 0xBEF9A3F7, 0xC67178F2,
		};
		fn24 = function(arg)
			return (string.gsub(arg, ".", function(arg2)
				return string.format("%02x", string.byte(arg2));
			end));
		end;
		fn25 = function(arg, arg2)
			local str7 = "";
			for i = 1, arg2 do
				local n4 = arg % 256;
				str7 = string.char(n4) .. str7;
				arg = (arg - n4) / 256;
			end;
			return str7;
		end;
		fn26 = function(arg, arg2)
			local n4 = arg2 + 3 + 0;
			local n5 = arg2 - 1 + 1;
			if not (n5 <= n4) then return 0; end;
			local v15 = n5;
			local n6 = 0;
			local n7;
			while true do
				n7 = n6 + string.byte(arg, v15);
				n5 += 1;
				if not (n5 <= n4) then break; end;
				v15 = n5;
				n6 = n7 * 256;
			end;
			return n7;
		end;
		fn21 = function(arg, arg2)
			local v15 = fn25(8 * arg2, 8);
			local str7 = arg .. "\128" .. string.rep("\0", (64 - (arg2 + 9) % 64) % 64) .. v15;
			assert(#str7 % 64 == 0);
			return str7;
		end;
		fn22 = function(arg)
			arg[1] = 1779033703;
			arg[2] = 0xBB67AE85;
			arg[3] = 1013904242;
			arg[4] = 0xA54FF53A;
			arg[5] = 1359893119;
			arg[6] = 0x9B05688C;
			arg[7] = 528734635;
			arg[8] = 1541459225;
			return arg;
		end;
		fn23 = function(arg, arg2, arg3)
			local tbl6 = {};
			for i = 1, 16 do
				tbl6[i] = fn26(arg, arg2 + (i - 1) * 4);
			end;
			for i = 17, 64 do
				local v15 = tbl6[i - 15];
				local v16 = fn14(v14(v15, 7), v14(v15, 18), fn18(v15, 3));
				local v17 = tbl6[i - 2];
				tbl6[i] = tbl6[i - 16] + v16 + tbl6[i - 7] + fn14(v14(v17, 17), v14(v17, 19), fn18(v17, 10));
			end;
			local n4 = arg3[1];
			local v15 = arg3[2];
			local v16 = arg3[3];
			local v17 = arg3[4];
			local v18 = arg3[5];
			local v19 = arg3[6];
			local v20 = arg3[7];
			local v21 = arg3[8];
			for i = 1, 64 do
				local v22 = fn14;
				local n5 = fn14(v14(n4, 2), v14(n4, 13), v14(n4, 22)) + v22(fn15(n4, v15), fn15(n4, v16), fn15(v15, v16));
				local v23 = fn14;
				local v24 = fn15;
				local v25 = tbl5[i];
				local n6 = v21 + fn14(v14(v18, 6), v14(v18, 11), v14(v18, 25)) + v23(fn15(v18, v19), v24(v13(v18), v20)) + v25 + tbl6[i];
				local n7 = v17 + n6;
				v21 = v20;
				v17 = v16;
				v20 = v19;
				v16 = v15;
				v19 = v18;
				v15 = n4;
				v18 = n7;
				n4 = n6 + n5;
			end;
			arg3[1] = fn15(arg3[1] + n4);
			arg3[2] = fn15(arg3[2] + v15);
			arg3[3] = fn15(arg3[3] + v16);
			arg3[4] = fn15(arg3[4] + v17);
			arg3[5] = fn15(arg3[5] + v18);
			arg3[6] = fn15(arg3[6] + v19);
			arg3[7] = fn15(arg3[7] + v20);
			arg3[8] = fn15(arg3[8] + v21);
		end;
		tbl4.sha256 = function(arg)
			local v15 = fn21(arg, #arg);
			local v16 = fn22({});
			for i = 1, #v15, 64 do
				fn23(v15, i, v16);
			end;
			return fn24(fn25(v16[1], 4) .. fn25(v16[2], 4) .. fn25(v16[3], 4) .. fn25(v16[4], 4) .. fn25(v16[5], 4) .. fn25(v16[6], 4) .. fn25(v16[7], 4) .. fn25(v16[8], 4));
		end;
		return tbl4;
	elseif bit32.rrotate then
		fn14 = bit32.bxor;
		fn15 = bit32.band;
		fn18 = bit32.rshift;
		fn19 = bit32.lshift;
		v13 = bit32.bnot;
		v14 = bit32.rrotate;
	else
		v13 = fn16;
		v14 = fn20;
	end;
	tbl5 = {
		0x428A2F98, 0x71374491, 0xB5C0FBCF, 0xE9B5DBA5, 0x3956C25B, 0x59F111F1, 0x923F82A4, 0xAB1C5ED5,
		0xD807AA98, 0x12835B01, 0x243185BE, 0x550C7DC3, 0x72BE5D74, 0x80DEB1FE, 0x9BDC06A7, 0xC19BF174,
		0xE49B69C1, 0xEFBE4786, 0x0FC19DC6, 0x240CA1CC, 0x2DE92C6F, 0x4A7484AA, 0x5CB0A9DC, 0x76F988DA,
		0x983E5152, 0xA831C66D, 0xB00327C8, 0xBF597FC7, 0xC6E00BF3, 0xD5A79147, 0x06CA6351, 0x14292967,
		0x27B70A85, 0x2E1B2138, 0x4D2C6DFC, 0x53380D13, 0x650A7354, 0x766A0ABB, 0x81C2C92E, 0x92722C85,
		0xA2BFE8A1, 0xA81A664B, 0xC24B8B70, 0xC76C51A3, 0xD192E819, 0xD6990624, 0xF40E3585, 0x106AA070,
		0x19A4C116, 0x1E376C08, 0x2748774C, 0x34B0BCB5, 0x391C0CB3, 0x4ED8AA4A, 0x5B9CCA4F, 0x682E6FF3,
		0x748F82EE, 0x78A5636F, 0x84C87814, 0x8CC70208, 0x90BEFFFA, 0xA4506CEB, 0xBEF9A3F7, 0xC67178F2,
	};
	fn24 = function(arg)
		return (string.gsub(arg, ".", function(arg2)
			return string.format("%02x", string.byte(arg2));
		end));
	end;
	fn25 = function(arg, arg2)
		local str7 = "";
		for i = 1, arg2 do
			local n4 = arg % 256;
			str7 = string.char(n4) .. str7;
			arg = (arg - n4) / 256;
		end;
		return str7;
	end;
	fn26 = function(arg, arg2)
		local n4 = arg2 + 3 + 0;
		local n5 = arg2 - 1 + 1;
		if not (n5 <= n4) then return 0; end;
		local v15 = n5;
		local n6 = 0;
		local n7;
		while true do
			n7 = n6 + string.byte(arg, v15);
			n5 += 1;
			if not (n5 <= n4) then break; end;
			v15 = n5;
			n6 = n7 * 256;
		end;
		return n7;
	end;
	fn21 = function(arg, arg2)
		local v15 = fn25(8 * arg2, 8);
		local str7 = arg .. "\128" .. string.rep("\0", (64 - (arg2 + 9) % 64) % 64) .. v15;
		assert(#str7 % 64 == 0);
		return str7;
	end;
	fn22 = function(arg)
		arg[1] = 1779033703;
		arg[2] = 0xBB67AE85;
		arg[3] = 1013904242;
		arg[4] = 0xA54FF53A;
		arg[5] = 1359893119;
		arg[6] = 0x9B05688C;
		arg[7] = 528734635;
		arg[8] = 1541459225;
		return arg;
	end;
	fn23 = function(arg, arg2, arg3)
		local tbl6 = {};
		for i = 1, 16 do
			tbl6[i] = fn26(arg, arg2 + (i - 1) * 4);
		end;
		for i = 17, 64 do
			local v15 = tbl6[i - 15];
			local v16 = fn14(v14(v15, 7), v14(v15, 18), fn18(v15, 3));
			local v17 = tbl6[i - 2];
			tbl6[i] = tbl6[i - 16] + v16 + tbl6[i - 7] + fn14(v14(v17, 17), v14(v17, 19), fn18(v17, 10));
		end;
		local n4 = arg3[1];
		local v15 = arg3[2];
		local v16 = arg3[3];
		local v17 = arg3[4];
		local v18 = arg3[5];
		local v19 = arg3[6];
		local v20 = arg3[7];
		local v21 = arg3[8];
		for i = 1, 64 do
			local v22 = fn14;
			local n5 = fn14(v14(n4, 2), v14(n4, 13), v14(n4, 22)) + v22(fn15(n4, v15), fn15(n4, v16), fn15(v15, v16));
			local v23 = fn14;
			local v24 = fn15;
			local v25 = tbl5[i];
			local n6 = v21 + fn14(v14(v18, 6), v14(v18, 11), v14(v18, 25)) + v23(fn15(v18, v19), v24(v13(v18), v20)) + v25 + tbl6[i];
			local n7 = v17 + n6;
			v21 = v20;
			v17 = v16;
			v20 = v19;
			v16 = v15;
			v19 = v18;
			v15 = n4;
			v18 = n7;
			n4 = n6 + n5;
		end;
		arg3[1] = fn15(arg3[1] + n4);
		arg3[2] = fn15(arg3[2] + v15);
		arg3[3] = fn15(arg3[3] + v16);
		arg3[4] = fn15(arg3[4] + v17);
		arg3[5] = fn15(arg3[5] + v18);
		arg3[6] = fn15(arg3[6] + v19);
		arg3[7] = fn15(arg3[7] + v20);
		arg3[8] = fn15(arg3[8] + v21);
	end;
	tbl4.sha256 = function(arg)
		local v15 = fn21(arg, #arg);
		local v16 = fn22({});
		for i = 1, #v15, 64 do
			fn23(v15, i, v16);
		end;
		return fn24(fn25(v16[1], 4) .. fn25(v16[2], 4) .. fn25(v16[3], 4) .. fn25(v16[4], 4) .. fn25(v16[5], 4) .. fn25(v16[6], 4) .. fn25(v16[7], 4) .. fn25(v16[8], 4));
	end;
	return tbl4;
end;
local v12 = fn11();
fn3(v12);
fn3(v12.sha256);
local fn12 = function(arg)
	if fn2(arg, 512) then
		local tbl4 = {};
		for i = 1, 128 do
			local n4 = #arg - (i - 1) * 4;
			tbl4[i] = tonumber(arg:sub(n4 - 3, n4), 16);
		end;
		if tbl4[1] % 2 ~= 0 and not (tbl4[128] < 32768) then
			local v13 = tbl4[1];
			local n4 = 0x10000;
			local n5 = 1;
			local n6 = 0;
			if v13 ~= 0 then
				repeat
					local v14 = math.floor(n4 / v13);
					local n7 = n6 - v14 * n5;
					local n8 = n4 - v14 * v13;
					n4 = v13;
					n6 = n5;
					v13 = n8;
					n5 = n7;
				until v13 == 0;
				if n4 == 1 then
					local n7 = (0x10000 - n6 % 0x10000) % 0x10000;
					local fn13 = function(arg2, arg3)
						for i = 128, 1, -1 do
							if arg2[i] ~= arg3[i] then
								if arg2[i] < arg3[i] then return -1; end;
								return 1;
							end;
						end;
						return 0;
					end;
					local fn14 = function(arg2, arg3)
						local n8 = 0;
						for i = 1, 128 do
							local n9 = arg2[i] - arg3[i] - n8;
							if n9 < 0 then
								n9 += 0x10000;
								n8 = 1;
							else
								n8 = 0;
							end;
							arg2[i] = n9;
						end;
					end;
					local tbl5 = { 1 };
					for i = 2, 128 do
						tbl5[i] = 0;
					end;
					for i = 1, 4096 do
						local n8 = 0;
						for i2 = 1, 128 do
							local n9 = tbl5[i2] * 2 + n8;
							n8 = math.floor(n9 / 0x10000);
							tbl5[i2] = n9 % 0x10000;
						end;
						if n8 == 0 and not (fn13(tbl5, tbl4) >= 0) then continue; end;
						fn14(tbl5, tbl4);
					end;
					return {
						base = 0x10000,
						limbCount = 128,
						modulus = tbl4,
						nPrime = n7,
						r2 = tbl5,
						compare = fn13,
						subtract = fn14,
					};
				end;
			end;
		end;
	end;
	return nil;
end;
fn3(fn12);
local fn13 = function(arg, arg2, arg3)
	if arg and fn2(arg2, 512) and type(arg3) == "string" then
		local v13 = arg.base;
		local v14 = arg.limbCount;
		local v15 = arg.modulus;
		local tbl4 = {};
		for i = 1, v14 do
			local n4 = #arg2 - (i - 1) * 4;
			tbl4[i] = tonumber(arg2:sub(n4 - 3, n4), 16);
		end;
		if not (arg.compare(tbl4, v15) >= 0) then
			local fn14 = function(arg4, arg5, arg6)
				local tbl5 = {};
				for i = 1, v14 * 2 + 2 do
					tbl5[i] = 0;
				end;
				for i = 1, v14 do
					local v16 = arg4[i];
					local n4 = 0;
					for i2 = 1, v14 do
						local n5 = i + i2 - 1;
						local n6 = tbl5[n5] + v16 * arg6[i2] + n4;
						n4 = math.floor(n6 / v13);
						tbl5[n5] = n6 % v13;
					end;
					local n5 = i + v14;
					if n4 ~= 0 then
						repeat
							local n6 = tbl5[n5] + n4;
							n4 = math.floor(n6 / v13);
							tbl5[n5] = n6 % v13;
							n5 += 1;
						until n4 == 0;
					end;
				end;
				for i = 1, v14 do
					local n4 = tbl5[i] * arg.nPrime % v13;
					local n5 = 0;
					for i2 = 1, v14 do
						local n6 = i + i2 - 1;
						local n7 = tbl5[n6] + n4 * v15[i2] + n5;
						n5 = math.floor(n7 / v13);
						tbl5[n6] = n7 % v13;
					end;
					local n6 = i + v14;
					if n5 ~= 0 then
						repeat
							local n7 = tbl5[n6] + n5;
							n5 = math.floor(n7 / v13);
							tbl5[n6] = n7 % v13;
							n6 += 1;
						until n5 == 0;
					end;
				end;
				local tbl6 = {};
				for i = 1, v14 do
					tbl6[i] = tbl5[v14 + i];
				end;
				if tbl5[v14 * 2 + 1] ~= 0 or arg.compare(tbl6, v15) >= 0 then
					arg.subtract(tbl6, v15);
				end;
				return tbl6;
			end;
			local v16 = fn14(tbl4, 173726392, arg.r2);
			local v17 = v16;
			for i = 1, 16 do
				v17 = fn14(v17, 173726392, v17);
			end;
			local v18 = fn14(v17, 173726392, v16);
			local tbl5 = { 1 };
			for i = 2, v14 do
				tbl5[i] = 0;
			end;
			local v19 = fn14(v18, 173726392, tbl5);
			string.rep("ff", 202);
			local str7 = "0001" .. "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff" .. "00" .. "3031300d060960864801650304020105000420" .. v12.sha256(arg3);
			for i = 1, v14 do
				local n4 = #str7 - (i - 1) * 4;
				if v19[i] ~= tonumber(str7:sub(n4 - 3, n4), 16) then return false; end;
			end;
			return true;
		end;
	end;
	return false;
end;
fn3(fn13);
v6.watch(v12.sha256);
v6.watch(fn12);
v6.watch(fn13);
v6.watchService(result2.GetServerTimeNow);
local v13, v14 = v6.begin(tbl2, {});
if not v13 then return fn10("Client integrity check failed (" .. tostring(v14) .. ")."); end;
local v15;
local fn14 = function()
	local v16 = _rawget(v3, "Key");
	if type(v16) ~= "string" or #v16 ~= 24 and #v16 ~= 32 or v16:find("[^A-Za-z0-9_-]") then
		return nil, "Set getgenv().Key to your whitelist key.";
	elseif not str:match("^https://[^/%s?#]+$") or str:find("@", 1, true) then
		return nil, "Whitelist HTTPS origin is invalid.";
	elseif not fn2(str3, 32) then
		return nil, "Loader build is not configured.";
	end;
	local v17 = tostring(game.GameId);
	if #v17 > 20 or not v17:match("^[1-9][0-9]*$") then
		return nil, "Game identity is unavailable.";
	end;
	local str7 = str2:match("^route:([a-z0-9][a-z0-9_-]*)$");
	if str7 then
		if #str7 > 64 then return nil, "Invalid script route."; end;
	elseif str2 ~= "game:" .. v17 then
		return nil, "Loader does not match this game.";
	else
		str7 = "";
	end;
	if _rawget(v3, "__BANANA_SCRIPT_ROUTE") ~= nil and _rawget(v3, "__BANANA_SCRIPT_ROUTE") ~= str7 then
		return nil, "Script route does not match this loader.";
	end;
	local v18 = result:GenerateGUID(false);
	if type(v18) ~= "string" then return nil, "Client nonce generation failed."; end;
	local v19 = v18:gsub("%-", ""):lower();
	if not fn2(v19, 32) then return nil, "Client nonce generation failed."; end;
	local str8 = str2 .. ":" .. str3;
	local v20 = result:JSONEncode({ nonce = v19, key = v16, version = str5, build = str8, gameId = v17, scriptRoute = str7 });
	if type(v20) ~= "string" or #v20 > 2048 then return nil, "Invalid whitelist request."; end;
	local tbl4 = {
		REQUEST_INVALID = "Invalid whitelist request.",
		VERSION_MISMATCH = "Loader version changed. Execute the latest loader.",
		HWID_HEADER_REQUIRED = "Executor fingerprint header is missing or conflicting.",
		SCRIPT_UPDATED = "Script updated. Execute the latest loader.",
		LICENSE_DENIED = "Whitelist key is invalid, expired or revoked.",
		HWID_MISMATCH = "Whitelist key is bound to another device.",
		NONCE_CONFLICT = "Request identity conflict. Execute the loader again.",
		RATE_LIMITED = "Too many requests. Wait before retrying.",
		WHITELIST_UNAVAILABLE = "Whitelist service is temporarily unavailable.",
	};
	local n4 = 1;
	local str9 = "Whitelist request timed out.";
	for i = 1, 3 do
		local v21 = v();
		if not fn(v21) or v21 < v2 or n <= v21 then
			return nil, str9;
		elseif _rawget(v9, str2) ~= tbl3 then
			return nil, "Loader request was superseded.";
		elseif v6.failure() then
			return nil, "Client integrity check failed (" .. tostring(v6.failure()) .. ").";
		end;
		local v22 = math.min(n, v21 + 12);
		local flag5 = false;
		local flag6 = false;
		local flag7 = false;
		local v23 = tbl2[n4];
		local v24;
		local thread = task.spawn(function()
			if not (flag6 or _rawget(v9, str2) ~= tbl3) then
				flag7, v24 = v6.request(v23, {
					Url = str .. "/hdp/v1/authorize",
					Method = "POST",
					Timeout = 12,
					Headers = { ["Content-Type"] = "application/json", ["Cache-Control"] = "no-store" },
					Body = v20,
				});
				flag5 = true;
			end;
		end);
		for i2 = 1, 241 do
			local v25 = v();
			if flag5 or not fn(v25) or v25 < v21 or v22 <= v25 then break; end;
			task.wait(0.05);
		end;
		local v25 = v();
		if not fn(v25) or v25 < v21 then return nil, "Invalid client clock."; end;
		n2 = n2 + v25 - v21;
		if v6.failure() then
			return nil, "Client integrity check failed (" .. tostring(v6.failure()) .. ").";
		end;
		local flag8 = false;
		if not flag5 or v25 >= v22 then
			flag6 = true;
			if thread and type(task.cancel) == "function" then
				pcall(task.cancel, thread);
			end;
			n4 = n4 % #tbl2 + 1;
			str9 = "Whitelist request timed out.";
			if i < 3 then
				flag8 = true;
			end;
		elseif flag7 and type(v24) == "table" then
			if _getmetatable(v24) ~= nil then return nil, "Invalid HTTP response object."; end;
			local v26 = tonumber(_rawget(v24, "StatusCode") or _rawget(v24, "status_code") or _rawget(v24, "Status"));
			local v27 = _rawget(v24, "Body") or _rawget(v24, "body");
			local flag9 = false;
			local result3;
			if type(v27) == "string" then
				result3 = nil;
				if #v27 <= 8192 then
					flag9, result3 = pcall(v7, v27);
					if flag9 and type(result3) == "table" then
						if _getmetatable(result3) ~= nil then
							return nil, "Invalid whitelist response object.";
						end;
						result3 = {
							success = _rawget(result3, "success"),
							code = _rawget(result3, "code"),
							audience = _rawget(result3, "audience"),
							nonce = _rawget(result3, "nonce"),
							version = _rawget(result3, "version"),
							build = _rawget(result3, "build"),
							gameId = _rawget(result3, "gameId"),
							scriptRoute = _rawget(result3, "scriptRoute"),
							issuedAt = _rawget(result3, "issuedAt"),
							expiresAt = _rawget(result3, "expiresAt"),
							signature = _rawget(result3, "signature"),
						};
					end;
				end;
			end;
			if v26 == 200 then
				if not flag9 or type(result3) ~= "table" or result3.success ~= true or result3.audience ~= str or result3.nonce ~= v19
					or result3.version ~= str5 or result3.build ~= str8 or result3.gameId ~= v17 or result3.scriptRoute ~= str7
					or not fn(result3.issuedAt) or result3.issuedAt % 1 ~= 0 or result3.issuedAt <= 0 or result3.issuedAt > 0x1FFFFFFFFFFF87
					or not fn(result3.expiresAt) or result3.expiresAt % 1 ~= 0 or result3.expiresAt <= result3.issuedAt
					or result3.issuedAt + 120 < result3.expiresAt or not fn2(result3.signature, 512)
				then
					return nil, "Invalid signed whitelist response.";
				end;
				local v28 = result2:GetServerTimeNow();
				if not fn(v28) or v28 <= 0 or v28 + 30 < result3.issuedAt or result3.expiresAt <= v28 then
					return nil, "Whitelist response expired or has an invalid timestamp.";
				end;
				local v29 = string.format("%.0f", result3.issuedAt);
				local v30 = table.concat({
					"banana-hdp-whitelist-grant-v1",
					str,
					v19,
					v16,
					"1.0",
					str8,
					v17,
					str7,
					v29,
					string.format("%.0f", result3.expiresAt),
				}, "|");
				local v31 = v();
				local v32 = result3.signature;
				local v33 = fn13(fn12(str4), v32, v30);
				n3 = v() - v31;
				if v33 ~= true then return nil, "Whitelist server signature is invalid."; end;
				local v34, v35 = v6.check();
				if not v34 then
					return nil, "Client integrity check failed (" .. tostring(v35 or v6.failure()) .. ").";
				end;
				local v36 = v();
				if not fn(v36) or v36 < v25 or n <= v36 or result3.expiresAt - result3.issuedAt <= v36 - v2 then
					return nil, "Whitelist response arrived too late.";
				end;
				v11 = str8;
				v15 = result3.expiresAt;
				flag4 = true;
				return true;
			end;
			str9 = flag9 and type(result3) == "table" and result3.success == false and type(result3.code) == "string" and tbl4[result3.code] or "Whitelist service returned HTTP " .. tostring(v26 or "unknown") .. ".";
			if v26 then
				if v26 ~= 408 and not (v26 >= 500 and v26 <= 599) then
					return nil, str9;
				elseif i < 3 then
					flag8 = true;
				end;
			else
				n4 = n4 % #tbl2 + 1;
				if i < 3 then
					flag8 = true;
				end;
			end;
		else
			n4 = n4 % #tbl2 + 1;
			str9 = "Whitelist network request failed.";
			if i < 3 then
				flag8 = true;
			end;
		end;
		if flag8 then
			task.wait(i);
		end;
	end;
	return nil, str9;
end;
fn3(fn14);
v6.watch(fn14);
local fn15 = function()
	if flag4 ~= true or v11 ~= str2 .. ":" .. str3 or _rawget(v3, "__BANANA_HDP_STATE") ~= v9 or _rawget(v9, str2) ~= tbl3 or not fn8() then
		return false;
	end;
	local ok2, result3 = pcall(result2.GetServerTimeNow, result2);
	local n4 = v() - v2;
	return ok2 and fn(result3) and result3 > 0 and result3 < v15 and fn(n4) and n4 >= 0 and n4 < 45;
end;
local fn16 = function()
	if fn15() ~= true then return fn10("Final whitelist check failed."); end;
	if tbl3.ready ~= true then
		tbl3.ready = true;
		print(str6 .. string.format("Whitelist success | Load time %.2fms", (v() - v2) * 1000));
	end;
	return true;
end;
fn3(fn16);
fn3(fn15);
local ok2, result3, result4 = pcall(fn14);
if not ok2 then return fn10("Whitelist client failed. Restart the executor and retry."); end;
if result3 == true then
	local v16, v17 = v6.finish();
	if not v16 then
		flag4 = false;
		return fn10("Client integrity check failed (" .. tostring(v17 or v6.failure()) .. ").");
	end;
end;
if result3 ~= true or fn15() ~= true then return fn10(result4); end;
fn4(tbl2);
if type(v12) == "table" then
	fn4(v12);
end;
fn4(v6);
v12 = nil;
v6 = nil;
tbl2 = nil;
if fn15() ~= true or fn16() ~= true then
	return false;
elseif type(v11) ~= "string" or v11 ~= "route:farmfruit:1aff2f0cf382d76da545eebe8f98338e" then
	return fn10("Script updated. Please execute the latest version.");
end;
v11 = nil;
repeat
	task.wait();
until game:IsLoaded() and game:GetService("Players").LocalPlayer and game:GetService("Players").LocalPlayer:FindFirstChild("DataLoaded");
if not (getgenv().__BF_LOADED or getgenv().__BF_FRUIT_LOADED) then
	getgenv().__BF_FRUIT_LOADED = true;
	local ok3, result5 = xpcall(function()
		local fn17 = function(arg, arg2)
			getgenv().__BF_FRUIT_STAGE = arg2;
		end;
		fn17(419089063, "boot");
		local Players = game:GetService("Players");
		local ReplicatedStorage = game:GetService("ReplicatedStorage");
		local RunService = game:GetService("RunService");
		local TeleportService = game:GetService("TeleportService");
		local HttpService = game:GetService("HttpService");
		game:GetService("CollectionService");
		local Workspace = game:GetService("Workspace");
		local localPlayer = Players.LocalPlayer;
		local PlaceId = game.PlaceId;
		local JobId = game.JobId;
		local n4 = game.PlaceId == 0x5B0E61F51B91 and 0x5B0E61F51B91 or 0x1BC052F13;
		getgenv().CheckPlaceId = n4;
		local n5 = game.PlaceId == 0x108C7B1B7 and 0x108C7B1B7 or 0x47EEF8E0B979;
		getgenv().CheckPlaceId2 = n5;
		local n6 = game.PlaceId == 0xA4256A9D and 0xA4256A9D or 0x4D7FE6D9094B;
		getgenv().CheckPlaceId3 = n6;
		CommF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_");
		getgenv().FruitConfig = getgenv().FruitConfig or {};
		Settings = getgenv().FruitConfig;
		for k, v16 in pairs({
			["Start Farm"] = true,
			["Instant Collect"] = true,
			["Auto Store Fruit"] = true,
			["Hop Server"] = true,
			["Hop Delay"] = 5,
			["Hop Less"] = false,
			["Hop Region"] = "Any",
			["Auto Factory"] = true,
			["Auto Pirate Raid"] = true,
			["Random Fruit"] = true,
			["Use Portal Teleport"] = true,
			["Select Weapon"] = "Melee",
			["Select Team"] = "Marine",
			["FPS Boost"] = true,
			["FPS Cap"] = 25,
			["Black Screen"] = false,
			Webhook = "",
			["Webhook Enabled"] = false,
			["Webhook Store Success"] = true,
			["Webhook Store Fail"] = true,
		}) do
			if Settings[k] == nil then
				Settings[k] = v16;
			end;
		end;
		local fn18 = function(arg, arg2, arg3)
			local v16 = Settings.Webhook;
			local v17 = http_request or request or syn and syn.request;
			if not Settings["Webhook Enabled"] then return; end;
			local str7 = arg3 and "Webhook Store Success" or "Webhook Store Fail";
			if not Settings[str7] or type(v16) ~= "string" or v16 == "" or not v17 then
				return;
			end;
			local fn19 = function(arg4, arg5)
				return "```\n" .. tostring(arg5) .. "\n```";
			end;
			local tbl4 = { Url = v16, Method = "POST", Headers = { ["Content-Type"] = "application/json" } };
			local jsonEncode = HttpService.JSONEncode;
			local str8 = "https://i.pinimg.com/736x/5c/56/b1/5c56b155aa6c7736f192b47787d4052a.jpg";
			tbl4.Body = jsonEncode(HttpService, {
				username = "BANANA CAT HUB",
				avatar_url = str8,
				allowed_mentions = { parse = {} },
				embeds = {
					{
						author = { name = "BANANA CAT HUB  •  FRUIT FARM", icon_url = str8 },
						title = "Fruit Update",
						description = "Username : ||" .. localPlayer.Name .. "||\nPlayers : " .. game.Players.NumPlayers .. "/" .. game.Players.MaxPlayers,
						color = 16776960,
						fields = {
							{ name = "Fruit", value = fn19(94213930, arg), inline = false },
							{ name = "Result", value = fn19(94213930, arg2), inline = false },
							{
								name = "JobId",
								value = fn19(94213930, game.JobId),
								inline = false,
							},
						},
						footer = { text = "BANANA CAT HUB  •  Fruit Farm", icon_url = str8 },
						timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
					},
				},
			});
			return pcall(v17, tbl4);
		end;
		SendWebhook = function(arg, arg2, arg3)
			return pcall(fn18, arg, arg2, arg3);
		end;
		fn17(419089063, "display");
		pcall(RunService.Set3dRenderingEnabled, RunService, not Settings["Black Screen"]);
		if tonumber(Settings["FPS Cap"]) and Settings["FPS Cap"] > 0 and type(setfpscap) == "function" then
			pcall(setfpscap, Settings["FPS Cap"]);
		end;
		if Settings["FPS Boost"] then
			task.spawn(function()
				local Lighting = game:GetService("Lighting");
				Lighting.GlobalShadows = false;
				Lighting.FogEnd = 0x218711A00;
				Lighting.FogStart = 0x218711A00;
				Lighting.Brightness = 1;
				Lighting.ClockTime = 14;
				Lighting.EnvironmentDiffuseScale = 0;
				Lighting.EnvironmentSpecularScale = 0;
				pcall(function()
					local level01 = Enum.QualityLevel.Level01;
					settings().Rendering.QualityLevel = level01;
				end);
				pcall(function()
					sethiddenproperty(Lighting, "Technology", 2);
				end);
				pcall(function()
					local terrain = workspace.Terrain;
					terrain.WaterWaveSize = 0;
					terrain.WaterWaveSpeed = 0;
					terrain.WaterReflectance = 0;
					terrain.WaterTransparency = 0;
					terrain.Decoration = false;
				end);
				local descendants, v16 = Lighting:GetDescendants();
				for _, v17 in next, descendants, v16 do
					pcall(function()
						if v17:IsA("Sky") then
							v17.SkyboxBk = "";
							v17.SkyboxDn = "";
							v17.SkyboxFt = "";
							v17.SkyboxLf = "";
							v17.SkyboxRt = "";
							v17.SkyboxUp = "";
							v17.StarCount = 0;
							v17.MoonSize = 0;
							v17.SunAngularSize = 0;
						elseif v17:IsA("Atmosphere") then
							v17.Density = 0;
							v17.Glare = 0;
							v17.Haze = 0;
						elseif v17:IsA("Clouds") or v17:IsA("PostEffect") then
							v17.Enabled = false;
						end;
					end);
				end;
				local fn19 = function(arg)
					local v17 = arg:FindFirstAncestorWhichIsA("Model");
					return v17 and (v17:FindFirstChildOfClass("Humanoid") or v17.Name == "Characters" or v17.Name == "Enemies" or v17.Name == "NPCs");
				end;
				local tbl4 = {
					ParticleEmitter = 1,
					Beam = 2,
					Highlight = 2,
					SelectionBox = 2,
					Explosion = 3,
					PointLight = 4,
					SpotLight = 4,
					SurfaceLight = 4,
					Fire = 5,
					Smoke = 5,
					Sparkles = 5,
					Trail = 5,
					Decal = 5,
					Texture = 5,
					SurfaceAppearance = 5,
					Sound = 6,
					Part = 7,
					MeshPart = 7,
					WedgePart = 7,
					CornerWedgePart = 7,
					TrussPart = 7,
					UnionOperation = 7,
					NegateOperation = 7,
					Seat = 7,
					VehicleSeat = 7,
				};
				local fn20 = function(arg)
					local characters = workspace:FindFirstChild("Characters");
					if characters then
						local v17 = arg:IsDescendantOf(characters);
						if v17 then return v17; end;
					end;
					return localPlayer.Character and arg:IsDescendantOf(localPlayer.Character) or false;
				end;
				local fn21 = function(arg)
					local v17 = tbl4[arg.ClassName];
					if not v17 or fn20(arg) then return; end;
					if v17 == 1 then
						arg.Enabled = false;
						arg.Rate = 0;
						arg.Lifetime = NumberRange.new(0, 0);
					elseif v17 == 2 then
						arg.Enabled = false;
					elseif v17 == 3 then
						arg.Visible = false;
					elseif v17 == 4 then
						arg.Enabled = false;
					elseif v17 == 5 then
						arg:Destroy();
					elseif v17 == 6 then
						local v18 = arg.Name:lower();
						if v18:find("ambient") or v18:find("music") or v18:find("wind") or v18:find("water")
							or v18:find("bgm") or v18:find("background") or v18:find("ocean") or v18:find("rain")
						then
							arg.Volume = 0;
							arg.Playing = false;
						end;
					elseif arg:FindFirstAncestor("FX") or arg:FindFirstAncestor("Effects") or arg:FindFirstAncestor("Debris")
						or not fn19(arg) and arg.Name ~= "HumanoidRootPart" and arg.Name ~= "Head"
					then
						arg.Transparency = 1;
						arg.CastShadow = false;
						arg.Reflectance = 0;
						arg.Material = Enum.Material.SmoothPlastic;
						if arg.ClassName == "MeshPart" then
							arg.TextureID = "";
						end;
					end;
				end;
				local fn22 = function(arg)
					if arg and arg.Parent then
						pcall(fn21, arg);
					end;
				end;
				workspace.DescendantAdded:Connect(function(descendant)
					task.defer(fn22, descendant);
				end);
				task.spawn(function()
					local descendants2 = workspace:GetDescendants();
					for i = 1, #descendants2 do
						fn22(descendants2[i]);
						if i % 300 == 0 then
							task.wait();
						end;
					end;
					local descendants3, v17 = ReplicatedStorage:GetDescendants();
					for _, v18 in next, descendants3, v17 do
						pcall(function()
							if v18:IsA("ParticleEmitter") then
								v18.Enabled = false;
								v18.Rate = 0;
								v18.Lifetime = NumberRange.new(0, 0);
							elseif v18:IsA("Fire") or v18:IsA("Smoke") or v18:IsA("Sparkles") or v18:IsA("Trail")
								or v18:IsA("Beam")
							then
								v18.Enabled = false;
							end;
						end);
					end;
				end);
				local playerGui = localPlayer:FindFirstChild("PlayerGui");
				if playerGui then
					local main = playerGui:WaitForChild("Main", 10);
					if main and not require(ReplicatedStorage.Global).FastMode then
						local settingsMenu = main:WaitForChild("SettingsMenu", 10);
						local fastMode = settingsMenu and settingsMenu:FindFirstChild("FastMode", true);
						local firstButton = fastMode and fastMode:FindFirstChild("FirstButton", true) or main:FindFirstChild("Settings") and main.Settings:FindFirstChild("Buttons") and main.Settings.Buttons:FindFirstChild("FastModeButton");
						if firstButton and getconnections then
							for _, v17 in ipairs(getconnections(firstButton.Activated)) do
								pcall(v17.Function);
							end;
						end;
					end;
				end;
			end);
		end;
		FireButton = function(selectedObject)
			selectedObject.Selectable = true;
			game:GetService("GuiService").SelectedObject = selectedObject;
			game:GetService("VirtualInputManager"):SendKeyEvent(true, "Return", false, selectedObject);
			game:GetService("VirtualInputManager"):SendKeyEvent(false, "Return", false, selectedObject);
			selectedObject.Activated:Connect(function()
				game:GetService("GuiService").SelectedObject = nil;
			end);
		end;
		fn17(419089063, "team");
		local localPlayer2 = game.Players.LocalPlayer;
		local v16 = os.clock();
		local fn19 = function()
			local playerGui = localPlayer2:WaitForChild("PlayerGui", 10);
			if not playerGui then return playerGui; end;
			local mainMinimal = playerGui:FindFirstChild("Main (minimal)");
			if mainMinimal then return (mainMinimal:FindFirstChild("ChooseTeam")); end;
			local main = playerGui:FindFirstChild("Main");
			return main and (main:FindFirstChild("ChooseTeam"));
		end;
		repeat
			task.wait();
		until localPlayer2.Team or os.clock() - v16 > 1;
		local flag5 = false;
		local n7 = 0;
		local n8 = 0;
		while not localPlayer2.Team do
			local str7 = Settings["Select Team"] == "Pirate" and "Pirates" or "Marines";
			if not flag5 and os.clock() >= n7 then
				flag5 = true;
				n7 = os.clock() + 2;
				task.spawn(function()
					pcall(CommF.InvokeServer, CommF, "SetTeam", str7);
					flag5 = false;
				end);
			end;
			local ok3, result5 = pcall(function()
				return fn19() and fn19().Visible;
			end);
			if n8 <= os.clock() and ok3 and result5 then
				n8 = os.clock() + 0.5;
				pcall(function()
					FireButton(fn19().Container[str7].Frame.TextButton);
				end);
			end;
			task.wait(0.1);
		end;
		fn17(419089063, "movement");
		local VirtualUser = game:GetService("VirtualUser");
		localPlayer.Idled:Connect(function()
			VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame);
			task.wait(1);
			VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame);
		end);
		ToggleNoclip = function()
			return Settings["Start Farm"] == true;
		end;
		IsMobAlive = function(arg)
			if (arg and arg.Parent and arg:FindFirstChild("HumanoidRootPart") and arg:FindFirstChildWhichIsA("Humanoid"))
				and arg.Humanoid.Health > 0
			then
				return true;
			end;
		end;
		local TweenService = game:GetService("TweenService");
		getgenv().TweenManager = {
			currentTween = nil,
			currentPart = nil,
			currentGoal = nil,
			TweenRunning = false,
			CancelTweenOnly = function()
				local v17 = TweenManager.currentTween;
				local v18 = getgenv().Tween;
				if v17 then
					pcall(function()
						v17:Cancel();
						v17:Destroy();
					end);
				end;
				if v18 and v18 ~= v17 then
					pcall(function()
						v18:Cancel();
						v18:Destroy();
					end);
				end;
				TweenManager.currentTween = nil;
				TweenManager.currentPart = nil;
				TweenManager.currentGoal = nil;
				TweenManager.TweenRunning = false;
				getgenv().Tween = nil;
			end,
			PlayTween = function(arg, arg2, arg3, arg4)
				if not arg or not arg2 or not arg3 or not arg3.CFrame then return; end;
				if TweenManager.currentTween and TweenManager.currentPart == arg and TweenManager.currentGoal
					and (TweenManager.currentGoal.Position - arg3.CFrame.Position).Magnitude <= ((arg4 or {}).TargetEpsilon or 12)
				then
					return TweenManager.currentTween;
				end;
				TweenManager.CancelTweenOnly();
				local tween = TweenService:Create(arg, arg2, arg3);
				TweenManager.currentTween = tween;
				TweenManager.currentPart = arg;
				TweenManager.currentGoal = arg3.CFrame;
				TweenManager.TweenRunning = true;
				getgenv().Tween = tween;
				tween.Completed:Connect(function()
					if TweenManager.currentTween == tween then
						TweenManager.currentTween = nil;
						TweenManager.currentPart = nil;
						TweenManager.currentGoal = nil;
						TweenManager.TweenRunning = false;
						getgenv().Tween = nil;
						pcall(function()
							tween:Destroy();
						end);
					end;
				end);
				tween:Play();
				return tween;
			end,
			CancelCurrent = function()
				local character = localPlayer.Character;
				if character then
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart");
					if TweenManager.currentTween or getgenv().Tween or humanoidRootPart and humanoidRootPart:FindFirstChild("FloatForce") then
						TweenManager.CancelTweenOnly();
						if not ToggleNoclip() then
							pcall(function()
								for _, descendant in ipairs(character:GetDescendants()) do
									if descendant:IsA("BasePart") then
										descendant.CanCollide = true;
									end;
								end;
								local humanoid = character:FindFirstChildOfClass("Humanoid");
								if humanoid then
									humanoid.PlatformStand = false;
								end;
								if humanoidRootPart and humanoidRootPart:FindFirstChild("FloatForce") then
									humanoidRootPart.FloatForce:Destroy();
								end;
							end);
						end;
					end;
				elseif TweenManager.currentTween or getgenv().Tween then
					TweenManager.CancelTweenOnly();
					if not ToggleNoclip() then
						pcall(function()
							if character then
								for _, descendant in ipairs(character:GetDescendants()) do
									if descendant:IsA("BasePart") then
										descendant.CanCollide = true;
									end;
								end;
								local humanoid = character:FindFirstChildOfClass("Humanoid");
								if humanoid then
									humanoid.PlatformStand = false;
								end;
								if character and character:FindFirstChild("FloatForce") then
									character.FloatForce:Destroy();
								end;
							end;
						end);
					end;
				end;
			end,
		};
		TweenManager = getgenv().TweenManager;
		local tbl4 = {
			Sea1 = {
				Colosseum = Vector3.new(-2143.413330078125, 152.07432556152344, -3025.546142578125),
				Desert = Vector3.new(1330.6829833984375, 103.55368041992188, 4489.30615234375),
				Fountain = Vector3.new(5420.33642578125, 431.04067993164062, 4396.38720703125),
				Jungle = Vector3.new(-1340.219482421875, 136.02053833007812, -101.37421417236328),
				["Marine Fortress"] = Vector3.new(-5180.23828125, 281.34344482421875, 4383.03173828125),
				["Middle Town"] = Vector3.new(-703.16748046875, 9.5518875122070312, 1575.1864013671875),
				["Pirate Village"] = Vector3.new(-807.662109375, 27.802051544189453, 4119.30126953125),
				Prison = Vector3.new(5270.5693359375, 163.50846862792969, 844.72821044921875),
				Sky = Vector3.new(-4808.76904296875, 721.32635498046875, -2668.81787109375),
				Snow = Vector3.new(1394.4639892578125, 39.044887542724609, -1321.6390380859375),
				["Starter Island"] = Vector3.new(1038.2996826171875, 112.13650512695312, 1287.83447265625),
				["Starter Marine"] = Vector3.new(-3096.519287109375, 231.44355773925781, 2087.519287109375),
				Underwater = Vector3.new(61147.9765625, 20.570840835571289, 1366.098388671875),
				["Upper Sky"] = Vector3.new(-7950.03662109375, 5815.6845703125, -1968.33740234375),
				Volcano = Vector3.new(-5513.978515625, 64.494316101074219, 8577.400390625),
			},
			Sea2 = {
				Cafe = Vector3.new(-382, 74, 356),
				Colosseum = Vector3.new(-1836, 46, 1642),
				["Dark Arena"] = Vector3.new(3948, 13, -3479),
				["Docks 1"] = Vector3.new(-923, 8, 1810),
				["Docks 2"] = Vector3.new(-13, 39, 2708),
				["Docks 3"] = Vector3.new(-1944, 9, -2594),
				["Docks 4"] = Vector3.new(-5798, 1, -5021),
				Doghouse = Vector3.new(-1984, 125, -82),
				Graveyard = Vector3.new(-5710, 126, -775),
				["Haunted Ship"] = Vector3.new(937, 125, 32879),
				Lab = Vector3.new(-5542, 335, -5924),
				Lava = Vector3.new(-5280, 7, -5618),
				Mansion = Vector3.new(-494, 339, 593),
				Raid = Vector3.new(-6503, 251, -4495),
				Remote = Vector3.new(4766, 8, 2911),
				Skull = Vector3.new(-2956.243408203125, 123.39932250976562, -9981.0693359375),
				Snow = Vector3.new(1210, 429, -4663),
				["Winter Castle"] = Vector3.new(5544.7177734375, 60.139385223388672, -6359.0888671875),
			},
			Sea3 = {
				["Cake Land"] = Vector3.new(-2098.970458984375, 76.394943237304688, -12128.359375),
				["Chocolate Land"] = Vector3.new(379.13961791992188, 130.20599365234375, -12720.83984375),
				["Great Tree"] = Vector3.new(4345.09375, 575.05242919921875, -6159.00439453125),
				["Haunted Castle"] = Vector3.new(-9515.0009765625, 149.18876647949219, 5534.05029296875),
				["Hydra Arena"] = Vector3.new(5020.94580078125, 174.08645629882812, -2011.18505859375),
				["Hydra Town"] = Vector3.new(5288.62158203125, 1011.6527709960938, 392.4296875),
				["Ice Cream Land"] = Vector3.new(-917.54852294921875, 63.364143371582031, -10858.6962890625),
				["Peanut Land"] = Vector3.new(-2037.8001708984375, 13.651118278503418, -9948.2021484375),
				Port = Vector3.new(-342.43435668945312, 23.831548690795898, 5547.345703125),
				["Sea Castle"] = Vector3.new(-5502.1787109375, 323.6708984375, -2863.461669921875),
				["Tiki Outpost"] = Vector3.new(-16456.462890625, 530.251953125, 436.2318115234375),
				["Turtle Center"] = Vector3.new(-12007.9794921875, 339.15548706054688, -9178.580078125),
				["Turtle Entrance"] = Vector3.new(-10163.96484375, 340.290283203125, -8320.767578125),
				["Turtle Mansion"] = Vector3.new(-12538.421875, 339.39358520507812, -7817.07080078125),
				["Turtle Mountain"] = Vector3.new(-12856.61328125, 852.75360107421875, -10715.23046875),
			},
		};
		local tbl5;
		if game.PlaceId == getgenv().CheckPlaceId then
			tbl5 = { ["Temple Clock"] = Vector3.new(28282.5703125, 14896.8505859375, 105.10427093505859) };
		else
			tbl5 = {};
		end;
		local CollectionService = game:GetService("CollectionService");
		local n9 = 0;
		local flag6 = false;
		local fn20 = function()
			n9 = tick() + 1.5;
			if not CollectionService:HasTag(localPlayer, "Teleporting") then
				CollectionService:AddTag(localPlayer, "Teleporting");
				flag6 = true;
			end;
		end;
		task.spawn(function()
			while task.wait(0.1) do
				if flag6 and n9 <= tick() then
					CollectionService:RemoveTag(localPlayer, "Teleporting");
					flag6 = false;
				end;
			end;
		end);
		local Players2 = game:GetService("Players");
		game:GetService("ReplicatedStorage");
		local VirtualInputManager = game:GetService("VirtualInputManager");
		local flag7 = false;
		local n10 = 0;
		local tbl6 = {};
		local fn21 = function(arg)
			if not flag7 and n10 <= os.clock() then
				n10 = os.clock() + 5;
				local ok3, result5 = pcall(function()
					return require(game:GetService("ReplicatedStorage").Controllers.ToolSkills);
				end);
				if ok3 and result5 then
					flag7 = result5;
				end;
			end;
			local v17 = flag7 and flag7._build;
			if v17 and v17.Binding and v17.Tool.Name == arg then
				tbl6[arg] = v17.Binding.Skills;
			end;
			return tbl6[arg];
		end;
		local fn22 = function()
			local devilFruit = localPlayer.Data:FindFirstChild("DevilFruit");
			if devilFruit and devilFruit.Value == "Portal-Portal" then
				local portalPortal = localPlayer.Character:FindFirstChild("Portal-Portal") or localPlayer.Backpack:FindFirstChild("Portal-Portal");
				if portalPortal then
					if portalPortal.Parent ~= localPlayer.Character then
						localPlayer.Character:FindFirstChildOfClass("Humanoid"):EquipTool(portalPortal);
					end;
					local n11 = tick() + 1.5;
					while not fn21(devilFruit.Value) and tick() < n11 do
						task.wait(0.05);
					end;
					for _, v17 in ipairs(fn21(devilFruit.Value) or {}) do
						if v17.Key ~= "C" then continue; end;
						local v18 = v17.IsLocked;
						local flag8 = not v18;
						if not v18 then
							local v19 = v17.ReadCooldown;
							flag8 = not v19;
							if v19 then return v17.ReadCooldown() <= 0; end;
						end;
						return flag8;
					end;
				end;
			end;
			return false;
		end;
		GetHomeReadyPosition = function()
			local ok3, result5 = pcall(function()
				if not require(game:GetService("ReplicatedStorage").Controllers.UI.HomePoint)._isTeleporting then
					return workspace._WorldOrigin.PlayerSpawns[localPlayer.Team.Name][localPlayer.Data.SpawnPoint.Value]:GetPivot().Position;
				end;
			end);
			return ok3 and result5 or nil;
		end;
		local fn23 = function(arg)
			local portalPortal = localPlayer.Character:FindFirstChild("Portal-Portal") or localPlayer.Backpack:FindFirstChild("Portal-Portal");
			if not portalPortal then return nil; end;
			if portalPortal.Parent ~= localPlayer.Character then
				localPlayer.Character:FindFirstChildOfClass("Humanoid"):EquipTool(portalPortal);
			end;
			local gateway = localPlayer.PlayerGui.Main:FindFirstChild("Gateway");
			if not gateway then return nil; end;
			for i = 1, 3 do
				if gateway.Visible then break; end;
				VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.C, false, game);
				task.wait(0.06);
				i = game;
				VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.C, false, i);
				local n11 = tick() + 1.2;
				repeat
					task.wait(0.1);
				until gateway.Visible or tick() > n11;
			end;
			if not gateway.Visible then return nil; end;
			local mainContent = gateway:FindFirstChild("MainContent");
			local scrollingFrame = mainContent and (mainContent:FindFirstChild("ScrollingFrame"));
			for i, v17 in ipairs(arg) do
				local child = scrollingFrame and scrollingFrame:FindFirstChild(tostring(v17));
				if child and (child:IsA("GuiButton")) then
					for k, v18 in pairs(getconnections(child.MouseButton1Click)) do
						pcall(function()
							v18.Function();
						end);
					end;
					return v17;
				end;
			end;
			for k, v17 in pairs(getconnections(gateway.Header.Exit.MouseButton1Click)) do
				pcall(function()
					v17.Function();
				end);
			end;
			return nil;
		end;
		GetTempleOfTime = function()
			local templeOfTime = workspace.Map:FindFirstChild("Temple of Time");
			if templeOfTime and not templeOfTime:GetAttribute("ClientBorrowed") then return templeOfTime; end;
		end;
		local flag8 = false;
		getgenv().IsPlayerDead = function()
			if not localPlayer.Character or not localPlayer.Character:FindFirstChild("Humanoid") or localPlayer.Character.Humanoid.Health == 0 then
				return true;
			end;
		end;
		CS = game:GetService("CollectionService");
		cam = workspace.CurrentCamera;
		LoadIslandByFakePoint = function(arg)
			local part = Instance.new("Part");
			part.Transparency = 1;
			part.CanCollide = false;
			part.Anchored = true;
			part.Size = Vector3.new(0, 0, 0);
			part.CFrame = CFrame.new(arg:GetPivot().Position);
			CS:AddTag(part, "LoDPosition");
			part.Parent = cam;
			return part;
		end;
		spawn(function()
			pcall(function()
				for _, child in ipairs(workspace:GetChildren()) do
					if child:IsA("Model") and child:GetAttribute("LevelOfDetailDiameter") then
						LoadIslandByFakePoint(child);
					end;
				end;
				for _, child in ipairs(workspace.Map:GetChildren()) do
					if child:IsA("Model") then
						LoadIslandByFakePoint(child);
					end;
				end;
				for _, child in ipairs(game:GetService("ReplicatedStorage").FakeIslands:GetChildren()) do
					if child:IsA("Model") then
						LoadIslandByFakePoint(child);
					end;
				end;
			end);
		end);
		getgenv().TweenGuidePart = nil;
		getgenv().TweenConnection = nil;
		getgenv().TweenInProgress = false;
		getgenv().lastTarget = nil;
		local fn24 = function(arg)
			local v17, v18;
			for i, child in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
				if child:IsA("BasePart") and not child:GetAttribute("IgnoreInTracking") then
					i = (child.Position - arg).Magnitude;
					if not v17 or i < v17 then
						v17 = i;
						v18 = child;
					end;
				end;
			end;
			return v18;
		end;
		local fn25 = function(arg)
			local v17 = fn24(arg);
			if not v17 then return nil; end;
			local v18 = v17:FindFirstChild("Mesh");
			if v18 then
				if v18.Scale.X / 2 >= (v17.Position - arg).Magnitude then
					return v17;
				end;
				return nil;
			end;
			return v17;
		end;
		DetectNpcOni = function()
			local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart");
			if not humanoidRootPart then return; end;
			local tbl7 = { workspace.NPCs, game:GetService("ReplicatedStorage").NPCs };
			local n11 = 1 / 0;
			local v17;
			for k, v18 in next, tbl7, nil do
				for k2, v19 in next, v18:GetChildren() do
					if v19:GetAttribute("NPCLoaded") and v19:GetAttribute("NPCReady")
						and v19:GetAttribute("DisplayName") == "Celestial Member" and v19:FindFirstChild("HumanoidRootPart")
					then
						k2 = (humanoidRootPart.Position - v19.HumanoidRootPart.Position).Magnitude;
						if k2 < n11 then
							n11 = k2;
							v17 = v19;
						end;
					end;
				end;
			end;
			return v17, n11;
		end;
		pcall(function()
			CelestialDomainController = require(game:GetService("ReplicatedStorage"):WaitForChild("Controllers", 30):WaitForChild("MapServices", 30):WaitForChild("CelestialDomainController", 30));
		end);
		local ReplicatedStorage2 = game:GetService("ReplicatedStorage");
		local tbl7 = {
			RunService = game:GetService("RunService"),
			LastTP = 0,
			LastCF = nil,
			ActiveConnection = nil,
			EntranceBusyUntil = 0,
			EntranceInFlight = false,
			EntranceName = nil,
			EntranceFailures = {},
			EntranceSuppressedUntil = {},
			FastTweenRollbackUntil = 0,
			LastCall = 0,
			QuestClaimCount = 0,
		};
		local cframe = CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375);
		TeleToTempleOfTime = function()
			local character = localPlayer.Character;
			if character then
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart");
				local humanoid = character:FindFirstChildOfClass("Humanoid");
				local flag9 = humanoidRootPart and humanoid and not (humanoid.Health <= 0) and tbl7.PlayToTargetTween(humanoidRootPart, cframe, tbl7.RouteConfig.TweenSpeed, 8, false);
				if flag9 then
					while flag9.Alive do
						if localPlayer.Character ~= character or humanoid.Health <= 0 or humanoidRootPart.Anchored or TweenManager.currentTween ~= flag9 then
							return false;
						end;
						task.wait();
					end;
					if not (humanoidRootPart.Parent ~= character or (humanoidRootPart.Position - cframe.Position).Magnitude >= 8)
						and not (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check") < 2)
					then
						local mapStash = game.ReplicatedStorage:FindFirstChild("MapStash");
						local templeOfTime = mapStash and mapStash:FindFirstChild("Temple of Time");
						if templeOfTime then
							templeOfTime:SetAttribute("ClientBorrowed", true);
							templeOfTime.Parent = workspace.Map;
							localPlayer.CharacterAdded:Once(function()
								if not workspace:GetAttribute("RestartingTemple") then
									workspace:SetAttribute("RestartingTemple", true);
									task.delay(0.1, function()
										workspace:SetAttribute("RestartingTemple", nil);
									end);
									if templeOfTime.Parent == workspace.Map then
										templeOfTime:SetAttribute("ClientBorrowed", nil);
										templeOfTime.Parent = mapStash;
									end;
								end;
							end);
							if not pcall(function()
								game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport");
							end) then
								if templeOfTime.Parent == workspace.Map then
									templeOfTime:SetAttribute("ClientBorrowed", nil);
									templeOfTime.Parent = mapStash;
								end;
								return false;
							end;
						elseif not pcall(function()
							game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport");
						end) then
							return false;
						end;
						return true, templeOfTime;
					end;
				end;
			end;
			return false;
		end;
		tbl7.EnsureFloatForce = function(parent)
			if not parent:FindFirstChild("FloatForce") then
				local bodyVelocity = Instance.new("BodyVelocity");
				bodyVelocity.Name = "FloatForce";
				bodyVelocity.Velocity = Vector3.new(0, 0, 0);
				bodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000);
				bodyVelocity.P = 10000;
				bodyVelocity.Parent = parent;
			end;
		end;
		if getgenv().FloatForceCleanupConnection then
			getgenv().FloatForceCleanupConnection:Disconnect();
		end;
		local v17 = tbl7.RunService.RenderStepped;
		getgenv().FloatForceCleanupConnection = v17:Connect(function()
			pcall(function()
				if localPlayer.Character then
					local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart");
					if humanoidRootPart then
						local v18 = tbl7.ActiveConnection;
						if type(TweenManager.currentTween) == "table" and TweenManager.currentTween.Alive
							and (type(v18) ~= "thread" or coroutine.status(v18) == "dead")
						then
							TweenManager.CancelCurrent();
						end;
						if not (not humanoidRootPart:FindFirstChild("FloatForce") or TweenManager.currentTween or tbl7.QuestClaimCount ~= 0
							or ToggleNoclip())
						then
							local cup = localPlayer.Character:FindFirstChild("Cup");
							local water = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Ice") and workspace.Map.Ice:FindFirstChild("ParticleDrop") and workspace.Map.Ice.ParticleDrop:FindFirstChild("Water");
							if not (Settings["Auto Saber"] and cup and cup:FindFirstChild("Handle")
								and cup.Handle:FindFirstChild("TouchInterest") and water
								and (humanoidRootPart.Position - (water.Position - Vector3.new(0, 8, 0))).Magnitude <= 20)
							then
								TweenManager.CancelCurrent();
							end;
						end;
					end;
				end;
			end);
		end);
		TweenManager.ForceRelease = function()
			local now = tick();
			if now - tbl7.LastCall <= 1.5 or now - tbl7.LastTP <= 1.5 then
				TweenManager.CancelCurrent();
				return;
			end;
			TweenManager.CancelTweenOnly();
			local character = localPlayer.Character;
			local humanoidRootPart, humanoid;
			if character then
				humanoidRootPart = character:FindFirstChild("HumanoidRootPart");
				humanoid = character:FindFirstChildOfClass("Humanoid");
			else
				humanoidRootPart = character;
				humanoid = character;
			end;
			for _, descendant in ipairs(character and character:GetDescendants() or {}) do
				if descendant:IsA("BasePart") then
					descendant.CanCollide = true;
				end;
			end;
			if humanoid then
				humanoid.PlatformStand = false;
			end;
			if humanoidRootPart then
				local floatForce = humanoidRootPart:FindFirstChild("FloatForce");
				if floatForce then
					floatForce:Destroy();
				end;
			end;
			getgenv().__BF_StopLatched = function()
				return tbl7.LastCall <= now and tbl7.LastTP <= now;
			end;
		end;
		local tbl8 = {
			Enabled = false,
			StepMax = 18,
			SpeedFloor = 120,
			FastTweenSafeSpeed = 190,
			FastTweenMaxSpeed = 350,
			FastTweenRecoveryAcceleration = 36,
			FastTweenRollbackDuration = 5,
			FastTweenRollbackDistance = 8,
		};
		local n11;
		if Settings["FastTween (risk)"] then
			n11 = math.clamp(tonumber(Settings["FastTween Speed"]) or 350, 190, 350);
		else
			n11 = 190;
		end;
		tbl8.TweenSpeed = n11;
		tbl8.SnapDrift = 40;
		tbl8.SideOffsets = { -2.5, 0, 2.5 };
		tbl8.HeightOffsets = { 0, 2.5, 5 };
		tbl8.CandidateRaises = { 35, 55, 80, 110, 150, 200, 260 };
		tbl8.EndpointAllowance = 1;
		tbl8.DescentAllowance = 4;
		tbl8.LookAhead = 350;
		tbl8.ReplanDistance = 20;
		tbl8.ProgressRetargetDistance = 8;
		tbl8.ReplanCooldown = 0.35;
		tbl8.FailedRouteBackoff = 2;
		tbl8.ReplanWindow = 5;
		tbl8.MaxReplansPerWindow = 3;
		tbl8.WaypointSettleTime = 0.35;
		tbl8.FinalSettleTime = 0.6;
		tbl7.RouteConfig = tbl8;
		tbl7.IsSpecialRoutePoint = function(arg)
			local worldOrigin = workspace:FindFirstChild("_WorldOrigin");
			if worldOrigin then
				local locations = worldOrigin:FindFirstChild("Locations");
				if locations then
					for _, child in ipairs(locations:GetChildren()) do
						if child:IsA("BasePart") then
							local v18 = string.lower(child.Name);
							if not string.find(v18, "trial", 1, true) and not string.find(v18, "dimension", 1, true)
								and not string.find(v18, "interior", 1, true) and not string.find(v18, "temple", 1, true)
								and not string.find(v18, "dungeon", 1, true) and not string.find(v18, "celestial", 1, true)
							then
								continue;
							end;
							local n12 = string.find(v18, "trial", 1, true) and 3000 or 1500;
							local v19 = child:FindFirstChild("Mesh");
							if v19 and v19:IsA("DataModelMesh") then
								n12 = math.max(n12, math.max(v19.Scale.X, v19.Scale.Z) / 2 + 50);
							end;
							if (arg - child.Position).Magnitude <= n12 then
								return true;
							end;
						end;
					end;
				end;
			end;
			return false;
		end;
		tbl7.FindRouteBlocker = function(arg, arg2, arg3, arg4, arg5)
			local n12 = arg3 - arg2;
			local v18 = n12.Magnitude;
			if v18 <= 0.05 then return; end;
			local n13 = n12 / v18;
			local v19 = math.min(v18, tbl7.RouteConfig.LookAhead);
			local vector = Vector3.new(n13.X, 0, n13.Z);
			local unit = vector.Magnitude > 0.01 and Vector3.new(-vector.Z, 0, vector.X).Unit or Vector3.new(1, 0, 0);
			local tbl9 = { arg };
			for _, v20 in ipairs({ "Characters", "Enemies" }) do
				local child = workspace:FindFirstChild(v20);
				if child and child ~= arg then
					table.insert(tbl9, child);
				end;
			end;
			local raycastParams = RaycastParams.new();
			raycastParams.FilterType = Enum.RaycastFilterType.Exclude;
			raycastParams.IgnoreWater = true;
			pcall(function()
				raycastParams.RespectCanCollide = true;
			end);
			local n14;
			if v18 <= v19 then
				n14 = math.max(tonumber(arg4) or 0, 0);
			end;
			if not n14 then
				n14 = 0;
			end;
			local flag9 = false;
			local raycastResult, n15, tbl10;
			for _, v20 in ipairs(tbl7.RouteConfig.SideOffsets) do
				for _, v21 in ipairs(vector.Magnitude > 0.01 and tbl7.RouteConfig.HeightOffsets or tbl7.RouteConfig.SideOffsets) do
					local filterDescendantsInstances = table.clone(tbl9);
					local vector2 = vector.Magnitude > 0.01 and unit * v20 + Vector3.new(0, v21, 0) or Vector3.new(v20, 0, v21);
					local n16 = arg2 + vector2;
					local n17 = 0;
					local n18 = v19;
					local flag10 = true;
					for i = 1, 16 do
						raycastParams.FilterDescendantsInstances = filterDescendantsInstances;
						raycastResult = workspace:Raycast(n16, n13 * n18, raycastParams);
						if not raycastResult then break; end;
						local v22 = (raycastResult.Position - n16).Magnitude;
						n15 = n17 + v22;
						local instance = raycastResult.Instance;
						local canCollide = instance == workspace.Terrain;
						if not canCollide then
							if instance then
								canCollide = instance:IsA("BasePart") and instance.CanCollide;
							else
								canCollide = instance;
								break;
							end;
						end;
						if not canCollide or not (n15 <= 1 and instance ~= workspace.Terrain and raycastResult.Normal.Y > 0.65) then
							if canCollide then
								flag10 = false;
								break;
							elseif not instance then
								break;
							end;
						end;
						table.insert(filterDescendantsInstances, instance);
						n17 += v22 + 0.05;
						n18 = v19 - n17;
						if n18 <= 0.05 then break; end;
						n16 = raycastResult.Position + n13 * 0.05;
						if i >= 16 then
							flag9 = true;
						end;
					end;
					if flag10 then continue; end;
					if v19 - n15 <= n14 and (not arg5 or n13.Y < -0.5 and raycastResult.Normal.Y > 0.65) then
						continue;
					end;
					if not tbl10 or n15 < tbl10.Distance then
						tbl10 = { Result = raycastResult, Distance = n15 };
					end;
				end;
			end;
			if tbl10 then
				return tbl10;
			elseif flag9 then
				return { Unknown = true, Distance = 0 };
			end;
		end;
		tbl7.BuildRoute = function(arg, arg2, arg3)
			local v18 = tbl7.RouteConfig;
			local v19 = tbl7.FindRouteBlocker(arg, arg2, arg3, v18.EndpointAllowance, true);
			if not v19 then return { arg3 }, { Avoiding = false }; end;
			if v19.Unknown then
				return { arg2 }, {
					Avoiding = false,
					DirectBlocked = true,
					Holding = true,
					Reason = "raycast-unknown",
				};
			end;
			local flag9 = arg2.Y < -250;
			if flag9 or arg3.Y < -250 or arg2.Y > 10000 or arg3.Y > 10000 or math.abs(arg2.Y - arg3.Y) > 800
				or tbl7.IsSpecialRoutePoint(arg2) or tbl7.IsSpecialRoutePoint(arg3)
			then
				return { arg2 }, { Avoiding = false, DirectBlocked = true, Holding = true, Reason = "special-layer" };
			end;
			if Vector3.new(arg3.X - arg2.X, 0, arg3.Z - arg2.Z).Magnitude < 12 then
				return { arg2 }, {
					Avoiding = false,
					DirectBlocked = true,
					Holding = true,
					Reason = "vertical-route",
				};
			end;
			local v20 = math.max(arg2.Y, arg3.Y);
			local n12 = v20 + v18.CandidateRaises[1];
			local v21 = v19.Result;
			if v21 then
				v21 = v19.Result.Instance;
				if v21 and v21:IsA("BasePart") then
					local n13 = v21.Size * 0.5;
					local v22 = v21.CFrame;
					n12 = math.max(n12, v21.Position.Y + (math.abs(v22.RightVector.Y) * n13.X + math.abs(v22.UpVector.Y) * n13.Y + math.abs(v22.LookVector.Y) * n13.Z) + 12);
				end;
			end;
			local tbl9 = { n12 };
			for _, v22 in ipairs(v18.CandidateRaises) do
				table.insert(tbl9, v20 + v22);
			end;
			table.sort(tbl9);
			local v22;
			for _, v23 in ipairs(tbl9) do
				if v23 <= v20 + 260 and (not v22 or math.abs(v23 - v22) > 0.5) then
					local vector = Vector3.new(arg2.X, v23, arg2.Z);
					local vector2 = Vector3.new(arg3.X, v23, arg3.Z);
					local v24 = tbl7.FindRouteBlocker(arg, arg2, vector, 0);
					local flag10 = not v24;
					if v24 then
						if flag10 then
							local v25 = tbl7.FindRouteBlocker(arg, vector2, arg3, v18.DescentAllowance, true);
							if not (flag10 or v25) then
								return { vector, vector2, arg3 }, {
									Avoiding = true,
									SafeY = v23,
									DirectBlocker = v21 and v21:GetFullName() or "Terrain",
								};
							end;
						end;
					else
						local v25 = tbl7.FindRouteBlocker(arg, vector, vector2, 0);
						local flag11 = not v25;
						if flag11 then
							local v26 = tbl7.FindRouteBlocker(arg, vector2, arg3, v18.DescentAllowance, true);
							if not (v25 or v26) then
								return { vector, vector2, arg3 }, {
									Avoiding = true,
									SafeY = v23,
									DirectBlocker = v21 and v21:GetFullName() or "Terrain",
								};
							end;
						elseif not v24 and not (v25 or flag11) then
							return { vector, vector2, arg3 }, {
								Avoiding = true,
								SafeY = v23,
								DirectBlocker = v21 and v21:GetFullName() or "Terrain",
							};
						end;
					end;
					v22 = v23;
				end;
			end;
			return { arg2 }, {
				Avoiding = false,
				DirectBlocked = true,
				Holding = true,
				Reason = "no-clear-detour",
				DirectBlocker = v21 and v21:GetFullName() or "Terrain",
			};
		end;
		tbl7.CharSpeedLimit = function()
			local tbl9 = getgenv().CharSpeed;
			if type(tbl9) ~= "table" then
				tbl9 = { cap = tbl7.RouteConfig.TweenSpeed, nextRaise = 0 };
				getgenv().CharSpeed = tbl9;
			end;
			local v18 = tbl7.RouteConfig.TweenSpeed;
			if Settings["FastTween (risk)"] and tick() < tbl7.FastTweenRollbackUntil then
				v18 = math.min(v18, tbl7.RouteConfig.FastTweenSafeSpeed);
			end;
			tbl9.cap = math.clamp(tonumber(tbl9.cap) or tbl7.RouteConfig.TweenSpeed, tbl7.RouteConfig.SpeedFloor, v18);
			tbl9.nextRaise = tonumber(tbl9.nextRaise) or 0;
			return tbl9;
		end;
		tbl7.BackoffFastTween = function(arg)
			if Settings["FastTween (risk)"] then
				tbl7.FastTweenRollbackUntil = tick() + tbl7.RouteConfig.FastTweenRollbackDuration;
				arg.cap = math.min(arg.cap, tbl7.RouteConfig.FastTweenSafeSpeed);
				arg.nextRaise = tbl7.FastTweenRollbackUntil;
			end;
		end;
		tbl7.PlayToTargetTween = function(arg, arg2, arg3, arg4, arg5)
			if not arg or typeof(arg2) ~= "CFrame" then return; end;
			local character = localPlayer.Character;
			local humanoid = character and (character:FindFirstChildOfClass("Humanoid"));
			if not character or arg.Parent ~= character or not humanoid or humanoid.Health <= 0 then return; end;
			local flag9, v18 = arg5 ~= false, TweenManager.currentTween;
			if v18 and v18.Alive then
				local v19 = tbl7.ActiveConnection;
				if type(v19) ~= "thread" or coroutine.status(v19) == "dead" then
					TweenManager.CancelTweenOnly();
					v18 = nil;
				end;
			end;
			if v18 and v18.Alive and v18.Target and v18.AvoidObstacles == flag9 and tick() - tbl7.LastTP < 1 and arg2 == tbl7.LastCF
				and (TweenManager.currentPart == arg or TweenManager.currentPart and TweenManager.currentPart.Parent == character)
			then
				return v18;
			end;
			if v18 and v18.Alive and v18.Target and v18.AvoidObstacles == flag9 then
				if TweenManager.currentPart ~= arg and TweenManager.currentPart and TweenManager.currentPart.Parent == character then
					TweenManager.currentPart = arg;
				end;
				if TweenManager.currentPart == arg then
					if v18.AvoidObstacles and (v18.Target.Position - arg2.Position).Magnitude >= tbl7.RouteConfig.ReplanDistance then
						v18.RouteDirty = true;
						v18.RouteReplans = 0;
						v18.ReplanWindowStartedAt = tick();
					end;
					v18.Target = arg2;
					v18.Speed = tbl7.RouteConfig.TweenSpeed;
					v18.Epsilon = tonumber(arg4) or 2.5;
					tbl7.LastTP = tick();
					tbl7.LastCF = arg2;
					TweenManager.currentGoal = arg2;
					return v18;
				end;
			end;
			TweenManager.CancelTweenOnly();
			if tbl7.ActiveConnection and coroutine.status(tbl7.ActiveConnection) == "suspended" then
				pcall(coroutine.close, tbl7.ActiveConnection);
			end;
			local v19 = tbl7.RouteConfig.TweenSpeed;
			arg4 = tonumber(arg4) or 2.5;
			tbl7.LastTP = tick();
			tbl7.LastCF = arg2;
			local flag10, v20 = false;
			local tbl9 = {
				Target = arg2,
				Speed = v19,
				Epsilon = arg4,
				AvoidObstacles = flag9,
				Route = nil,
				RouteIndex = 1,
				RouteInfo = nil,
				RouteDirty = true,
				RoutePlannedTarget = arg2.Position,
				NextRoutePlanAt = 0,
				NextRouteProbeAt = 0,
				LastMoveDirection = nil,
				ProgressTarget = arg2.Position,
				RouteReplans = 0,
				ReplanWindowStartedAt = tick(),
				Alive = true,
			};
			local function fn26()
				tbl9.Alive = false;
				if tbl7.ActiveConnection == v20 then
					tbl7.ActiveConnection = nil;
				end;
				if TweenManager.currentTween == tbl9 then
					TweenManager.currentTween = nil;
					TweenManager.currentPart = nil;
					TweenManager.currentGoal = nil;
					TweenManager.TweenRunning = false;
				end;
				if getgenv().Tween == tbl9 then
					getgenv().Tween = nil;
				end;
			end;
			tbl9.Pause = function(arg6)
				flag10 = true;
				if v20 and coroutine.status(v20) == "suspended" then
					pcall(coroutine.close, v20);
				end;
			end;
			tbl9.Cancel = function(arg6)
				arg6:Pause();
				fn26();
			end;
			tbl9.Destroy = function(arg6)
				arg6:Cancel();
			end;
			v20 = coroutine.create(function()
				local v21, v22, tbl10, tbl11 = arg.Position, tbl9.Target;
				if tbl9.AvoidObstacles then
					tbl10, tbl11 = tbl7.BuildRoute(character, v21, v22.Position);
				else
					tbl10 = { v22.Position };
					tbl11 = { Avoiding = false };
				end;
				local n12 = 1;
				local _ = tbl10[n12];
				local v23 = (_ - v21).Magnitude;
				tbl9.Route = tbl10;
				tbl9.RouteIndex = n12;
				tbl9.RouteInfo = tbl11;
				tbl9.RoutePlannedTarget = v22.Position;
				tbl9.RouteDirty = false;
				tbl9.NextRoutePlanAt = tick() + (tbl11.DirectBlocked and tbl7.RouteConfig.FailedRouteBackoff or tbl7.RouteConfig.ReplanCooldown);
				tbl9.NextRouteProbeAt = tick() + tbl7.RouteConfig.ReplanCooldown;
				local n13 = 1 / 0;
				local now = tick();
				local flag11, v24 = true;
				local n14, n15 = 0, 0;
				local now2, now3, v25;
				while true do
					local v26 = flag10;
					if v26 then break; end;
					local character2 = localPlayer.Character;
					local humanoid2 = character2 and (character2:FindFirstChildOfClass("Humanoid"));
					if character2 ~= character or arg.Parent ~= character2 or not humanoid2 or humanoid2.Health <= 0 or arg.Anchored
						or tbl11.Holding and tick() - tbl7.LastCall > 2
					then
						break;
					end;
					local v27 = tbl7.RunService.Heartbeat:Wait();
					local v28 = tbl7.CharSpeedLimit();
					tbl9.Speed = tbl7.RouteConfig.TweenSpeed;
					local v29 = arg.Position;
					if tbl9.Target ~= v22 then
						local v30 = tbl9.Target.Position;
						local v31 = (v30 - v22.Position).Magnitude;
						local flag12 = tbl9.AvoidObstacles and (v30 - tbl9.RoutePlannedTarget).Magnitude >= tbl7.RouteConfig.ReplanDistance;
						if flag12 and not tbl9.RouteDirty then
							tbl9.RouteReplans = 0;
							tbl9.ReplanWindowStartedAt = tick();
						end;
						if flag12 then
							tbl9.RouteDirty = true;
						end;
						v22 = tbl9.Target;
						if not tbl11.Holding then
							tbl10[#tbl10] = v30;
							if tbl11.Avoiding and #tbl10 >= 3 then
								tbl10[#tbl10 - 1] = Vector3.new(v30.X, tbl11.SafeY, v30.Z);
							end;
						end;
						_ = tbl10[n12];
						v23 = (_ - v21).Magnitude;
						if v31 > 0.5 then
							now2 = nil;
							now3 = nil;
						end;
						if (v30 - tbl9.ProgressTarget).Magnitude >= tbl7.RouteConfig.ProgressRetargetDistance then
							n13 = 1 / 0;
							now = tick();
							tbl9.ProgressTarget = v30;
							v25 = nil;
							flag11 = true;
						end;
					end;
					local n16 = n12 >= #tbl10 and tbl9.Epsilon or 0.05;
					if v23 <= n16 and not tbl9.RouteDirty then
						if n12 < #tbl10 then
							if (_ - v29).Magnitude <= 6 then
								now2 = now2 or tick();
								if tick() - now2 >= tbl7.RouteConfig.WaypointSettleTime then
									n12 += 1;
									_ = tbl10[n12];
									v23 = (_ - v29).Magnitude;
									tbl9.RouteIndex = n12;
									tbl9.RouteReplans = 0;
									tbl9.ReplanWindowStartedAt = tick();
									v21 = v29;
									now2 = nil;
									now3 = nil;
									n13 = 1 / 0;
									now = tick();
									v25 = nil;
									flag11 = true;
									v24 = nil;
									n14 = 0;
									n15 = 0;
								end;
							else
								v23 = (_ - v29).Magnitude;
								v21 = v29;
								now2 = nil;
							end;
						elseif tbl11.Holding then
							local v30 = (_ - v29).Magnitude;
							v21 = v29;
							local v31;
							now2 = v31;
							local v32;
							now3 = v32;
						elseif (v22.Position - v29).Magnitude <= tbl9.Epsilon then
							local now4 = now3 or tick();
							local v30;
							if tick() - now4 >= tbl7.RouteConfig.FinalSettleTime then
								now2 = v30;
								now3 = now4;
								break;
							end;
							now2 = v30;
							now3 = now4;
						else
							local v30 = (_ - v29).Magnitude;
							v21 = v29;
							now2 = nil;
							now3 = nil;
						end;
					elseif v23 > n16 or tbl9.RouteDirty then
						local v30;
						now2 = v30;
						local v31;
						now3 = v31;
					end;
					if tbl9.AvoidObstacles and tbl11.DirectBlocked and tick() >= tbl9.NextRoutePlanAt then
						tbl9.RouteDirty = true;
					end;
					if tbl9.AvoidObstacles and tick() >= tbl9.NextRouteProbeAt and (_ - v29).Magnitude > 8 then
						tbl9.NextRouteProbeAt = tick() + tbl7.RouteConfig.ReplanCooldown;
						local flag12 = n12 >= #tbl10;
						local n17 = flag12 and tbl7.RouteConfig.EndpointAllowance or 0;
						if tbl7.FindRouteBlocker(character, v29, _, n17, flag12) and not tbl11.DirectBlocked then
							tbl9.RouteDirty = true;
						end;
					end;
					if tbl9.AvoidObstacles and tbl9.RouteDirty and tick() >= tbl9.NextRoutePlanAt then
						local now4 = tick();
						if now4 - tbl9.ReplanWindowStartedAt >= tbl7.RouteConfig.ReplanWindow then
							tbl9.RouteReplans = 0;
							tbl9.ReplanWindowStartedAt = now4;
						end;
						if tbl9.RouteReplans >= tbl7.RouteConfig.MaxReplansPerWindow then
							tbl9.NextRoutePlanAt = tbl9.ReplanWindowStartedAt + tbl7.RouteConfig.ReplanWindow;
						else
							if tbl9.AvoidObstacles then
								tbl10, tbl11 = tbl7.BuildRoute(character, v29, v22.Position);
							else
								tbl10 = { v22.Position };
								tbl11 = { Avoiding = false };
							end;
							n12 = 1;
							_ = tbl10[n12];
							v23 = (_ - v29).Magnitude;
							tbl9.Route = tbl10;
							tbl9.RouteIndex = n12;
							tbl9.RouteInfo = tbl11;
							tbl9.RoutePlannedTarget = v22.Position;
							tbl9.ProgressTarget = v22.Position;
							tbl9.RouteDirty = false;
							tbl9.NextRoutePlanAt = now4 + (tbl11.DirectBlocked and tbl7.RouteConfig.FailedRouteBackoff or tbl7.RouteConfig.ReplanCooldown);
							tbl9.NextRouteProbeAt = now4 + (tbl11.DirectBlocked and tbl7.RouteConfig.FailedRouteBackoff or tbl7.RouteConfig.ReplanCooldown);
							tbl9.RouteReplans = tbl9.RouteReplans + 1;
							v21 = v29;
							now2 = nil;
							now3 = nil;
							n13 = 1 / 0;
							now = now4;
							v25 = nil;
							flag11 = true;
							v24 = nil;
							n14 = 0;
							n15 = 0;
						end;
					end;
					local v30 = (_ - v29).Magnitude;
					if v24 then
						local n17 = v29 - v24;
						local v31, n18 = n17.Magnitude, tbl9.LastMoveDirection and n17:Dot(tbl9.LastMoveDirection) or 0;
						local v32 = tbl9.LastMoveDirection and (n17 - tbl9.LastMoveDirection * n18).Magnitude or v31;
						if v31 > 3 and v31 < tbl7.RouteConfig.SnapDrift and (n18 < -2 or v32 > 2) then
							n14 += 1;
							n15 += v31;
							if n14 >= 3 and n15 >= 12 and tbl9.AvoidObstacles then
								local v33, v34, v35 = (_ - v29).Magnitude;
								v28.cap = math.max(v28.cap * 0.8, tbl7.RouteConfig.SpeedFloor);
								v28.nextRaise = tick() + 2;
								local flag12 = n12 >= #tbl10;
								if tbl7.FindRouteBlocker(character, v29, _, flag12 and tbl7.RouteConfig.EndpointAllowance or 0, flag12)
									and not tbl11.DirectBlocked and tick() >= tbl9.NextRoutePlanAt
								then
									tbl9.RouteDirty = true;
								end;
								local n19, n20 = 0, 0;
								v21 = v29;
								now2 = v34;
								now3 = v35;
								n14 = n19;
								n15 = n20;
							end;
						else
							n14 = 0;
							n15 = 0;
						end;
						if n18 < -tbl7.RouteConfig.FastTweenRollbackDistance then
							tbl7.BackoffFastTween(v28);
						end;
					end;
					if v30 < n13 - 5 then
						n13 = v30;
						now = tick();
					elseif tick() - now > 2.5 then
						if tbl9.AvoidObstacles then
							v23 = (_ - v29).Magnitude;
							now2 = nil;
							now3 = nil;
							v28.cap = math.max(v28.cap * 0.75, tbl7.RouteConfig.SpeedFloor);
							v28.nextRaise = tick() + 3;
							if tick() >= tbl9.NextRoutePlanAt then
								tbl9.RouteDirty = true;
							end;
							v21 = v29;
							now = tick();
						else
							flag11 = false;
						end;
					end;
					if flag11 and v24 and v25 and v30 > v25 + tbl7.RouteConfig.SnapDrift then
						now2 = nil;
						now3 = nil;
						v28.cap = math.max(v28.cap * 0.7, tbl7.RouteConfig.SpeedFloor);
						v28.nextRaise = tick() + 3;
						if tbl9.AvoidObstacles and tbl11.Avoiding and n12 > 1 and tick() >= tbl9.NextRoutePlanAt then
							tbl9.RouteDirty = true;
						end;
						v21 = v29;
					elseif flag11 and v24 and (v29 - v24).Magnitude > tbl7.RouteConfig.SnapDrift then
						if tbl9.AvoidObstacles and tbl11.Avoiding and n12 > 1 and tick() >= tbl9.NextRoutePlanAt then
							tbl9.RouteDirty = true;
						end;
						v21 = v29;
						local v31;
						now2 = v31;
						local v32;
						now3 = v32;
					end;
					local n17 = _ - v21;
					local v31, v32 = n17.Magnitude, math.min(math.min(tbl9.Speed, v28.cap, tbl7.RouteConfig.TweenSpeed) * v27, tbl7.RouteConfig.StepMax);
					if v31 > v32 and tick() >= v28.nextRaise then
						if Settings["FastTween (risk)"] then
							v28.cap = math.min(v28.cap + tbl7.RouteConfig.FastTweenRecoveryAcceleration * math.min(v27, 0.07), tbl9.Speed, tbl7.RouteConfig.TweenSpeed);
						else
							v28.cap = math.min(v28.cap * 1.08, tbl9.Speed, tbl7.RouteConfig.TweenSpeed);
							v28.nextRaise = tick() + 1.5;
						end;
					end;
					v21 = if v31 <= v32 then _ else if v31 <= 0.05 then _ else v21 + n17 / v31 * v32;
					v23 = (_ - v21).Magnitude;
					tbl9.LastMoveDirection = v31 > 0.05 and n17 / v31 or nil;
					fn20();
					getgenv().noclip = true;
					arg.CFrame = CFrame.new(v21);
					arg.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
					arg.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
					v25 = v30;
					v24 = v21;
				end;
				if not flag10 and arg.Parent == localPlayer.Character and not tbl11.Holding
					and (tbl9.Target.Position - arg.Position).Magnitude <= tbl9.Epsilon
				then
					arg.CFrame = tbl9.Target;
					arg.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
					arg.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
				end;
				fn26();
			end);
			tbl7.ActiveConnection = v20;
			TweenManager.currentTween = tbl9;
			TweenManager.currentPart = arg;
			TweenManager.currentGoal = arg2;
			TweenManager.TweenRunning = true;
			getgenv().Tween = tbl9;
			if not (coroutine.resume(v20)) then
				tbl9:Cancel();
				return;
			end;
			return tbl9;
		end;
		tbl7.TouchPortalPart = function(arg, arg2)
			if arg and arg2 then
				pcall(function()
					if typeof(firetouchinterest) == "function" then
						firetouchinterest(arg, arg2, 0);
						firetouchinterest(arg, arg2, 1);
					end;
				end);
				pcall(function()
					if typeof(firesignal) == "function" then
						firesignal(arg2.Touched, arg);
					end;
				end);
				pcall(function()
					if typeof(getconnections) == "function" then
						for _, v18 in ipairs(getconnections(arg2.Touched)) do
							if v18.Function then
								v18.Function(arg);
							else
								v18:Fire(arg);
							end;
						end;
					end;
				end);
			end;
		end;
		tbl7.HandlePortalBoundary = function(arg, arg2)
			local v18 = arg.Position;
			local cframe2, entrance, vector;
			if game.PlaceId == getgenv().CheckPlaceId3 then
				local flag9 = arg2.X > 50000 and arg2.X < 70000;
				local flag10 = v18.X > 50000;
				if flag10 then
					if flag9 == (v18.X < 70000) then return false; end;
				elseif flag9 == flag10 then
					return false;
				end;
				local teleportSpawn = workspace.Map:FindFirstChild("TeleportSpawn");
				if flag9 then
					cframe2 = CFrame.new(4050.31, 5, -1814.12);
					entrance = teleportSpawn and teleportSpawn:FindFirstChild("Entrance");
					vector = Vector3.new(61163.8515625, 11.75, 1819.780029296875);
				elseif v18.Y > 300 and v18.X > 61500 then
					cframe2 = CFrame.new(61726.28, 528, -1559.27);
					entrance = workspace.Map:FindFirstChild("Fishmen");
					if entrance then
						local fishmanCavern = entrance:FindFirstChild("FishmanCavern");
						entrance = fishmanCavern and fishmanCavern:FindFirstChild("Entrance");
					end;
					vector = nil;
				else
					cframe2 = CFrame.new(61170.05, 5, 1952.83);
					entrance = teleportSpawn and teleportSpawn:FindFirstChild("Exit");
					vector = Vector3.new(3864.679931640625, 6.7399997711181641, -1926.2099609375);
				end;
			else
				if game.PlaceId ~= getgenv().CheckPlaceId2 then return false; end;
				local flag9 = arg2.Z > 25000 and arg2.X > -2000 and arg2.X < 3000;
				local flag10 = v18.Z > 25000 and v18.X > -2000;
				if flag10 then
					if flag9 == (v18.X < 3000) then return false; end;
				elseif flag9 == flag10 then
					return false;
				end;
				local vector2;
				if flag9 then
					cframe2 = CFrame.new(-6496.89, 89.03, -116.51);
					local ghostShip = workspace.Map:FindFirstChild("GhostShip");
					entrance = ghostShip and ghostShip:FindFirstChild("Teleport");
					vector2 = Vector3.new(923.21002197265625, 126.97000122070312, 32852.828125);
				else
					cframe2 = CFrame.new(920.48, 154.9, 32838.96);
					local ghostShipInterior = workspace.Map:FindFirstChild("GhostShipInterior");
					entrance = ghostShipInterior and ghostShipInterior:FindFirstChild("Teleport");
					vector2 = Vector3.new(-6508.5498046875, 89.029998779296875, -132.83999633789062);
				end;
				vector = vector2;
			end;
			if (v18 - cframe2.Position).Magnitude > 25 then
				tbl7.PlayToTargetTween(arg, cframe2, tbl7.RouteConfig.TweenSpeed, 8, false);
				return true;
			end;
			tbl7.EntranceInFlight = true;
			TweenManager.CancelTweenOnly();
			local v19 = arg:FindFirstChild("FloatForce");
			if v19 then
				v19:Destroy();
			end;
			if flag6 then
				CollectionService:RemoveTag(localPlayer, "Teleporting");
				flag6 = false;
				n9 = 0;
			end;
			tbl7.TouchPortalPart(arg, entrance);
			if vector then
				pcall(function()
					game.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", vector);
				end);
			end;
			task.wait(1.5);
			tbl7.EntranceInFlight = false;
			return true;
		end;
		TryPortalTeleport = function(arg, arg2)
			if not Settings["Use Portal Teleport"] then return false; end;
			local v18 = (arg2.Position - arg.Position).Magnitude;
			local portalPortal = localPlayer.Character:FindFirstChild("Portal-Portal") or localPlayer.Backpack:FindFirstChild("Portal-Portal");
			local v19 = tbl4[game.Workspace:GetAttribute("MAP")];
			if not (portalPortal and v19 and v18 >= 1500 and portalPortal.Level.Value > 200) then
				return false;
			end;
			local v20 = fn25(arg.Position);
			local v21 = fn25(arg2.Position);
			if v20 and v20.Name == "Sea" then
				v20 = nil;
			end;
			if v21 and v21.Name == "Sea" then
				v21 = nil;
			end;
			if v20 and v21 and v20 == v21 then return false; end;
			local tbl9 = {};
			for k, v22 in pairs(v19) do
				local v23 = (arg2.Position - v22).Magnitude;
				if v23 <= 3000 and v18 - v23 >= 1500 then
					table.insert(tbl9, { Name = k, Position = v22 });
				end;
			end;
			table.sort(tbl9, function(arg3, arg4)
				return (arg2.Position - arg3.Position).Magnitude < (arg2.Position - arg4.Position).Magnitude;
			end);
			if not (#tbl9 ~= 0 and fn22()) then return false; end;
			tbl7.EntranceInFlight = true;
			TweenManager.CancelTweenOnly();
			local flag9 = false;
			pcall(function()
				getgenv().noclip = true;
				local tbl10 = {};
				for _, v22 in ipairs(tbl9) do
					table.insert(tbl10, v22.Name);
				end;
				local v22 = fn23(tbl10);
				if v22 then
					local n12 = tick() + 5;
					while true do
						task.wait(0.2);
						if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and (localPlayer.Character.HumanoidRootPart.Position - v19[v22]).Magnitude < 500
							or n12 < tick()
						then
							flag9 = true;
							return;
						end;
					end;
				end;
			end);
			tbl7.EntranceInFlight = false;
			return flag9;
		end;
		TryCastleGate = function(arg, arg2)
			if CastleGateBusy then
				return true;
			elseif game.PlaceId ~= getgenv().CheckPlaceId or not Settings["Use Castle Gates"] then
				return false;
			end;
			local now = tick();
			local v18 = CastleGateBlockUntil;
			if v18 then
				if now < v18 then return false; end;
			elseif now < 0 then
				return false;
			end;
			local v19 = (arg2.Position - arg.Position).Magnitude;
			local map = workspace:FindFirstChild("Map");
			local boatCastle = map and map:FindFirstChild("Boat Castle");
			if v19 < 1500 or not boatCastle then return false; end;
			local commF = game.ReplicatedStorage.Remotes.CommF_;
			local Net = require(game.ReplicatedStorage.Modules.Net);
			if tick() - (CastleGateCheckAt or 0) > 30 then
				CastleGateCheckAt = tick();
				local ok3, result5 = pcall(commF.InvokeServer, commF, "GetUnlockables");
				CastleGateEntrance = ok3 and type(result5) == "table" and result5.DefeatedIndraTrueForm == true;
				local ok4, result6 = pcall(function()
					return Net:RemoteFunction("BoatCastleTeleporters"):InvokeServer("GetInfo", "MapTeleportC");
				end);
				CastleGateC = ok4 and type(result6) == "table" and result6.isUnlocked == true;
			end;
			if CastleGateBusy or tbl7.EntranceInFlight then return true; end;
			local tbl9;
			for k, v20, v32, v42 in string.gmatch("MapTeleportA:Turtle:MapTeleportB:E|MapTeleportB:Waterfall:MapTeleportA:E|MapTeleportC:TikiOutpost:MapTeleportC:C", "(%w+):(%w+):(%w+):(%w)") do
				local child = boatCastle:FindFirstChild(k);
				local child2 = map:FindFirstChild(v20);
				local flag9 = false;
				if child2 then
					child2 = child2:FindFirstChild(v32);
					flag9 = true;
				elseif child then
					flag9 = true;
				end;
				if flag9 then
					if child then
						child = child:FindFirstChild("Hitbox");
						child2 = child2 and child2:FindFirstChild("Hitbox");
					elseif child2 then
						child2 = child2 and child2:FindFirstChild("Hitbox");
					end;
				end;
				if child then
					if not child2 or not (v42 == "E" and CastleGateEntrance) and not (v42 == "C" and CastleGateC) then
						continue;
					end;
				else
					continue;
				end;
				for _, v21 in ipairs({ { child, child2 }, { child2, child } }) do
					local n12 = (v21[1].Position - arg.Position).Magnitude + (arg2.Position - v21[2].Position).Magnitude;
					if v19 - n12 >= 1500 and (not tbl9 or n12 < tbl9.Cost) then
						tbl9 = { From = v21[1], To = v21[2], Kind = v42, Cost = n12 };
					end;
				end;
			end;
			if not tbl9 then return false; end;
			local flag9, v20, fn26;
			if tbl9.Kind == "C" then
				local v21 = arg.Parent;
				local ok3, result5 = pcall(require(game.ReplicatedStorage.Util.IsTransformed), v21);
				if not ok3 or result5 then
					return false;
				elseif (tbl9.From.Position - arg.Position).Magnitude > 8 then
					tbl7.PlayToTargetTween(arg, tbl9.From.CFrame, tbl7.RouteConfig.TweenSpeed, 8, false);
					return true;
				end;
				CastleGateBusy = true;
				tbl7.EntranceInFlight = true;
				flag9 = false;
				pcall(function()
					TweenManager.CancelTweenOnly();
					fn20();
					local v22 = arg:FindFirstChild("FloatForce");
					if v22 then
						v22:Destroy();
					end;
					if tbl9.Kind == "E" then
						local response = commF:InvokeServer("requestEntrance", tbl9.To.Position);
						if typeof(response) == "Vector3" and arg.Parent then
							arg.CFrame = CFrame.new(response);
						end;
					else
						local v23 = tbl9.To.Parent:GetAttribute("Pivot");
						if typeof(v23) == "CFrame" then
							arg.CFrame = v23;
							Net:RemoteFunction("BoatCastleTeleporters"):InvokeServer("InitiateTeleport", tbl9.From.Parent);
							arg.CFrame = v23;
						end;
					end;
					local n12 = tick() + 5;
					repeat
						task.wait(0.2);
						flag9 = arg.Parent ~= nil and (arg.Position - tbl9.To.Position).Magnitude < 500;
					until flag9 or n12 < tick();
					if flag9 then
						arg.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
						arg.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
					end;
				end);
				v20 = pcall;
				fn26 = function()
					fn20();
					tbl7.EnsureFloatForce(arg);
					if flag9 then
						local v22 = tbl7.PlayToTargetTween(arg, arg.CFrame + Vector3.new(0, 20, 0), tbl7.RouteConfig.TweenSpeed, 8, false);
						local n12 = tick() + 3;
						if v22 then
							while v22.Alive and tick() < n12 do
								fn20();
								task.wait(0.1);
							end;
						end;
						local n13 = tick() + 1.75;
						while tick() < n13 do
							fn20();
							task.wait(0.1);
						end;
					end;
				end;
			elseif (tbl9.From.Position - arg.Position).Magnitude > 8 then
				tbl7.PlayToTargetTween(arg, tbl9.From.CFrame, tbl7.RouteConfig.TweenSpeed, 8, false);
				return true;
			else
				CastleGateBusy = true;
				tbl7.EntranceInFlight = true;
				flag9 = false;
				pcall(function()
					TweenManager.CancelTweenOnly();
					fn20();
					local v21 = arg:FindFirstChild("FloatForce");
					if v21 then
						v21:Destroy();
					end;
					if tbl9.Kind == "E" then
						local response = commF:InvokeServer("requestEntrance", tbl9.To.Position);
						if typeof(response) == "Vector3" and arg.Parent then
							arg.CFrame = CFrame.new(response);
						end;
					else
						local v22 = tbl9.To.Parent:GetAttribute("Pivot");
						if typeof(v22) == "CFrame" then
							arg.CFrame = v22;
							Net:RemoteFunction("BoatCastleTeleporters"):InvokeServer("InitiateTeleport", tbl9.From.Parent);
							arg.CFrame = v22;
						end;
					end;
					local n12 = tick() + 5;
					repeat
						task.wait(0.2);
						flag9 = arg.Parent ~= nil and (arg.Position - tbl9.To.Position).Magnitude < 500;
					until flag9 or n12 < tick();
					if flag9 then
						arg.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
						arg.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
					end;
				end);
				v20 = pcall;
				fn26 = function()
					fn20();
					tbl7.EnsureFloatForce(arg);
					if flag9 then
						local v21 = tbl7.PlayToTargetTween(arg, arg.CFrame + Vector3.new(0, 20, 0), tbl7.RouteConfig.TweenSpeed, 8, false);
						local n12 = tick() + 3;
						if v21 then
							while v21.Alive and tick() < n12 do
								fn20();
								task.wait(0.1);
							end;
						end;
						local n13 = tick() + 1.75;
						while tick() < n13 do
							fn20();
							task.wait(0.1);
						end;
					end;
				end;
			end;
			v20(fn26);
			tbl7.EntranceInFlight = false;
			CastleGateBusy = false;
			local now2 = tick();
			CastleGateBlockUntil = flag9 and now2 + 5 or now2 + 30;
			return true;
		end;
		toTarget = function(cFrame, cframe2, locations)
			if typeof(cFrame) ~= "CFrame" then return; end;
			local character = localPlayer.Character;
			if not character or not (character:FindFirstChild("HumanoidRootPart")) then return; end;
			local humanoidRootPart, humanoid = character.HumanoidRootPart, character:FindFirstChildOfClass("Humanoid");
			if not humanoid then return; end;
			if FruitDropBusy and not locations then return; end;
			if tbl7.EntranceInFlight then return; end;
			tbl7.LastCall = tick();
			if humanoid and humanoid.Sit then
				TweenManager.CancelCurrent();
				task.wait(0.1);
				getgenv().noclip = false;
				VirtualInputManager:SendKeyEvent(true, "Space", false, game);
				task.wait();
				VirtualInputManager:SendKeyEvent(false, "Space", false, game);
				task.wait(0.1);
				if humanoidRootPart:FindFirstChild("EffectsSY") then
					humanoidRootPart.EffectsSY:Destroy();
				end;
				humanoid.Jump = true;
				task.wait(0.1);
				humanoidRootPart.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 10, 0);
				return;
			end;
			if not (humanoidRootPart:FindFirstChild("FloatForce")) then
				tbl7.EnsureFloatForce(humanoidRootPart);
			end;
			local v18, flag9, _, worldOrigin = (cFrame.Position - humanoidRootPart.Position).Magnitude, false, false, workspace:FindFirstChild("_WorldOrigin");
			locations = worldOrigin and (worldOrigin:FindFirstChild("Locations"));
			local submergedIsland = locations and (locations:FindFirstChild("Submerged Island"));
			if submergedIsland and submergedIsland:IsA("BasePart") then
				locations = submergedIsland:FindFirstChild("Mesh");
				if locations and locations:IsA("DataModelMesh") then
					local n12 = locations.Scale.X / 2 + 8;
					flag9 = (cFrame.Position - submergedIsland.Position).Magnitude <= n12;
					_ = (humanoidRootPart.Position - submergedIsland.Position).Magnitude <= n12;
				end;
			end;
			local flag10 = game.PlaceId == getgenv().CheckPlaceId and flag9 ~= _;
			if Settings["Teleport Y"] then
				locations = Settings["% Health Player"] or 40;
				if humanoid.Health / humanoid.MaxHealth < locations / 100 then
					flag8 = true;
				elseif humanoid.Health / humanoid.MaxHealth > 0.8 then
					flag8 = false;
				end;
			else
				flag8 = false;
			end;
			local flag11 = tbl7.RouteConfig.Enabled and not ReadyToDodge and not flag8 and not flag9 and not _ and not tbl7.IsSpecialRoutePoint(humanoidRootPart.Position) and not tbl7.IsSpecialRoutePoint(cFrame.Position);
			locations = cframe2 and 8 or 50;
			cframe2 = if v18 < locations then if flag8 then false else if ReadyToDodge then false else if flag10 then false else if flag11 then tbl7.FindRouteBlocker(character, humanoidRootPart.Position, cFrame.Position, tbl7.RouteConfig.EndpointAllowance, true) ~= nil else false else false;
			if v18 < locations and not flag8 and not ReadyToDodge and not flag10 and not cframe2 then
				TweenManager.CancelTweenOnly();
				fn20();
				humanoidRootPart.CFrame = cFrame;
				return;
			end;
			if game.PlaceId ~= 0x6F64CB3EB44F then
				local cframe3 = CFrame.new(28609.392578125, 14896.533203125, 106.42165374755859);
				if game.PlaceId == getgenv().CheckPlaceId and (cFrame.Position - cframe3.Position).Magnitude > 3000
					and (cframe3.Position - humanoidRootPart.Position).Magnitude <= 3000
				then
					tbl7.PlayToTargetTween(humanoidRootPart, cframe3, 400, 8, false);
					if (cframe3.Position - humanoidRootPart.Position).Magnitude < 8 then
						game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check");
						game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "TeleportBack");
						TweenManager.CancelCurrent();
					end;
					return;
				end;
				if game.PlaceId == getgenv().CheckPlaceId and flag9 and not _ then
					cframe2 = CFrame.new(-16269.4082, 23.9799957, 1371.66235, -0.999388933, 0, -0.0349550731, 0, 1, 0, 0.0349550731, 0, -0.999388933);
					if TryPortalTeleport(humanoidRootPart, cframe2) then return; end;
					tbl7.PlayToTargetTween(humanoidRootPart, cframe2, 350, 8, false);
					if (cframe2.Position - humanoidRootPart.Position).Magnitude < 8 then
						game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer(unpack({ [1] = "TravelToSubmergedIsland" }));
						game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ [1] = "SetLastSpawnPoint", [2] = "SubmergedIsland" }));
						TweenManager.CancelCurrent();
					end;
					return;
				end;
				if game.PlaceId == getgenv().CheckPlaceId and not flag9 and _ then
					locations = CFrame.new(11427.9189, -2156.36401, 9726.24023, -0.929097056, -7.17796156e-34, 0.369835705, -7.17796156e-34, 1, 1.37611875e-34, -0.369835705, -1.37611875e-34, -0.929097056);
					tbl7.PlayToTargetTween(humanoidRootPart, locations, 350, 8, false);
					if (locations.Position - humanoidRootPart.Position).Magnitude < 8 then
						local str7 = "RF/SubmarineTransportation";
						game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild(str7):InvokeServer(unpack({ [1] = "GetAvailableLocations" }));
						game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild(str7):InvokeServer(unpack({ [1] = "InitiateTeleport", [2] = "Tiki Outpost" }));
						TweenManager.CancelCurrent();
					end;
					return;
				end;
				if TryPortalTeleport(humanoidRootPart, cFrame) then return; end;
				if Settings["Use Home Teleport"] and v18 > 3250 and tick() >= (HomeTeleportBlockUntil or 0) and not flag8
					and not ReadyToDodge and localPlayer.Data.Level.Value >= 30
				then
					local v19 = GetHomeReadyPosition();
					if v19 and v18 - (cFrame.Position - v19).Magnitude > 3250 then
						HomeTeleportBlockUntil = tick() + 8;
						tbl7.EntranceInFlight = true;
						TweenManager.CancelTweenOnly();
						humanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
						local _, result5 = pcall(function()
							return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TeleportToSpawn");
						end);
						local n12 = _ and type(result5) == "number" and math.max(result5 - workspace:GetServerTimeNow(), 0) or 0;
						HomeTeleportBlockUntil = tick() + math.max(n12, 8);
						local n13 = tick() + 6;
						repeat
							task.wait(0.2);
							result5 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and (localPlayer.Character.HumanoidRootPart.Position - v19).Magnitude < 500;
						until result5 or tick() > n13;
						tbl7.EntranceInFlight = false;
						return;
					end;
				end;
				if tbl7.HandlePortalBoundary(humanoidRootPart, cFrame.Position) then return; end;
				local v19, _, v20, v21 = fn25(humanoidRootPart.Position), fn25(cFrame.Position), fn24(cFrame.Position), fn24(humanoidRootPart.Position);
				local flag12 = _ and _.Name == "Celestial Domain" and (if v19 then v19.Name ~= "Celestial Domain" else not v19);
				local str7 = "RF/CelestialDomainTransportation";
				local str8 = "InitiateTeleportToTemple";
				if flag12 then
					local v22 = DetectNpcOni();
					if not v22 or not (v22:FindFirstChild("HumanoidRootPart")) then
						return;
					end;
					local n12 = v22.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20);
					tbl7.PlayToTargetTween(humanoidRootPart, n12, 350, 12, false);
					if (n12.Position - humanoidRootPart.Position).Magnitude < 300 then
						game:GetService("ReplicatedStorage").Modules.Net:WaitForChild(str7):InvokeServer(str8);
						CelestialDomainController:LoadMap();
						TweenManager.CancelCurrent();
						task.wait(1);
					end;
					return;
				end;
				local flag13 = v20 and (v20.Name == "Celestial Domain (Interior)" or v20.Name == "Celestial Domain <Interior>");
				if flag13 then
					local str9 = "InitiateTeleportToInterior";
					if v19 and v19.Name == "Celestial Domain" then
						game:GetService("ReplicatedStorage").Modules.Net:WaitForChild(str7):InvokeServer(str9);
						TweenManager.CancelCurrent();
						task.wait(1);
						return;
					end;
					local flag14 = v21 and (v21.Name == "Celestial Domain (Interior)" or v21.Name == "Celestial Domain <Interior>");
					if if v19 then v19.Name ~= "Celestial Domain" and not flag14 else not v19 then
						local v22 = DetectNpcOni();
						if not v22 or not (v22:FindFirstChild("HumanoidRootPart")) then
							return;
						end;
						local n12 = v22.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20);
						tbl7.PlayToTargetTween(humanoidRootPart, n12, 350, 12, false);
						if (n12.Position - humanoidRootPart.Position).Magnitude < 300 then
							game:GetService("ReplicatedStorage").Modules.Net:WaitForChild(str7):InvokeServer(str8);
							CelestialDomainController:LoadMap();
							TweenManager.CancelCurrent();
							task.wait(1);
							game:GetService("ReplicatedStorage").Modules.Net:WaitForChild(str7):InvokeServer(str9);
						end;
						return;
					end;
				end;
				if v21 and (v21.Name == "Celestial Domain (Interior)" or v21.Name == "Celestial Domain <Interior>")
					and (if v20 then v20.Name ~= "Celestial Domain (Interior)" and v20.Name ~= "Celestial Domain <Interior>" else not v20)
				then
					game:GetService("ReplicatedStorage").Modules.Net:WaitForChild(str7):InvokeServer("Leave");
					TweenManager.CancelCurrent();
					task.wait(1);
					return;
				end;
				if v19 and v19.Name == "Celestial Domain" and (if _ then _.Name ~= "Celestial Domain" else not _) then
					game:GetService("ReplicatedStorage").Modules.Net:WaitForChild(str7):InvokeServer("Leave");
					TweenManager.CancelCurrent();
					return;
				end;
				local now = tick();
				for k, v22 in pairs(tbl7.EntranceSuppressedUntil) do
					if now >= v22 then
						tbl7.EntranceSuppressedUntil[k] = nil;
					end;
				end;
				if tbl7.EntranceInFlight then return; end;
				local flag14, v22, v23;
				for k, v24 in pairs(tbl5) do
					local v25, flag15 = (cFrame.Position - v24).Magnitude, now < (tbl7.EntranceSuppressedUntil[k] or 0);
					if (if flag15 then not flag15 else k ~= "Temple Clock" or v25 <= 3000)
						and ((if flag14 then v25 < flag14 else not flag14) or math.abs(v25 - flag14) <= 0.001 and tostring(k) < tostring(v22))
					then
						flag14 = v25;
						v22 = k;
						v23 = v24;
					end;
				end;
				local v24 = tbl7.EntranceName;
				local v25 = v24 and tbl5[v24];
				if v25 and flag14 then
					local v26, flag15 = (cFrame.Position - v25).Magnitude, now < (tbl7.EntranceSuppressedUntil[v24] or 0);
					if (if flag15 then not flag15 else v24 ~= "Temple Clock" or v26 <= 3000) and v26 + 750 < v18
						and v26 <= flag14 + 150
					then
						v22 = v24;
						v23 = v25;
						flag14 = v26;
					end;
				end;
				if v23 and flag14 + 750 < v18 then
					if now < tbl7.EntranceBusyUntil then return; end;
					tbl7.EntranceName = v22;
					TweenManager.CancelTweenOnly();
					getgenv().noclip = true;
					fn20();
					tbl7.EntranceInFlight = true;
					local ok3, result5, result6 = pcall(TeleToTempleOfTime);
					fn20();
					flag14 = false;
					local n12 = tick() + 0.75;
					if ok3 and result5 then
						local flag15 = flag14;
						repeat
							local character2 = localPlayer.Character;
							local humanoid2, humanoidRootPart2 = character2 and (character2:FindFirstChildOfClass("Humanoid")), character2 and (character2:FindFirstChild("HumanoidRootPart"));
							if character2 ~= character or not humanoid2 or humanoid2.Health <= 0 then
								break;
							end;
							if humanoidRootPart2 and (humanoidRootPart2.Position - v23).Magnitude < 500 then
								flag15 = true;
								break;
							end;
							task.wait(0.05);
						until tick() >= n12;
						flag14 = flag15;
					end;
					if result6 and result6.Parent == workspace.Map then
						result6:SetAttribute("ClientBorrowed", nil);
						if not flag14 then
							local mapStash = game.ReplicatedStorage:FindFirstChild("MapStash");
							if mapStash then
								result6.Parent = mapStash;
							end;
						end;
					end;
					tbl7.EntranceInFlight = false;
					tbl7.EntranceBusyUntil = tick() + 1.5;
					if ok3 and result5 and flag14 then
						tbl7.EntranceFailures[v22] = nil;
						tbl7.EntranceSuppressedUntil[v22] = nil;
					else
						local n13 = (tbl7.EntranceFailures[v22] or 0) + 1;
						tbl7.EntranceFailures[v22] = n13;
						if n13 >= 2 then
							tbl7.EntranceFailures[v22] = nil;
							tbl7.EntranceSuppressedUntil[v22] = tick() + 8;
						end;
					end;
					return;
				end;
				if game.PlaceId == getgenv().CheckPlaceId and workspace.Map:FindFirstChild("CakeLoaf")
					and workspace.Map.CakeLoaf:FindFirstChild("BigMirror") and workspace.Map.CakeLoaf.BigMirror:FindFirstChild("Main")
					and (Vector3.new(-1990.67, 4532.97, -14973.67) - cFrame.Position).Magnitude <= 1000
					and (Vector3.new(-1990.67, 4532.97, -14973.67) - humanoidRootPart.Position).Magnitude > 1000
				then
					tbl7.PlayToTargetTween(humanoidRootPart, workspace.Map.CakeLoaf.BigMirror.Main.CFrame, 400, 8, false);
					return;
				end;
			end;
			if humanoidRootPart.Position.Y < -60 and humanoidRootPart.Position.Y > -100 then
				humanoidRootPart.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 20, 0);
			end;
			locations = CFrame.new();
			locations = if ReadyToDodge then CFrame.new(0, 150, 0) else if flag8 then CFrame.new(0, Settings["Distance Teleport Y"] or 800, 0) else locations;
			local cFrame2 = cFrame * locations;
			locations = (cFrame2.Position - humanoidRootPart.Position).Magnitude;
			cframe2 = if locations < 3 then if flag11 then tbl7.FindRouteBlocker(character, humanoidRootPart.Position, cFrame2.Position, tbl7.RouteConfig.EndpointAllowance, true) ~= nil else false else false;
			if locations < 3 and not ReadyToDodge and not flag8 and not cframe2 then
				TweenManager.CancelTweenOnly();
				humanoidRootPart.CFrame = cFrame2;
			else
				tbl7.PlayToTargetTween(humanoidRootPart, cFrame2, tbl7.RouteConfig.TweenSpeed, nil, flag11);
			end;
		end;
		local fn26 = function()
			local character = localPlayer.Character;
			if not character then return 185; end;
			local attribute = character:GetAttribute("SpeedMultiplier");
			if not (attribute and attribute > 1) then return 185; end;
			return 320;
		end;
		tbl7.RouteConfig.TweenSpeed = fn26();
		task.spawn(function()
			while task.wait(0.1) do
				tbl7.RouteConfig.TweenSpeed = fn26();
			end;
		end);
		RunService.Stepped:Connect(function()
			pcall(function()
				local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart");
				if type(TweenManager.currentTween) == "table" and TweenManager.currentTween.Alive and TweenManager.currentPart == humanoidRootPart
					or Settings["Start Farm"] and humanoidRootPart:FindFirstChild("FloatForce")
				then
					local descendants, v18 = localPlayer.Character:GetDescendants();
					for _, v19 in next, descendants, v18 do
						if v19:IsA("BasePart") and v19.CanCollide then
							v19.CanCollide = false;
						end;
					end;
				end;
			end);
		end);
		task.spawn(function()
			while task.wait(1) do
				pcall(function()
					if Settings["Start Farm"] and not localPlayer.Character:FindFirstChild("HasBuso") then
						CommF:InvokeServer("Buso");
						task.wait(2);
					end;
				end);
			end;
		end);
		equiptool = function(arg)
			if not FruitDropBusy and arg and localPlayer:FindFirstChild("Backpack") and localPlayer.Backpack:FindFirstChild(arg)
				and not localPlayer.Character.Humanoid.Sit
			then
				localPlayer.Character.Humanoid:EquipTool(localPlayer.Backpack:FindFirstChild(arg));
			end;
		end;
		NameWeapon = function(arg, arg2)
			local fn27 = function(arg3, arg4)
				local v18, v19 = arg4:GetChildren();
				for _, v20 in next, v18, v19 do
					if v20:IsA("Tool") then
						if v20.ToolTip ~= arg then continue; end;
						if arg2 then return 170453038, v20; end;
						return 170453038, v20.Name;
					end;
				end;
			end;
			local v18, v19 = fn27(422664489, localPlayer.Backpack);
			if not v19 then
				local v20;
				v20, v19 = fn27(bit32.bxor(v18, 0x1319B107), localPlayer.Character);
			end;
			return v19;
		end;
		fn17(419089063, "combat");
		local modules = game:GetService("ReplicatedStorage"):WaitForChild("Modules", 60);
		local Mouse = require(game:GetService("ReplicatedStorage"):WaitForChild("Mouse", 60));
		local CombatUtil = require(modules:WaitForChild("CombatUtil", 60));
		local Net = require(modules:WaitForChild("Net", 60));
		local reRegisterAttack = modules.Net:WaitForChild("RE/RegisterAttack", 60);
		local v18 = Net:RemoteEvent("RegisterHit", true);
		local fn27 = function(arg, arg2, arg3)
			local tbl9 = {};
			for k, v19 in pairs(arg:GetChildren()) do
				if v19:IsA("BasePart") and (v19.Position - arg2).Magnitude <= arg3 then
					table.insert(tbl9, v19);
				end;
			end;
			return tbl9;
		end;
		local fn28 = function(arg)
			local tbl9 = {};
			for k, child in pairs(game:GetService("Workspace"):WaitForChild("Enemies"):GetChildren()) do
				table.insert(tbl9, child);
			end;
			if arg then
				for k, child in pairs(game:GetService("Workspace"):WaitForChild("Characters"):GetChildren()) do
					table.insert(tbl9, child);
				end;
			end;
			return tbl9;
		end;
		getgenv().getBladeHits = function(arg, arg2, arg3, arg4)
			local tbl9 = {};
			for _, v19 in pairs(fn28(arg4)) do
				if v19:IsDescendantOf(Workspace) and v19 ~= arg and v19:FindFirstChild("HumanoidRootPart") then
					local v20 = v19.HumanoidRootPart;
					local n12 = Players2:GetPlayerFromCharacter(v19) and arg3 / 1.5 or arg3;
					local tbl10 = { v20.Position };
					if v20.Size.Y > 5 then
						table.insert(tbl10, (v20.CFrame * CFrame.new(0, -v20.Size.Y * 1.5 + 3, 0)).Position);
					end;
					for _, v21 in pairs(tbl10) do
						if (v21 - arg2[1].Position).Magnitude < 10 + n12 + v20.Size.X / 2 then
							for _, v22 in pairs(fn27(v19, arg2[1].Position, n12 + v20.Size.X / 2)) do
								table.insert(tbl9, v22);
							end;
							break;
						end;
					end;
				end;
			end;
			return tbl9;
		end;
		local tbl9 = {
			RightUpperArm = true,
			RightLowerArm = true,
			RightHand = true,
			RightUpperLeg = true,
			RightLowerLeg = true,
			RightFoot = true,
			LeftUpperArm = true,
			LeftLowerArm = true,
			LeftHand = true,
			LeftUpperLeg = true,
			LeftLowerLeg = true,
			LeftFoot = true,
			UpperTorso = true,
			LowerTorso = true,
			Head = true,
		};
		AttackAOE = function(arg, arg2)
			local tbl10 = {};
			local tbl11 = {};
			for _, v19 in getgenv().getBladeHits(localPlayer.Character, { localPlayer.Character.HumanoidRootPart }, arg or 80, arg2) do
				local v20 = CombatUtil:GetRigOfHitPart(v19);
				if v20 and not tbl11[v20] and tbl9[v19.Name] and CombatUtil:IsVulnerable(v20) then
					local v21 = v20:FindFirstChild("Summoner");
					local summoner = localPlayer.Character:FindFirstChild("Summoner");
					if v20 ~= localPlayer.Character then
						if summoner and v20 == summoner.Value.Character then continue; end;
						if Players2:GetPlayerFromCharacter(localPlayer.Character) and v21
							and v21.Value == Players2:GetPlayerFromCharacter(localPlayer.Character)
						then
							continue;
						end;
						table.insert(tbl10, v20 == getgenv().SmartMob and 1 or #tbl10 + 1, { v20, v19 });
						tbl11[v20] = true;
					end;
				end;
			end;
			if #tbl10 > 0 then return tbl10; end;
			return nil;
		end;
		local n12 = 0;
		local fn29 = function(arg, arg2)
			if os.clock() >= n12 then
				local v19 = AttackAOE(arg, arg2);
				if v19 then
					n12 = os.clock() + 0.025;
					local v20 = table.remove(v19, 1);
					reRegisterAttack:FireServer();
					local v21 = v18.FireServer;
					local v22 = v20[1]:FindFirstChild("Head");
					v21(v18, v22 or v20[2], v19, nil, tostring(localPlayer.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15));
				end;
			end;
		end;
		AttackFunction = function(arg)
			if localPlayer.Character.Stun.Value == 0 then
				fn29(arg, false);
			end;
		end;
		getgenv().AttackFunctionnhungSuperTrial = function()
			if localPlayer.Character.Stun.Value == 0 then
				fn29(80, true);
			end;
		end;
		getgenv().AttackFunctionnhungSuper = getgenv().AttackFunctionnhungSuperTrial;
		v_u_50 = nil;
		v_u_52 = time;
		v_u_53 = v_u_52();
		local n13 = 0;
		local fn30 = function()
			local v19 = os.clock();
			if n13 > 0 and v19 - n13 < 0.12 then return false; end;
			n13 = v19;
			return true;
		end;
		local fn31 = function(arg, arg2, arg3, arg4)
			local character = localPlayer.Character;
			if not character then return false; end;
			local primaryPart = character.PrimaryPart or character:FindFirstChild("HumanoidRootPart");
			if not (primaryPart and arg) then return false; end;
			local v19;
			if arg3 then
				v19 = arg.Position;
			else
				local v20 = arg.PrimaryPart or arg:FindFirstChild("HumanoidRootPart") or arg:FindFirstChild("Engine");
				if not v20 then return false; end;
				v19 = v20.Position;
			end;
			if not v19 then return false; end;
			local v20 = (v19 - primaryPart.Position).Unit;
			local v21 = ((Mouse.Hit.Position - primaryPart.Position) * Vector3.new(1, 0, 1)).Unit;
			local v22 = NameWeapon("Blox Fruit");
			local child = v22 and character:FindFirstChild(v22);
			if not child and not character:FindFirstChildOfClass("Tool") then
				child = game:GetService("Players").LocalPlayer.Backpack:FindFirstChild(v22);
			end;
			if not child then return false; end;
			local leftClickRemote = child:FindFirstChild("LeftClickRemote");
			local remoteFunction = child:FindFirstChild("RemoteFunction");
			local remoteEvent = child:FindFirstChild("RemoteEvent");
			if not leftClickRemote then
				if remoteFunction then
					if remoteEvent then
						remoteEvent:FireServer(v19);
						remoteFunction:InvokeServer("TAP");
						return true;
					end;
					remoteFunction:InvokeServer("TAP");
					return true;
				end;
			elseif v22 == "Mammoth-Mammoth" then
				if fn30() then
					leftClickRemote:FireServer(v19);
					return true;
				end;
				return true;
			else
				if arg4 and (v22 == "Kitsune-Kitsune" or v22 == "Gas-Gas")
					and (primaryPart.Position.Y <= v19.Y or (primaryPart.Position - arg4.Position).Magnitude > 3)
				then
					return true;
				end;
				if string.find(child.Name, "Leopard") or string.find(child.Name, "Mammoth") or string.find(child.Name, "Dough") then
					local reRegisterAttack2 = game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RE/RegisterAttack");
					local reRegisterHit = game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RE/RegisterHit");
					if reRegisterAttack2 and reRegisterHit and arg:FindFirstChild("HumanoidRootPart") then
						reRegisterAttack2:FireServer(0.4);
						reRegisterHit:FireServer(arg.HumanoidRootPart, { { arg, arg.HumanoidRootPart } });
						return true;
					end;
					return true;
				elseif not fn30() or pcall(function()
					leftClickRemote:FireServer(v20, 1);
					if arg2 then
						leftClickRemote:FireServer(v21, 1);
					end;
				end) then
					return true;
				end;
			end;
			return false;
		end;
		getgenv().UseFruitM1 = function(arg, arg2, arg3)
			return fn31(arg, arg2, false, arg3);
		end;
		getgenv().UseFruitM1Boat = function(arg, arg2)
			return fn31(arg, arg2, true);
		end;
		getgenv().PathClickM1 = {};
		local fn32 = function(character)
			character.ChildAdded:Connect(function(arg)
				if arg:IsA("Tool") then
					task.wait(0.5);
					local v19 = arg:FindFirstChild("RemoteFunction");
					if v19 then
						local v20 = arg.Name;
						getgenv().PathClickM1[v20] = v19;
					end;
				end;
			end);
		end;
		if localPlayer.Character then
			fn32(localPlayer.Character);
		end;
		localPlayer.CharacterAdded:Connect(fn32);
		local fn33 = function(arg, arg2)
			local flag9 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and arg and arg:FindFirstChild("HumanoidRootPart") and arg.Humanoid.Health > 0 and (localPlayer.Character.HumanoidRootPart.Position - arg.HumanoidRootPart.Position).Magnitude < (arg2 or 70);
			if flag9 then
				if getgenv().SmartMob ~= arg then
					getgenv().SmartMob = arg;
					getgenv().SmartHealth = arg.Humanoid.Health;
					getgenv().SmartTime = tick();
					arg2 = NameWeapon("Blox Fruit", true);
					if arg2
						and (string.find(arg2.Name, "T-Rex") or string.find(arg2.Name, "Kitsune") or string.find(arg2.Name, "Leopard") or string.find(arg2.Name, "Mammoth") or string.find(arg2.Name, "Dough"))
					then
						getgenv().YPosFruit = 7;
					else
						getgenv().YPosFruit = 20;
					end;
				elseif arg.Humanoid.Health < getgenv().SmartHealth then
					getgenv().SmartHealth = arg.Humanoid.Health;
					getgenv().SmartTime = tick();
				elseif tick() - getgenv().SmartTime > 1.5 then
					getgenv().YPosFruit = math.max(0, (getgenv().YPosFruit or 20) - 5);
					getgenv().SmartTime = tick();
				end;
			end;
			return flag9;
		end;
		getgenv().ClickM1 = function(arg, arg2, arg3)
			if fn33(arg, arg2 and 250 or 70) then
				local flag9 = localPlayer.Character and not localPlayer.Character:FindFirstChildOfClass("Tool");
				local backpack = game:GetService("Players").LocalPlayer.Backpack;
				local tRexTRex = flag9 and (backpack:FindFirstChild("T-Rex-T-Rex") or backpack:FindFirstChild("Kitsune-Kitsune") or backpack:FindFirstChild("Leopard-Leopard") or backpack:FindFirstChild("Mammoth-Mammoth") or backpack:FindFirstChild("Dough-Dough"));
				if Settings["Select Weapon"] ~= "Blox Fruit" and not tRexTRex or not getgenv().UseFruitM1(arg, nil, arg3) then
					local v19 = AttackFunction;
					if arg2 then
						v19(250);
					else
						v19(30);
					end;
				end;
			end;
		end;
		sizepart = function(arg)
			AttackingMob = arg;
			if arg and arg.Parent and arg:FindFirstChild("HumanoidRootPart")
				and localPlayer:DistanceFromCharacter(arg.HumanoidRootPart.Position) <= 50
			then
				local v19, v20 = arg:GetDescendants();
				for _, v21 in next, v19, v20 do
					if not v21:IsA("Part") and not v21:IsA("MeshPart") then
						continue;
					end;
					if v21.CanCollide then
						v21.CanCollide = false;
					end;
				end;
			end;
		end;
		UsedualFlock = function()
			equiptool(NameWeapon(Settings["Select Weapon"] or "Melee"));
		end;
		GetPirateRaid = function(arg)
			local ReplicatedStorage3;
			if arg then
				ReplicatedStorage3 = game.ReplicatedStorage;
			else
				ReplicatedStorage3 = game.workspace.Enemies;
			end;
			for _, child in ipairs(ReplicatedStorage3:GetChildren()) do
				if child:IsA("Model") and child.Name ~= "Oni2" and child.Name ~= "Jack o' Lantern"
					and child.Name ~= "Pumpkin Snowman"
				then
					if string.find(child.Name, "Boss") then continue; end;
					if string.find(child.Name, "Friend") then continue; end;
					if string.find(child.Name, "Wraith") then continue; end;
					if child.Name ~= "rip_indra True Form" and IsMobAlive(child)
						and (child.HumanoidRootPart.Position - Vector3.new(-5543, 313, -2964)).magnitude < 1000
					then
						return child;
					end;
				end;
			end;
		end;
		local tbl10 = {
			HopDelay = tonumber(Settings["Hop Delay"]) or 5,
			PullFruit = true,
			CollectTimeout = 90,
			HistoryKept = 500,
			VisitedKept = 80,
			Folder = "Banana Cat Hub/FruitFarm",
			TierList = {},
		};
		local tbl11 = {
			State = "Starting",
			Detail = "",
			Target = nil,
			StoredNow = 0,
			Last = "-",
			HopFailed = false,
			Skip = setmetatable({}, { __mode = "k" }),
			Instant = setmetatable({}, { __mode = "k" }),
			Pending = {},
			Baseline = {},
			Done = setmetatable({}, { __mode = "k" }),
			World = setmetatable({}, { __mode = "k" }),
			Recorded = setmetatable({}, { __mode = "k" }),
			Tries = setmetatable({}, { __mode = "k" }),
		};
		local fn34 = function()
			return CommF;
		end;
		local tbl12 = {
			stop = function()
				TweenManager.CancelCurrent();
			end,
		};
		local fn35 = function(arg, ...)
			local ok3, result5, result6 = pcall(arg, ...);
			if not ok3 then return nil; end;
			return result5, result6;
		end;
		local fn36 = function(arg)
			tbl11.Last = arg;
		end;
		local fn37 = function()
			local character = localPlayer.Character;
			return character and (character:FindFirstChild("HumanoidRootPart"));
		end;
		local fn38 = function()
			local character = localPlayer.Character;
			return character and (character:FindFirstChildOfClass("Humanoid"));
		end;
		local fn39 = function()
			local v19 = fn38();
			return fn37() ~= nil and v19 ~= nil and v19.Health > 0;
		end;
		local tbl13 = { History = { stored = {}, visited = {} }, Unknown = {} };
		local fn40 = function()
			if not (typeof(isfolder) ~= "function" or typeof(makefolder) ~= "function" or isfolder(tbl10.Folder)) then
				pcall(makefolder, tbl10.Folder);
			end;
		end;
		local fn41 = function(arg, arg2)
			if typeof(isfile) ~= "function" or typeof(readfile) ~= "function" then
				return nil;
			end;
			local str7 = tbl10.Folder .. "/" .. arg;
			if not isfile(str7) then return nil; end;
			local ok3, result5 = pcall(function()
				return HttpService:JSONDecode(readfile(str7));
			end);
			if not ok3 or type(result5) ~= "table" then return nil; end;
			return result5;
		end;
		local fn42 = function(arg, arg2)
			if typeof(writefile) ~= "function" then return false; end;
			fn40();
			return pcall(function()
				writefile(tbl10.Folder .. "/" .. arg, HttpService:JSONEncode(arg2));
			end);
		end;
		local v19 = fn41("history.json", 445043488);
		if v19 then
			tbl13.History.stored = type(v19.stored) == "table" and v19.stored or {};
			tbl13.History.visited = type(v19.visited) == "table" and v19.visited or {};
			tbl13.History.hops = tonumber(v19.hops) or 0;
		end;
		local v20 = fn41("unknown_fruits.json", 445043488);
		if v20 then
			tbl13.Unknown = v20;
		end;
		local fn43 = function(arg, arg2)
			while arg2 < #arg do
				table.remove(arg, 1);
			end;
		end;
		local fn44 = function()
			fn43(tbl13.History.stored, tbl10.HistoryKept);
			fn43(tbl13.History.visited, tbl10.VisitedKept);
			fn42("history.json", tbl13.History);
		end;
		local fn45 = function(arg)
			for _, v21 in ipairs(tbl13.History.visited) do
				if v21 ~= arg then continue; end;
				return;
			end;
			table.insert(tbl13.History.visited, arg);
			fn44();
		end;
		local fn46 = function(arg)
			for _, v21 in ipairs(tbl13.History.visited) do
				if v21 ~= arg then continue; end;
				return true;
			end;
			return false;
		end;
		if JobId ~= "" then
			fn45(JobId);
		end;
		local tbl14 = { byKey = {}, byId = {}, ready = false };
		local fn47 = function()
			if ReplicatedStorage2:FindFirstChild("Packages") then
				if not getloadedmodules then
					return localPlayer:GetAttribute("LoadComplete") == true;
				end;
				for _, v21 in ipairs(getloadedmodules()) do
					if v21.Name ~= "ItemReplicationService" then continue; end;
					if v21.Parent ~= ReplicatedStorage2 then continue; end;
					return true;
				end;
			end;
			return false;
		end;
		task.spawn(function()
			pcall(function()
				local v21 = os.clock();
				while not fn47() and os.clock() - v21 < 30 do
					task.wait(0.5);
				end;
				local v22 = fn35(function()
					return require(ReplicatedStorage2:WaitForChild("Economy", 30):WaitForChild("ItemId", 30):WaitForChild("RawSource", 30));
				end);
				if type(v22) == "table" then
					for k, v23 in pairs(v22) do
						if type(v23) == "table" then
							local v24 = v23.Id;
							if v24 and v24.Type == "PhysicalFruit" and v24.StorageKey then
								tbl14.byKey[v24.StorageKey] = k;
								tbl14.byId[k] = v24.StorageKey;
							end;
						end;
					end;
				end;
			end);
			tbl14.ready = true;
		end);
		local fn48 = function(arg)
			if not arg then
				return false;
			elseif arg:IsA("Tool") and arg:FindFirstChild("EatRemote") then
				return true;
			end;
			return string.find(arg.Name, "Fruit", 1, true) ~= nil;
		end;
		local tbl15 = {
			["15124425041"] = "Rocket Fruit",
			["15123685330"] = "Spin Fruit",
			["15123613404"] = "Blade Fruit",
			["15123689268"] = "Spring Fruit",
			["15123595806"] = "Bomb Fruit",
			["15123677932"] = "Smoke Fruit",
			["15124220207"] = "Spike Fruit",
			["121545956771325"] = "Flame Fruit",
			["15123635706"] = "Ice Fruit",
			["15123673019"] = "Sand Fruit",
			["15123618591"] = "Dark Fruit",
			["77885466312115"] = "Eagle Fruit",
			["104164258044308"] = "Eagle Fruit",
			["115703817807141"] = "Eagle Fruit",
			["92330877901374"] = "Eagle Fruit",
			["140412727763638"] = "Eagle Fruit",
			["116175797994934"] = "Eagle Fruit",
			["125929650313762"] = "Eagle Fruit",
			["15112600534"] = "Diamond Fruit",
			["15123640714"] = "Light Fruit",
			["15123668008"] = "Rubber Fruit",
			["15123662036"] = "Ghost Fruit",
			["15123645682"] = "Magma Fruit",
			["15123659223"] = "Quake Fruit",
			["15123606541"] = "Buddha Fruit",
			["15100313696"] = "Buddha Fruit",
			["15123643097"] = "Love Fruit",
			["116828771482820"] = "Creation Fruit",
			["115462995299384"] = "Creation Fruit",
			["137656801165733"] = "Creation Fruit",
			["108425658611774"] = "Creation Fruit",
			["111759706483783"] = "Creation Fruit",
			["97124048109653"] = "Creation Fruit",
			["70881482165206"] = "Creation Fruit",
			["15123681598"] = "Spider Fruit",
			["15123679712"] = "Sound Fruit",
			["15123654553"] = "Phoenix Fruit",
			["15123656798"] = "Portal Fruit",
			["15123670514"] = "Lightning Fruit",
			["15123652069"] = "Pain Fruit",
			["15123587371"] = "Blizzard Fruit",
			["15123633312"] = "Gravity Fruit",
			["15123648309"] = "Mammoth Fruit",
			["14661837634"] = "Mammoth Fruit",
			["15694681122"] = "T-Rex Fruit",
			["15123624401"] = "Dough Fruit",
			["15123675904"] = "Shadow Fruit",
			["10773719142"] = "Venom Fruit",
			["118054805452821"] = "Gas Fruit",
			["104856271432800"] = "Gas Fruit",
			["11911905519"] = "Spirit Fruit",
			["94006198119776"] = "Tiger Fruit",
			["80670192030381"] = "Tiger Fruit",
			["132341855488805"] = "Tiger Fruit",
			["79732160844822"] = "Tiger Fruit",
			["116028810606047"] = "Tiger Fruit",
			["121749335304244"] = "Tiger Fruit",
			["99049288828561"] = "Tiger Fruit",
			["73861360346938"] = "Tiger Fruit",
			["118911296874650"] = "Tiger Fruit",
			["139071042378135"] = "Tiger Fruit",
			["119072421589354"] = "Tiger Fruit",
			["78523331136291"] = "Tiger Fruit",
			["95633780504600"] = "Tiger Fruit",
			["15123638064"] = "Tiger Fruit",
			["115276580506154"] = "Yeti Fruit",
			["101378450824208"] = "Yeti Fruit",
			["15487764876"] = "Kitsune Fruit",
			["15482881956"] = "Kitsune Fruit",
			["15482881888"] = "Kitsune Fruit",
			["15482881962"] = "Kitsune Fruit",
			["15482881967"] = "Kitsune Fruit",
			["15482881910"] = "Kitsune Fruit",
			["15482881907"] = "Kitsune Fruit",
			["121982453080224"] = "Control Fruit",
			["91364186483184"] = "Control Fruit",
			["89745128079512"] = "Control Fruit",
			["78720366879931"] = "Control Fruit",
			["127508816572084"] = "Control Fruit",
			["113083898554637"] = "Control Fruit",
			["119304463491572"] = "Control Fruit",
			["90545150537446"] = "Control Fruit",
			["115917455020832"] = "Control Fruit",
			["87568890802647"] = "Control Fruit",
			["121332674491298"] = "Control Fruit",
			["81733441695721"] = "Control Fruit",
			["112993897514368"] = "Control Fruit",
			["70787028184100"] = "Control Fruit",
			["90340382070779"] = "Control Fruit",
			["76533257082993"] = "Control Fruit",
			["106034479309709"] = "Control Fruit",
			["133003579772395"] = "Control Fruit",
			["107443979453792"] = "Control Fruit",
			["78841069420154"] = "Control Fruit",
			["104845568970309"] = "Control Fruit",
			["130002991386896"] = "Control Fruit",
			["93043841632966"] = "Control Fruit",
			["116461547625166"] = "Control Fruit",
			["132635844357070"] = "Control Fruit",
			["107388226920083"] = "Control Fruit",
			["94578806515177"] = "Control Fruit",
			["102115204234236"] = "Control Fruit",
			["15123616275"] = "Control Fruit",
			["95749033139458"] = "Dragon East Fruit",
			["95746827929258"] = "Dragon East Fruit",
			["96238290310071"] = "Dragon East Fruit",
			["106721528646960"] = "Dragon West Fruit",
			["130723287037570"] = "Dragon West Fruit",
			["122911500223006"] = "Dragon West Fruit",
			["82028055099848"] = "Dragon West Fruit",
			["84013034085846"] = "Dragon West Fruit",
			["106354002177250"] = "Dragon West Fruit",
		};
		local v21 = setmetatable({}, { __mode = "k" });
		for k, v22 in pairs({
			["rbxassetid://15100283484"] = "Light Fruit",
			["rbxassetid://15116730102"] = "Love Fruit",
			["rbxassetid://15100273645"] = "Dough Fruit",
			["rbxassetid://15116967784"] = "Spider Fruit",
			["rbxassetid://15112263502"] = "Shadow Fruit",
			["rbxassetid://15104782377"] = "Blade Fruit",
			["rbxassetid://15060012861"] = "Rocket Fruit",
			["rbxassetid://15106768588"] = "Tiger Fruit",
			["rbxassetid://77885466312115"] = "Eagle Fruit",
			["rbxassetid://15708895165"] = "T-Rex Fruit",
			["rbxassetid://19001642259"] = "Dragon East Fruit",
			["rbxassetid://86024571204851"] = "Gas Fruit",
			["rbxassetid://15100246632"] = "Phoenix Fruit",
			["rbxassetid://14661873358"] = "Sound Fruit",
			["rbxassetid://15111584216"] = "Flame Fruit",
			["rbxassetid://15105281957"] = "Spring Fruit",
			["rbxassetid://15116740364"] = "Bomb Fruit",
			["rbxassetid://15104817760"] = "Rubber Fruit",
			["rbxassetid://15057683975"] = "Spin Fruit",
			["rbxassetid://15105350415"] = "Magma Fruit",
			["rbxassetid://15482881956"] = "Kitsune Fruit",
			["rbxassetid://15100485671"] = "Creation Fruit",
			["rbxassetid://18955022385"] = "Dragon West Fruit",
			["rbxassetid://101378450824208"] = "Yeti Fruit",
			["rbxassetid://15116721173"] = "Pain Fruit",
			["https://assetdelivery.roblox.com/v1/asset/?id=10395893751"] = "Venom Fruit",
			["rbxassetid://11908375285"] = "Spirit Fruit",
			["rbxassetid://15100433167"] = "Ice Fruit",
			["rbxassetid://15100299740"] = "Gravity Fruit",
			["rbxassetid://15107005807"] = "Spike Fruit",
			["rbxassetid://15116696973"] = "Smoke Fruit",
			["rbxassetid://15112600534"] = "Diamond Fruit",
			["rbxassetid://15112333093"] = "Ghost Fruit",
			["rbxassetid://15057718441"] = "Quake Fruit",
			["rbxassetid://15111517529"] = "Sand Fruit",
			["rbxassetid://15112215862"] = "Portal Fruit",
			["rbxassetid://15100313696"] = "Buddha Fruit",
			["rbxassetid://15116747420"] = "Lighting Fruit",
			["rbxassetid://15100384816"] = "Blizzard Fruit",
			["rbxassetid://15111553409"] = "Dark Fruit",
			["rbxassetid://14661837634"] = "Mammoth Fruit",
			["rbxassetid://15100184583"] = "Control Fruit",
		}) do
			local v23 = k:match("id=(%d+)") or k:match("%d+");
			if v23 and not tbl15[v23] then
				tbl15[v23] = v22;
			end;
		end;
		local fn49 = function(arg)
			if type(arg) ~= "string" or arg == "" then return nil; end;
			local v22 = arg:match("id=(%d+)");
			if v22 then return tbl15[v22]; end;
			local v23 = arg:match("%d+");
			return v23 and tbl15[v23];
		end;
		local fn50 = function(arg)
			local v22 = v21[arg];
			if v22 then return v22; end;
			local v23 = arg:GetDescendants();
			local v24;
			for _, v25 in ipairs(v23) do
				if v25:IsA("Animation") then
					v24 = fn49(v25.AnimationId);
					if v24 then break; end;
				end;
			end;
			if not v24 then
				for _, v25 in ipairs(v23) do
					if v25:IsA("MeshPart") then
						v24 = fn49(v25.MeshId);
						if v24 then break; end;
						v24 = fn49(v25.TextureID);
					else
						if v25:IsA("SpecialMesh") then
							v24 = fn49(v25.MeshId);
							if v24 then break; end;
							v24 = fn49(v25.TextureId);
						else
							if not v25:IsA("Decal") and not v25:IsA("Texture") then
								continue;
							end;
							v24 = fn49(v25.Texture);
							if not v24 then continue; end;
						end;
						if not v24 then continue; end;
					end;
					if v24 then break; end;
				end;
			end;
			if v24 then
				v21[arg] = v24;
			end;
			return v24;
		end;
		local fn51 = function(arg)
			local str7 = string.gsub(arg, "%s*Fruit$", "");
			if str7 == "Lighting" then
				str7 = "Lightning";
			end;
			local v22 = string.gsub(str7, "%s+", "-");
			for _, v23 in ipairs({ str7 .. "-" .. str7, v22, v22 .. "-" .. v22 }) do
				if tbl14.byKey[v23] then return v23, tbl14.byKey[v23]; end;
			end;
			local tbl16 = {};
			for k in string.gmatch(str7, "%a+") do
				table.insert(tbl16, string.lower(k));
			end;
			if #tbl16 > 1 then
				for k, v23 in pairs(tbl14.byKey) do
					local v24 = string.lower(k);
					local flag9 = false;
					for _, v25 in ipairs(tbl16) do
						if not string.find(v24, v25, 1, true) then
							flag9 = true;
							break;
						end;
					end;
					if flag9 then continue; end;
					return k, v23;
				end;
			end;
			return nil;
		end;
		local fn52 = function(arg)
			local v22 = tonumber(arg:GetAttribute("ItemId"));
			local v23 = v22 and tbl14.byId[v22];
			if not v23 then
				local v24 = arg:GetAttribute("OriginalName");
				if v24 and tbl14.byKey[v24] then
					v22 = tbl14.byKey[v24];
					v23 = v24;
				elseif not v23 then
					local v25 = string.gsub(arg.Name, "%s*Fruit$", "");
					local str7 = v25 .. "-" .. v25;
					local v26 = tbl14.byKey[str7];
					if not v25 then
						while true do
						end;
					elseif v26 then
						v22 = tbl14.byKey[str7];
						v23 = str7;
					end;
				end;
			end;
			local str7;
			if v23 then
				str7 = "name";
			else
				str7 = nil;
				local v24 = fn50(arg);
				if v24 then
					local v25, v26 = fn51(v24);
					return v25 or v24, v26, "mesh";
				end;
			end;
			return v23, v22, str7;
		end;
		local fn53 = function(arg, arg2)
			return arg2 or arg:GetAttribute("OriginalName") or arg.Name;
		end;
		local fn54 = function()
			local tbl16 = {};
			for _, child in ipairs(Workspace:GetChildren()) do
				if child.Name ~= "Fruit1" and (child:IsA("Tool") or child:IsA("Model")) and child:FindFirstChild("Handle")
					and (fn48(child) or CollectionService:HasTag(child, "Fruit"))
				then
					table.insert(tbl16, child);
				end;
			end;
			return tbl16;
		end;
		local fn55 = function(arg)
			if tbl11.Skip[arg] then return false; end;
			local v22, v23 = fn52(arg);
			return true, v22, v23;
		end;
		local tbl16 = {
			"MeshId", "TextureID", "TextureId", "SoundId", "Image", "AnimationId", "ColorMap", "NormalMap",
			"MetalnessMap", "RoughnessMap",
		};
		local fn56 = function(arg)
			local tbl17 = {};
			local fn57 = function(arg2, arg3)
				for _, v22 in ipairs(tbl16) do
					local ok3, result5 = pcall(function()
						return arg3[v22];
					end);
					if ok3 and type(result5) == "string" and result5 ~= "" and string.find(result5, "rbxassetid", 1, true) then
						table.insert(tbl17, { path = arg3:GetFullName(), property = v22, id = result5 });
					end;
				end;
			end;
			fn57(102578350, arg);
			for _, v22 in ipairs(arg:GetDescendants()) do
				fn57(bit32.bxor(0x10000, 0x0B746B46), v22);
			end;
			return tbl17;
		end;
		local fn57 = function(arg, arg2)
			table.insert(tbl13.Unknown, {
				name = arg.Name,
				originalName = arg:GetAttribute("OriginalName"),
				itemId = arg:GetAttribute("ItemId"),
				collectedAt = os.time(),
				jobId = JobId,
				placeId = PlaceId,
				toolAssets = fn56(arg),
				worldAssets = arg2 or {},
			});
			fn42("unknown_fruits.json", tbl13.Unknown);
		end;
		local tbl17 = {};
		for i, v22 in ipairs(tbl10.TierList) do
			tbl17[string.lower(v22)] = i;
		end;
		local fn58 = function(arg, arg2)
			table.insert(tbl13.History.stored, { name = arg, time = os.time(), job = JobId, new = arg2 and true or nil });
			fn44();
		end;
		local fn59 = function(arg)
			local v22 = fn37();
			if v22 and typeof(firetouchinterest) == "function" and arg.Parent then
				pcall(firetouchinterest, v22, arg, 0);
				task.wait(0.05);
				pcall(firetouchinterest, v22, arg, 1);
			end;
		end;
		local fn60 = function(arg)
			return arg.Parent ~= Workspace;
		end;
		local fn61 = function(arg)
			return arg.Position.Y < -500;
		end;
		local tbl18;
		tbl18 = {
			bring = function(arg, arg2)
				tbl11.State = "Bringing";
				fn59(arg2);
				local n14 = os.clock() + 0.8;
				while os.clock() < n14 do
					if fn60(arg) then return "touch"; end;
					task.wait(0.05);
				end;
				if tbl10.PullFruit and arg2.Parent then
					local v22 = fn37();
					if v22 then
						local v23 = arg2.CFrame;
						pcall(function()
							if sethiddenproperty then
								sethiddenproperty(localPlayer, "SimulationRadius", 1000000000);
							end;
						end);
						pcall(function()
							arg2.CFrame = v22.CFrame;
						end);
						fn59(arg2);
						local n15 = os.clock() + 0.8;
						while os.clock() < n15 do
							if fn60(arg) then return "pull"; end;
							task.wait(0.05);
						end;
						if arg2.Parent then
							pcall(function()
								arg2.CFrame = v23;
								arg2.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
							end);
						end;
					end;
				end;
				return nil;
			end,
			store = function(arg)
				tbl11.State = "Storing";
				local v22, v23 = fn52(arg);
				local v24 = arg:GetAttribute("OriginalName") or arg.Name;
				local v25 = fn34();
				if not v25 then return false; end;
				local v26 = fn35(function()
					return v25:InvokeServer("StoreFruit", v24, arg);
				end);
				return v26 == true, v26, v22, v23;
			end,
			containers = function()
				return { localPlayer.Character, localPlayer:FindFirstChild("Backpack") };
			end,
			heldHere = function(arg)
				return arg.Parent ~= nil and (arg.Parent == localPlayer.Character or arg.Parent == localPlayer:FindFirstChild("Backpack"));
			end,
			baseline = function()
				for _, v22 in ipairs(tbl18.containers()) do
					if v22 then
						for _, v23 in ipairs(v22:GetChildren()) do
							if v23:IsA("Tool") and v23:FindFirstChild("EatRemote") then
								tbl11.Baseline[v23] = true;
							end;
						end;
					end;
				end;
			end,
			sweep = function()
				for _, v22 in ipairs(tbl18.containers()) do
					if v22 then
						for _, v23 in ipairs(v22:GetChildren()) do
							if v23:IsA("Tool") and v23:FindFirstChild("EatRemote") and not tbl11.Baseline[v23]
								and not tbl11.Done[v23]
							then
								tbl11.Pending[v23] = true;
							end;
						end;
					end;
				end;
			end,
			storeOne = function(arg)
				local v22 = fn52(arg);
				local v23;
				if v22 then
					v23 = v22;
				else
					v23 = arg:GetAttribute("OriginalName") or arg.Name;
					if not tbl11.Recorded[arg] then
						tbl11.Recorded[arg] = true;
						fn57(arg, tbl11.World[arg]);
					end;
				end;
				local v24, v25 = tbl18.store(arg);
				if v24 then
					tbl11.Pending[arg] = nil;
					tbl11.Done[arg] = true;
					tbl11.StoredNow = tbl11.StoredNow + 1;
					fn58(v23, not v22);
					if v22 then
						fn36(v23 .. " stored" .. "");
					else
						fn36(v23 .. " stored" .. " (new, saved)");
					end;
					SendWebhook(v23, "Stored", true);
				elseif type(v25) == "number" then
					tbl11.Pending[arg] = nil;
					tbl11.Done[arg] = true;
					fn36(v23 .. " already at max storage (" .. v25 .. ")");
					SendWebhook(v23, "Storage full (" .. v25 .. ")");
				else
					local n14 = (tbl11.Tries[arg] or 0) + 1;
					tbl11.Tries[arg] = n14;
					if n14 >= 4 then
						tbl11.Pending[arg] = nil;
						tbl11.Done[arg] = true;
						fn36(v23 .. " store failed");
						SendWebhook(v23, "Store failed");
					end;
				end;
			end,
			storeAll = function(arg)
				local n14 = os.clock() + (arg or 30);
				local v22 = tbl11.State;
				while os.clock() < n14 do
					tbl18.sweep();
					if not next(tbl11.Pending) then break; end;
					tbl11.State = "Storing";
					tbl11.Detail = "";
					for k in pairs(tbl11.Pending) do
						if tbl18.heldHere(k) then
							tbl11.Target = nil;
							tbl18.storeOne(k);
							task.wait(0.25);
						else
							tbl11.Pending[k] = nil;
						end;
					end;
					task.wait(0.2);
				end;
				tbl11.State = v22;
				return next(tbl11.Pending) == nil;
			end,
		};
		local tbl19 = { cache = nil, fetching = false };
		local fn62 = function()
			return ReplicatedStorage2:FindFirstChild("__ServerBrowser");
		end;
		local fn63 = function()
			local v22 = fn62();
			if v22 then
				for i = 1, 3 do
					local ok3, result5 = pcall(function()
						return v22:InvokeServer("list");
					end);
					if ok3 and type(result5) == "table" and next(result5) then
						local tbl20 = {};
						for k, v23 in pairs(result5) do
							if type(v23) == "table" then
								tbl20[tostring(k)] = {
									Count = tonumber(v23.Count) or 0,
									Region = tostring(v23.Region),
								};
							end;
						end;
						return tbl20;
					end;
					if i < 3 then
						task.wait(3.2);
					end;
				end;
			end;
			return nil;
		end;
		local fn64 = function(arg)
			if type(arg) == "table" then
				local tbl20 = {};
				local tbl21 = {};
				local v22 = Settings["Hop Region"];
				for k, v23 in pairs(arg) do
					if k ~= tostring(JobId) and v23.Count <= Players2.MaxPlayers - 2
						and (v22 == "Any" or string.find(v23.Region, v22, 1, true) == 1)
					then
						table.insert(tbl21, k);
						if not fn46(k) then
							table.insert(tbl20, k);
						end;
					end;
				end;
				if #tbl20 <= 0 then
					tbl20 = tbl21;
				end;
				if #tbl20 ~= 0 then
					if Settings["Hop Less"] then
						local tbl22 = {};
						local v23;
						for _, v24 in ipairs(tbl20) do
							local v25 = arg[v24].Count;
							if v23 == nil or v25 < v23 then
								tbl22 = { v24 };
								v23 = v25;
							elseif v25 == v23 then
								table.insert(tbl22, v24);
							end;
						end;
						return tbl22[math.random(1, #tbl22)];
					end;
					return tbl20[math.random(1, #tbl20)];
				end;
			end;
			return nil;
		end;
		local fn65 = function(arg)
			fn45(arg);
			local v22 = fn62();
			if v22 and pcall(function()
				v22:InvokeServer("teleport", arg);
			end) then
				return true;
			end;
			return (pcall(function()
				TeleportService:TeleportToPlaceInstance(PlaceId, arg, localPlayer);
			end));
		end;
		TeleportService.TeleportInitFailed:Connect(function()
			tbl11.HopFailed = true;
		end);
		tbl19.run = function()
			tbl11.State = "Hopping";
			tbl11.Detail = "searching server";
			pcall(tbl12.stop);
			local n14 = 0;
			while Settings["Start Farm"] and Settings["Hop Server"] do
				local ok3, result5 = pcall(function()
					if not tbl19.found() then
						if not (tbl19.cache and n14 % 4 ~= 0) then
							tbl19.cache = fn63() or tbl19.cache;
						end;
						local v22 = fn64(tbl19.cache);
						if not tbl19.found() then
							if v22 then
								tbl11.Detail = string.sub(v22, 1, 8);
								tbl13.History.hops = (tonumber(tbl13.History.hops) or 0) + 1;
								tbl11.Hops = tbl13.History.hops;
								tbl11.HopFailed = false;
								fn65(v22);
								local n15 = os.clock() + 8;
								while os.clock() < n15 and not tbl11.HopFailed do
									task.wait(0.2);
								end;
							else
								tbl11.Detail = "no server in " .. tostring(Settings["Hop Region"]);
								tbl19.cache = nil;
								task.wait(2);
							end;
							return false;
						end;
					end;
					return true;
				end);
				if not ok3 then
					tbl19.cache = nil;
					task.wait(2);
					n14 += 1;
					continue;
				elseif not result5 then
					n14 += 1;
					continue;
				end;
				break;
			end;
		end;
		local fn66 = function(arg)
			local v22 = CollectionService:HasTag(arg, "WORLD_DROP");
			if not v22 then return v22; end;
			local v23 = arg:GetAttribute("DroppedBy");
			local flag9 = not v23;
			if v23 then return flag9; end;
			return not CollectionService:HasTag(arg, "PLAYER_DROP");
		end;
		local fn67 = function()
			local v22 = fn37();
			local v23 = math.huge;
			local flag9 = false;
			local v24, v25;
			for _, v26 in ipairs(fn54()) do
				local v27, v28, v29 = fn55(v26);
				local v30 = v26:FindFirstChild("Handle");
				local flag10 = not fn66(v26) and Settings["Instant Collect"];
				if flag10 then
					flag10 = not tbl11.Instant[v26];
				elseif not v27 then
					continue;
				end;
				if v27 and v30 and v22 and (flag10 or not fn61(v30)) then
					local n14 = (v30.Position - v22.Position).Magnitude + (flag10 and 0 or 10000000);
					if n14 < v23 then
						flag9 = v29 == nil;
						v23 = n14;
						v24 = v26;
						v25 = v28;
					end;
				end;
			end;
			return v24, v25, flag9;
		end;
		tbl19.found = function()
			return fn67() ~= nil;
		end;
		local fn68 = function()
			local tbl20 = {};
			for _, v22 in ipairs(fn54()) do
				local v23, v24 = fn55(v22);
				local v25 = v22:FindFirstChild("Handle");
				if tbl11.Skip[v22] then
					table.insert(tbl20, v22.Name .. " (collect failed)");
				elseif v23 and v25 and fn61(v25) then
					if not fn66(v22) and Settings["Instant Collect"] and not tbl11.Instant[v22] then
						continue;
					end;
					table.insert(tbl20, fn53(v22, v24) .. " (under map)");
				end;
			end;
			return #tbl20 > 0 and table.concat(tbl20, ", ") or "-";
		end;
		local fn69 = function()
			if Settings["Instant Collect"] then
				for _, v22 in ipairs(fn54()) do
					if fn66(v22) then continue; end;
					if tbl11.Instant[v22] then continue; end;
					if fn55(v22) then return true; end;
				end;
			end;
			return false;
		end;
		local fn70 = function(arg, arg2, arg3)
			local v22 = arg:FindFirstChild("Handle");
			if not v22 then return; end;
			tbl11.Target = fn53(arg, arg2);
			tbl11.World[arg] = arg3 and fn56(arg) or nil;
			local flag9 = false;
			if fn66(arg) or not Settings["Instant Collect"] or tbl11.Instant[arg] then
				flag9 = true;
			else
				tbl11.Instant[arg] = true;
				TweenManager.CancelCurrent();
				local v23 = tbl18.bring(arg, v22);
				if v23 then
					fn36(tbl11.Target .. " collected (" .. v23 .. ")");
				else
					flag9 = true;
				end;
			end;
			if flag9 then
				local n14 = os.clock() + tbl10.CollectTimeout;
				local n15 = 0;
				while Settings["Start Farm"] and not fn60(arg) and v22.Parent and not fn61(v22) do
					if n14 < os.clock() then
						tbl11.Skip[arg] = true;
						break;
					elseif fn66(arg) and fn69() then
						break;
					end;
					local v23 = fn37();
					if fn39() then
						tbl11.State = "Tween to fruit";
						tbl11.Detail = string.format("%d studs", (v23.Position - v22.Position).Magnitude);
						toTarget(v22.CFrame, true);
						if os.clock() - n15 >= 0.2 and (v23.Position - v22.Position).Magnitude <= 10 then
							n15 = os.clock();
							task.spawn(fn59, v22);
						end;
					end;
					task.wait();
				end;
				TweenManager.CancelCurrent();
				if not fn60(arg) then return; end;
				fn36(tbl11.Target .. " collected (tween)");
			end;
			if not Settings["Auto Store Fruit"] then
				SendWebhook(tbl11.Target, "Collected", true);
			end;
			task.wait(0.3);
		end;
		local fn71 = function()
			if not (game.PlaceId == getgenv().CheckPlaceId2 and Settings["Auto Factory"]) then
				return nil;
			end;
			for _, v22 in ipairs({ ReplicatedStorage2, workspace.Enemies }) do
				local v23 = v22:FindFirstChild("Core");
				if v23 and IsMobAlive(v23) then return v23; end;
			end;
		end;
		local fn72 = function()
			if game.PlaceId ~= getgenv().CheckPlaceId or not Settings["Auto Pirate Raid"] then
				return nil;
			end;
			return GetPirateRaid() or (GetPirateRaid(true));
		end;
		local n14 = 0;
		local n15 = 0;
		local str7 = "gacha_" .. localPlayer.UserId .. ".json";
		local n16 = tonumber((fn41(str7, 445043488) or {}).ReadyAt) or 0;
		local fn73 = function(arg)
			n16 = arg;
			fn42(str7, { ReadyAt = arg });
		end;
		local fn74 = function()
			if os.clock() < n15 or workspace:GetServerTimeNow() < n16 then return false; end;
			n15 = os.clock() + 30;
			local ok3, result5 = pcall(function()
				local v22 = require(ReplicatedStorage2.NPCManager).getNPCsByName("Blox Fruit Gacha")[1];
				return v22 and v22._modelState._instance;
			end);
			if not ok3 or not result5 then return false; end;
			local ok4, result6 = pcall(function()
				local GachaClient = require(ReplicatedStorage2.Controllers.GachaClient);
				local fn75 = function(arg, arg2, ...)
					local v22;
					task.spawn(function(...)
						v22 = table.pack(pcall(GachaClient[arg2], ...));
					end, ...);
					local n17 = os.clock() + 10;
					repeat
						task.wait(0.1);
					until v22 or os.clock() > n17;
					if v22 and v22[1] then return v22[2]; end;
				end;
				local fn76 = function(arg, arg2)
					local serverTimeNow = workspace:GetServerTimeNow();
					local flag9 = type(arg2) == "table" and arg2.Cooldown;
					fn73(flag9 and flag9.RequirementMet == false and flag9.TimeEnds > serverTimeNow + 5 and flag9.TimeEnds or serverTimeNow + 1800);
				end;
				tbl11.State = "Going to gacha";
				tbl11.Target = nil;
				tbl11.Detail = "";
				TweenManager.CancelTweenOnly();
				local n17 = result5:GetPivot() * CFrame.new(0, 0, -4);
				local n18 = os.clock() + 90;
				local v22 = os.clock();
				local flag9 = false;
				while not flag9 do
					if os.clock() >= n18 then
						break;
					elseif not (Settings["Random Fruit"] and Settings["Start Farm"]) then
						TweenManager.CancelCurrent();
						return false;
					end;
					if os.clock() - v22 >= 1 then
						v22 = os.clock();
						if fn67() then
							TweenManager.CancelCurrent();
							n15 = 0;
							return true;
						end;
					end;
					local v23 = fn37();
					if v23 then
						flag9 = (v23.Position - n17.Position).Magnitude <= 6;
						if not flag9 then
							toTarget(n17);
						end;
					else
						flag9 = v23;
					end;
					task.wait(0.1);
				end;
				TweenManager.CancelCurrent();
				if not flag9 then
					fn73(workspace:GetServerTimeNow() + 600);
					return false;
				end;
				task.wait(1);
				local v23 = fn75(235658088, "CheckGachaAsync", "ZiolesGacha", "Blox Fruit Gacha");
				if type(v23) ~= "table" or v23.RequirementsMet ~= true then
					fn76(153921535, v23);
					return false;
				end;
				tbl11.State = "Rolling fruit";
				tbl18.sweep();
				local v24 = table.clone(tbl11.Pending);
				fn75(235658088, "PurchaseGachaAsync", "ZiolesGacha");
				local n19 = os.clock() + 15;
				local flag10 = false;
				repeat
					task.wait(0.5);
					tbl18.sweep();
					for k in pairs(tbl11.Pending) do
						flag10 = flag10 or not v24[k];
					end;
				until flag10 or n19 < os.clock();
				fn76(153921535, fn75(235658088, "CheckGachaAsync", "ZiolesGacha", "Blox Fruit Gacha"));
				if flag10 then
					tbl11.Last = "random fruit rolled";
				else
					tbl11.Last = "random fruit failed";
				end;
				return true;
			end);
			if ok4 then return result6; end;
			return ok4;
		end;
		task.spawn(function()
			while task.wait(1) do
				pcall(function()
					local spinnerWindow = localPlayer.PlayerGui:FindFirstChild("SpinnerWindow");
					if spinnerWindow and spinnerWindow.Enabled then
						local closeButton = spinnerWindow:FindFirstChild("CloseButton", true);
						if closeButton and closeButton.Visible then
							require(ReplicatedStorage2.Controllers.UI.Spinner):Close();
						end;
					end;
				end);
			end;
		end);
		local fn75 = function(arg, arg2, arg3)
			tbl11.State = arg2;
			tbl11.Target = arg.Name;
			local n17 = 0;
			while true do
				task.wait();
				if fn39() then
					tbl11.Detail = string.format("%d hp", arg.Humanoid.Health);
					UsedualFlock();
					sizepart(arg);
					ClickM1(arg);
					toTarget(arg.HumanoidRootPart.CFrame * arg3);
				end;
				if os.clock() - n17 >= 1 then
					n17 = os.clock();
					if not fn67() and IsMobAlive(arg) and Settings["Start Farm"] then
						continue;
					end;
				elseif IsMobAlive(arg) and Settings["Start Farm"] then
					continue;
				end;
				break;
			end;
			TweenManager.CancelCurrent();
		end;
		fn17(419089063, "ui");
		local tbl20 = {};
		pcall(function()
			local CoreGui = typeof(gethui) == "function" and gethui() or game:GetService("CoreGui");
			if CoreGui:FindFirstChild("Banana Fruit UI") then
				CoreGui["Banana Fruit UI"]:Destroy();
			end;
			local screenGui = Instance.new("ScreenGui");
			screenGui.Name = "Banana Fruit UI";
			screenGui.ResetOnSpawn = false;
			screenGui.Parent = CoreGui;
			local fn76 = function(arg, textSize, arg2, textColor3)
				local textLabel = Instance.new("TextLabel");
				textLabel.AnchorPoint = Vector2.new(0.5, 0.5);
				textLabel.Position = UDim2.new(0.5, 0, arg, 0);
				textLabel.Size = UDim2.new(1, 0, 0, textSize + 10);
				textLabel.BackgroundTransparency = 1;
				textLabel.Font = Enum.Font.FredokaOne;
				textLabel.TextColor3 = textColor3 or Color3.fromRGB(255, 255, 255);
				textLabel.TextSize = textSize;
				textLabel.Text = "";
				textLabel.Parent = screenGui;
				local uiStroke = Instance.new("UIStroke");
				uiStroke.Color = Color3.fromRGB(0, 0, 0);
				uiStroke.Thickness = 1;
				uiStroke.Parent = textLabel;
				return textLabel;
			end;
			fn76(0.3, 50, 424035016, Color3.fromRGB(255, 206, 115)).Text = "Banana Cat Hub";
			tbl20.Time = fn76(0.4, 20, 424035016);
			tbl20.State = fn76(0.45, 20, 424035016);
			tbl20.Fruits = fn76(0.5, 20, 424035016);
			tbl20.Last = fn76(0.55, 20, 424035016);
			tbl20.Skipped = fn76(0.6, 20, 424035016);
		end);
		task.spawn(function()
			while task.wait(0.5) do
				pcall(function()
					local n17 = 0;
					local n18 = 0;
					for _, v22 in ipairs(fn54()) do
						if fn66(v22) then
							n17 += 1;
						else
							n18 += 1;
						end;
					end;
					local distributedGameTime = workspace.DistributedGameTime;
					tbl20.Time.Text = string.format("Time : %dh%dm%ds", distributedGameTime // 3600, distributedGameTime // 60 % 60, distributedGameTime % 60);
					tbl20.State.Text = string.format("State : %s %s %s", tbl11.State, tbl11.Target or "", tbl11.Detail);
					tbl20.Fruits.Text = string.format("Fruits : %d natural, %d dropped | stored %d | speed %d", n17, n18, tbl11.StoredNow, tbl7.RouteConfig.TweenSpeed);
					tbl20.Last.Text = "Last : " .. tbl11.Last;
					tbl20.Skipped.Text = "Skipped : " .. fn68();
				end);
			end;
		end);
		getgenv().__BF_FRUIT_STATE = tbl11;
		fn17(419089063, "farm");
		task.spawn(function()
			local v22 = os.clock();
			while not tbl14.ready and os.clock() - v22 < 20 do
				task.wait(0.1);
			end;
			pcall(tbl18.baseline);
			local v23 = os.clock();
			local n17 = 0;
			local v24;
			while task.wait(0.1) do
				local ok3, result5 = pcall(function()
					if not (Settings["Start Farm"] and fn39()) then
						tbl11.State = Settings["Start Farm"] and "Waiting respawn" or "Off";
						tbl11.Target = nil;
						tbl11.Detail = "";
						v23 = os.clock();
						return;
					end;
					if Settings["Auto Store Fruit"] then
						tbl18.sweep();
						if next(tbl11.Pending) then
							tbl18.storeAll(20);
						end;
					end;
					local v25, v26, v27 = fn67();
					if v25 then
						fn70(v25, v26, v27);
						tbl11.Target = nil;
						tbl11.Detail = "";
						v23 = os.clock();
						return;
					end;
					local v28 = fn71();
					if v28 then
						fn75(v28, "Core", CFrame.new(0, 20, 0));
						v23 = os.clock();
						return;
					end;
					local v29 = fn72();
					if v29 then
						n14 = os.clock();
						if Settings["Select Weapon"] == "Blox Fruit" then
							local cframe2 = CFrame.new(-7, getgenv().YPosFruit or 20, 0);
							local flag9 = not fn72;
							if flag9 then
								fn70(v29, flag9, cframe2);
								tbl11.Target = nil;
								tbl11.Detail = "";
							else
								fn75(v29, "Pirate Raid", cframe2 or CFrame.new(7, 20, 0));
							end;
						else
							fn75(v29, "Pirate Raid", CFrame.new(7, 20, 0));
						end;
						v23 = os.clock();
					else
						tbl11.Target = nil;
						tbl11.Detail = "";
						if n14 > 0 and os.clock() - n14 < 16 then
							tbl11.State = "Waiting raid wave";
							v23 = os.clock();
						elseif Settings["Random Fruit"] and fn74() then
							v23 = os.clock();
						else
							tbl11.State = "No fruit";
							if Settings["Hop Server"] and tbl10.HopDelay <= os.clock() - v23 then
								tbl19.run();
								v23 = os.clock();
							end;
						end;
					end;
				end);
				if not ok3 then
					pcall(TweenManager.CancelCurrent);
					if tostring(result5) ~= v24 then
						v24 = tostring(result5);
						n17 = os.clock();
						_warn("[Banana Fruit Farm]", result5);
					elseif os.clock() - n17 > 30 then
						v24 = tostring(result5);
						n17 = os.clock();
						_warn("[Banana Fruit Farm]", result5);
						task.wait(1);
						continue;
					end;
					task.wait(1);
				end;
			end;
		end);
		fn17(419089063, "watchdog");
		local tbl21 = {
			["No fruit"] = true,
			["Waiting raid wave"] = true,
			["Waiting respawn"] = true,
			Starting = true,
		};
		local fn76 = function(arg)
			pcall(TweenManager.CancelCurrent);
			tbl11.Last = "watchdog: " .. arg;
			local ok3, result5 = pcall(function()
				return fn64(fn63());
			end);
			if ok3 and result5 then
				pcall(fn65, result5);
			else
				pcall(TeleportService.Teleport, TeleportService, PlaceId);
			end;
		end;
		task.spawn(function()
			local v22;
			while task.wait(5) do
				pcall(function()
					local v23 = os.clock();
					local v24;
					if tbl21[tbl11.State] then
						v24 = v22 or v23;
					else
						v24 = nil;
					end;
					v22 = v24;
					if v22 and v23 - v22 >= 30 and Settings["Start Farm"] and Settings["Hop Server"] then
						v22 = v23;
						fn76(tostring(tbl11.State) .. " idle");
					end;
				end);
			end;
		end);
		fn17(419089063, "web");
		task.spawn(function()
			if game.ReplicatedStorage:FindFirstChild("ReservedServer") then return; end;
			local v22 = http_request or request or syn and syn.request;
			local HttpService2 = game:GetService("HttpService");
			local flag9 = game.PlaceId == 0x108C7B1B7 or game.PlaceId == 0x47EEF8E0B979;
			local flag10 = game.PlaceId == 0x1BC052F13 or game.PlaceId == 0x5B0E61F51B91;
			local tbl22 = {};
			local fn77 = function(arg)
				local tbl23 = { 97, 154, 67, 241, 39, 188, 88, 13, 231, 51 };
				local str8 = "";
				for i, v23 in ipairs({
					{ 68, 226, 113, 156, 10, 216, 97, 244 },
					{ 30, 123, 192, 53, 146, 175, 77, 40 },
					{ 243, 96, 26, 135, 206, 57, 84 },
					{ 136, 45, 182, 65, 250, 115, 25, 204, 5 },
				}) do
					local n17 = (i + 4) * 41 % 256;
					for i2 = 1, #v23 do
						local v24 = tbl23[(i2 - 1) % #tbl23 + 1];
						str8 ..= string.char(bit32.bxor((bit32.bxor(v23[i2], v24) - n17 + 256) % 256, i2 * 23 % 256));
						n17 = (n17 + i2 + v24 + 17) % 256;
					end;
				end;
				local str9 = "";
				for i = 1, 16 do
					str9 ..= string.char(math.random(0, 255));
				end;
				for i = 1, 3 do
					local str10 = str8 .. string.char(48 + i);
					local str11 = str10 .. str9 .. str10:reverse() .. string.char(#str10 % 256, #str9 % 256);
					local n17 = (#str8 + #str9 + i * 37 + 91) % 256;
					local tbl24 = {};
					local n18 = 0;
					for i2 = 1, #arg do
						local n19 = (i2 - 1) % #str11 + 1;
						local n20 = (bit32.bxor(str11:byte(n19), n19 * 29 % 256) + n19 * 7 % 256) % 256;
						n18 = (n18 + n20 + i2 + i2 * 11 % 256) % 256;
						local n21 = (n20 + n18 + i2 * 17 + n20 * 3 % 256) % 256;
						local v23 = str9:byte((i2 + i - 2) % 16 + 1);
						n17 = (n17 + n21 + v23 + i2 + i) % 256;
						tbl24[i2] = string.char((bit32.bxor((bit32.bxor(arg:byte(i2), n21) + n17 + v23) % 256, (i2 * 31 + v23 + i * 9) % 256) + n21 * 5 % 256) % 256);
					end;
					arg = table.concat(tbl24);
				end;
				str9 ..= arg;
				local tbl24 = {};
				for i = 1, #str9, 3 do
					local v23, v24, v25 = str9:byte(i, i + 2);
					local n17 = v23 * 0x10000 + (v24 or 0) * 256 + (v25 or 0);
					for i2 = 1, 4 do
						local n18 = math.floor(n17 / 64 ^ (4 - i2)) % 64 + 1;
						local n19 = #tbl24 + 1;
						local str10;
						if i2 == 3 and not v24 then
							str10 = "=";
						elseif i2 == 4 and not v25 then
							tbl24[n19] = "=";
							continue;
						else
							str10 = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):sub(n18, n18);
						end;
						tbl24[n19] = str10;
					end;
				end;
				return "BananaCat-" .. table.concat(tbl24);
			end;
			local fn78 = function(arg, arg2)
				if not arg2 then
					tbl22[arg] = nil;
				elseif not (tbl22[arg] == arg2 or game.Players.MaxPlayers <= game.Players.NumPlayers) then
					tbl22[arg] = arg2;
					pcall(function()
						local tbl23 = {
							Url = "https://raw.banana-hub.xyz/api/data",
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json", Authorization = getgenv().Key },
						};
						local jsonEncode = HttpService2.JSONEncode;
						local tbl24 = {
							name = arg2,
							jobid = fn77(game.JobId),
							Players = game.Players.NumPlayers,
							placeid = game.PlaceId,
							distance = arg2 == "Mirage" and math.floor(((workspace.Map.MysticIsland:GetPivot().Position - Vector3.new(-16204, 9, 479)) * Vector3.new(1, 0, 1)).Magnitude / 10) or nil,
							sea = (arg == "Haki" or arg == "Near4Hours") and (flag9 and 2 or 3) or nil,
						};
						local n17;
						if arg2 == "FullMoon" then
							n17 = game.Lighting.ClockTime >= 12 and game.Lighting.ClockTime < 18 and math.ceil(18 - game.Lighting.ClockTime) or 0;
						else
							n17 = nil;
						end;
						tbl24.fullmoonin = n17;
						tbl24.fullmoonendsin = arg2 == "FullMoon" and math.ceil((5 - game.Lighting.ClockTime) % 24) or nil;
						tbl23.Body = jsonEncode(HttpService2, tbl24);
						v22(tbl23);
					end);
				end;
			end;
			local fn79 = function(arg)
				return arg:FindFirstChild("Humanoid") and arg.Humanoid.Health > 0 and (arg:FindFirstChild("HumanoidRootPart"));
			end;
			local fn80 = function(arg)
				for _, v23 in ipairs({ workspace.Enemies, game.ReplicatedStorage }) do
					for _, v24 in ipairs(v23:GetChildren()) do
						if v24.Name ~= arg then continue; end;
						if fn79(v24) then return true; end;
					end;
				end;
			end;
			local fn81 = function()
				for _, v23 in ipairs({ workspace.Enemies, game.ReplicatedStorage }) do
					for _, v24 in ipairs(v23:GetChildren()) do
						if v24:IsA("Model") and v24.Name ~= "Oni2" and v24.Name ~= "Jack o' Lantern"
							and v24.Name ~= "Pumpkin Snowman"
						then
							if v24.Name:find("Boss") then continue; end;
							if v24.Name:find("Friend") then continue; end;
							if v24.Name:find("Wraith") then continue; end;
							if v24.Name ~= "rip_indra True Form" and fn79(v24)
								and (v24.HumanoidRootPart.Position - Vector3.new(-5543, 313, -2964)).Magnitude < 1000
							then
								return true;
							end;
						end;
					end;
				end;
			end;
			task.spawn(function()
				while flag9 or flag10 do
					pcall(function()
						local response = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ColorsDealer", "1", true);
						local flag11 = type(response) == "string" and response:gsub("%d+", ""):gsub("%s+$", "");
						fn78("Haki", table.find({ "Winter Sky", "Pure Red", "Snow White" }, flag11) and flag11);
						if flag9 then
							local response2 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1");
							local flag12 = type(response2) == "string";
							if flag12 then
								fn78("Sword", response2);
							else
								fn78("Sword", flag12);
							end;
						end;
					end);
					task.wait(20);
				end;
			end);
			local v23;
			while true do
				pcall(function()
					for k, v24 in pairs({
						["rip_indra True Form"] = "Rip Indra",
						["Dough King"] = "Dough King",
						Darkbeard = "Darkbeard",
						["Cursed Captain"] = "Cursed Captain",
						["Soul Reaper"] = "Soul Reaper",
						["Cake Queen"] = "Cake Queen",
						["Cake Prince"] = "Cake Prince",
						["Tyrant of the Skies"] = "Tyrant of the Skies",
					}) do
						fn78(v24, fn80(k) and v24);
					end;
					if fn81() then
						v23 = os.clock();
					end;
					fn78("Raid Castle", v23 and os.clock() - v23 < 30 and "Raid Castle");
					if flag10 then
						fn78("Mirage", workspace.Map:FindFirstChild("MysticIsland") and "Mirage");
						local clockTime = game.Lighting.ClockTime;
						local sky = game.Lighting:FindFirstChild("Sky");
						local sky2 = game.Lighting:GetAttribute("MoonPhase") == 5;
						if sky2 then
							if sky then
								sky2 = sky.MoonTextureId:find("9709149431");
								if sky2 then
									if clockTime >= 12 then
										sky2 = "FullMoon";
									else
										sky2 = clockTime < 5 and "FullMoon";
									end;
								end;
							else
								sky2 = sky;
							end;
						end;
						fn78("FullMoon", sky2);
					end;
					if flag9 or flag10 then
						local v24 = math.huge;
						for _, child in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
							v24 = math.min(v24, child:GetAttribute("TimeIn") or math.huge);
						end;
						local n17 = workspace:GetServerTimeNow() - v24;
						fn78("Near4Hours", n17 > 0 and 14400 - n17 % 14400 <= 1800 and "Near4Hours");
					end;
				end);
				task.wait(2);
			end;
		end);
	end, function(arg)
		return tostring(arg);
	end);
	if not ok3 then
		_warn("[Banana Fruit Farm] stage " .. tostring(getgenv().__BF_FRUIT_STAGE) .. ": " .. tostring(result5));
	end;
	return true;
end;
