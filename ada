<!DOCTYPE html>
<html lang="zh-Hant" class="dark">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <title>特戰第五大隊第一中隊專屬系統</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Noto+Sans+TC:wght@400;500;700&display=swap" rel="stylesheet" />
  <script>
    tailwind.config = {
      darkMode: 'class',
      theme: { extend: { fontFamily: { sans: ['"Noto Sans TC"', 'Inter', 'sans-serif'] } } }
    };
  </script>
  <style>
    * { box-sizing: border-box; -webkit-tap-highlight-color: transparent; }
    html, body {
      background-color: #121212;
      color: #e5e7eb;
      font-family: "Noto Sans TC", "Inter", sans-serif;
      margin: 0;
      padding: 0;
      height: 100dvh;
      min-height: 100dvh;
      overflow: hidden;
    }
    .sheet-scroll::-webkit-scrollbar { width: 6px; height: 6px; }
    .sheet-scroll::-webkit-scrollbar-track { background: #121212; }
    .sheet-scroll::-webkit-scrollbar-thumb { background: #3f3f46; border-radius: 3px; }
    .grid-table { border-collapse: separate; border-spacing: 0; width: max-content; min-width: 100%; }
    .grid-table th, .grid-table td { border-right: 1px solid #2d2d2d; border-bottom: 1px solid #2d2d2d; padding: 0; vertical-align: middle; }
    .sticky-top { position: sticky; top: 0; z-index: 20; background-color: #1e1e1e; }
    .sticky-left { position: sticky; left: 0; z-index: 15; }
    .sticky-corner { position: sticky; top: 0; left: 0; z-index: 30; background-color: #1e1e1e; }
    .cell-box { width: 46px; height: 26px; display: flex; align-items: center; justify-content: center; padding: 2px; cursor: pointer; user-select: none; touch-action: manipulation; }
    .pill { width: 100%; height: 100%; border-radius: 9999px; display: flex; align-items: center; justify-content: center; font-size: 11px; font-weight: 700; line-height: 1; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; padding: 0 2px; }
    .view-mode .cell-box { cursor: default; }
    .brush-mode .cell-box:active { transform: scale(0.92); }
    .summary-label { position: sticky; left: 0; z-index: 25; background-color: #365933; color: #f3fef6; font-size: 11px; font-weight: 700; text-align: center; padding: 0 6px; height: 23px; border-right: 1px solid #2d2d2d; border-bottom: 1px solid #1f331d; }
    .summary-cell { background-color: #5b8c52; color: #0b140a; font-size: 11px; font-weight: 700; text-align: center; height: 23px; border-right: 1px solid #3c6136; border-bottom: 1px solid #3c6136; }
    @keyframes fadeUp { from { transform: translateY(12px); opacity: 0; } to { transform: translateY(0); opacity: 1; } }
    .toast-item { animation: fadeUp 0.2s ease-out; }
    .no-scrollbar::-webkit-scrollbar { display: none; }
    .no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
    .handover-beacon { display: inline-flex; align-items: center; gap: 6px; padding: 2px 8px; border-radius: 9999px; font-size: 11px; font-weight: 700; border: 1px solid rgba(255,255,255,0.12); }
    .beacon-bulb { width: 9px; height: 9px; border-radius: 9999px; flex-shrink: 0; }
    .beacon-normal { background: rgba(16, 185, 129, 0.14); border-color: rgba(52, 211, 153, 0.45); color: #6ee7b7; }
    .beacon-normal .beacon-bulb { background: #34d399; box-shadow: 0 0 8px #34d399; }
    .beacon-handovering { background: rgba(245, 158, 11, 0.18); border-color: rgba(251, 191, 36, 0.7); color: #fde68a; }
    .beacon-handovering .beacon-bulb { background: #fbbf24; box-shadow: 0 0 12px #fbbf24, 0 0 20px rgba(245, 158, 11, 0.65); animation: beaconPulse 0.9s ease-in-out infinite; }
    .beacon-completed { background: rgba(56, 189, 248, 0.16); border-color: rgba(56, 189, 248, 0.55); color: #bae6fd; }
    .beacon-completed .beacon-bulb { background: #38bdf8; box-shadow: 0 0 9px #38bdf8; }
    @keyframes beaconPulse { 0%, 100% { transform: scale(1); opacity: 1; } 50% { transform: scale(1.35); opacity: 0.45; } }
    @media (max-width: 640px) { .sheet-tab { padding-left: 10px; padding-right: 10px; font-size: 11px; } }
  </style>
</head>
<body class="flex flex-col bg-[#121212] text-gray-200" style="height: 100dvh; min-height: 100dvh;">
  <div id="authGate" class="fixed inset-0 z-50 bg-[#0e0e0e] flex items-center justify-center p-4 overflow-y-auto">
    <div class="w-full max-w-sm bg-[#1e1e1e] border border-[#333] rounded-2xl p-5 space-y-4 shadow-2xl my-auto">
      <div>
        <h2 class="text-base font-bold text-white">特戰第五大隊第一中隊專屬系統</h2>
        <p id="authSubtitle" class="text-xs text-gray-400 mt-1">請先登入或註冊帳號，經站長審核後輸入通行碼</p>
      </div>
      <div id="authStepLogin" class="space-y-3">
        <div class="grid grid-cols-2 bg-[#121212] p-1 rounded-xl border border-[#333]">
          <button id="authTabLoginBtn" type="button" class="py-1.5 rounded-lg text-xs font-bold bg-emerald-600 text-white">帳號登入</button>
          <button id="authTabRegisterBtn" type="button" class="py-1.5 rounded-lg text-xs font-bold text-gray-400 hover:text-white">自助註冊</button>
        </div>
        <form id="authCredForm" class="space-y-2.5">
          <div id="authRegisterFields" class="hidden grid grid-cols-2 gap-2">
            <div>
              <label class="block text-[11px] font-bold text-gray-300 mb-1">級職</label>
              <input id="authRankInput" type="text" placeholder="如：上士、中尉" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-xl px-3 py-2 text-xs text-white focus:outline-none focus:border-emerald-500" />
            </div>
            <div>
              <label class="block text-[11px] font-bold text-gray-300 mb-1">姓名</label>
              <input id="authNameInput" type="text" placeholder="如：王大明" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-xl px-3 py-2 text-xs text-white focus:outline-none focus:border-emerald-500" />
            </div>
          </div>
          <div>
            <label class="block text-[11px] font-bold text-gray-300 mb-1">自訂帳號（英數、底線，免填 @）</label>
            <input id="authUsernameInput" type="text" autocomplete="username" placeholder="例如：wang123" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-xl px-3 py-2 text-sm text-white focus:outline-none focus:border-emerald-500" />
            <div class="text-[10px] text-gray-500 mt-1">內部虛擬識別：<span id="authVirtualPreview" class="text-emerald-400">...@5b1c.local</span></div>
          </div>
          <div>
            <label class="block text-[11px] font-bold text-gray-300 mb-1">密碼（至少 6 碼）</label>
            <input id="authPasswordInput" type="password" autocomplete="current-password" placeholder="請輸入密碼" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-xl px-3 py-2 text-sm text-white focus:outline-none focus:border-emerald-500" />
          </div>
          <button id="authCredSubmitBtn" type="submit" class="w-full py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-500 text-xs font-bold text-white transition">登入系統</button>
        </form>
        <div class="relative py-1">
          <div class="absolute inset-0 flex items-center"><div class="w-full border-t border-[#333]"></div></div>
          <div class="relative flex justify-center text-[10px]"><span class="bg-[#1e1e1e] px-2 text-gray-500">或</span></div>
        </div>
        <button id="googleLoginBtn" type="button" class="w-full py-2.5 px-4 rounded-xl bg-white text-black text-xs font-bold hover:bg-gray-200 transition">使用 Google 帳號登入</button>
        <p id="authErrorHint" class="hidden text-[11px] text-rose-300 bg-rose-950/50 border border-rose-700/50 rounded-lg px-3 py-2"></p>
      </div>
      <div id="authStepPending" class="hidden space-y-3">
        <div class="p-3 rounded-xl bg-amber-950/50 border border-amber-500/40 text-xs text-amber-200 space-y-1">
          <div class="font-bold">等待站長同意授權</div>
          <div id="pendingProfileText" class="text-[11px] text-amber-100"></div>
          <div id="pendingUidText" class="text-[11px] text-amber-300/80 break-all"></div>
          <div id="pendingStatusText" class="text-[11px] text-amber-300/80 break-all"></div>
        </div>
        <div class="flex gap-2">
          <button id="recheckAuthBtn" type="button" class="flex-1 py-2 rounded-xl bg-[#2d2d2d] hover:bg-[#3a3a3a] text-xs font-bold text-white">重新檢查</button>
          <button id="pendingLogoutBtn" type="button" class="px-3.5 py-2 rounded-xl bg-rose-900/60 hover:bg-rose-800 text-xs font-bold text-rose-100">登出</button>
        </div>
      </div>
      <div id="authStepRole" class="hidden space-y-3">
        <div class="text-[11px] text-emerald-300 bg-emerald-950/40 border border-emerald-700/40 rounded-lg px-3 py-2 space-y-0.5">
          <div>已核准帳號：<span id="approvedEmailText" class="font-semibold"></span></div>
          <div id="approvedProfileText" class="text-emerald-200/80"></div>
        </div>
        <div id="preRoleSetupBox" class="bg-[#121212] border border-[#2d2d2d] rounded-xl p-3 space-y-2.5 text-xs">
          <div class="flex items-center justify-between">
            <span class="font-bold text-amber-300">進入前補設資料（選填）</span>
            <button id="togglePreRoleSetupBtn" type="button" class="text-[11px] text-emerald-400 hover:underline">展開 / 收合</button>
          </div>
          <div id="preRoleSetupBody" class="space-y-2">
            <div class="grid grid-cols-2 gap-2">
              <input id="preRoleRankInput" type="text" placeholder="級職（如：上士）" class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-xs text-white" />
              <input id="preRoleNameInput" type="text" placeholder="姓名（如：王大明）" class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-xs text-white" />
            </div>
            <div id="preRoleCredFields" class="grid grid-cols-2 gap-2">
              <input id="preRoleUsernameInput" type="text" placeholder="自訂帳號（免填 @）" class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-xs text-white" />
              <input id="preRolePasswordInput" type="password" placeholder="密碼（至少 6 碼）" class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-xs text-white" />
            </div>
            <button id="savePreRoleSetupBtn" type="button" class="w-full py-1.5 rounded-lg bg-[#2d2d2d] hover:bg-[#3a3a3a] text-emerald-300 border border-emerald-700/50 text-xs font-bold transition">儲存級職姓名／綁定帳密</button>
          </div>
        </div>
        <div class="space-y-2">
          <label class="block text-xs font-bold text-gray-300">輸入檢視、值星或管理員通行碼</label>
          <input id="rolePasswordInput" type="password" autocomplete="current-password" placeholder="請輸入通行碼" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-xl px-3 py-2 text-sm text-white focus:outline-none focus:border-emerald-500" />
          <button id="verifyRoleBtn" type="button" class="w-full py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-500 text-xs font-bold text-white transition">驗證並進入</button>
        </div>
        <button id="roleLogoutBtn" type="button" class="w-full py-2 rounded-xl bg-[#2a2a2a] hover:bg-[#363636] text-xs font-bold text-gray-300">登出切換帳號</button>
      </div>
    </div>
  </div>

  <header class="bg-[#1e1e1e] border-b border-[#2d2d2d] px-2.5 py-1.5 flex flex-col gap-1.5 shrink-0 z-40">
    <div class="flex items-center justify-between gap-2 overflow-x-auto no-scrollbar">
      <div class="flex items-center gap-1.5 shrink-0">
        <h1 class="text-sm font-bold text-white tracking-wide">特戰第五大隊第一中隊專屬系統</h1>
        <button id="syncStatusBtn" type="button" title="點擊手動重新同步" class="flex items-center gap-1 px-2 py-0.5 rounded-full text-[10px] font-bold border bg-[#121212] border-[#3a3a3a] text-gray-300">
          <span id="syncDot" class="w-2 h-2 rounded-full bg-amber-400"></span>
          <span id="syncText">同步中</span>
        </button>
      </div>
      <div class="flex items-center gap-1.5 shrink-0">
        <button id="openAccountLinkBtn" type="button" class="px-2 py-0.5 rounded-lg bg-[#2a2a2a] hover:bg-[#363636] text-emerald-300 border border-emerald-700/50 text-[11px] font-bold">帳號/綁定</button>
        <div class="flex bg-[#121212] p-0.5 rounded-lg border border-[#3a3a3a]" id="modeSwitcher">
          <button id="btnViewMode" type="button" class="px-2 py-0.5 rounded-md text-[11px] font-bold transition">檢視</button>
          <button id="btnDutyMode" type="button" class="px-2 py-0.5 rounded-md text-[11px] font-bold transition">值星</button>
          <button id="btnAdminMode" type="button" class="px-2 py-0.5 rounded-md text-[11px] font-bold transition">管理員</button>
        </div>
        <button id="logoutBtn" type="button" class="px-2 py-0.5 rounded-lg bg-rose-900/60 hover:bg-rose-800 text-rose-100 border border-rose-700/60 text-[11px] font-bold">登出</button>
      </div>
    </div>
    <div id="scheduleToolbar" class="flex items-center justify-between gap-1.5 overflow-x-auto no-scrollbar">
      <div class="flex items-center gap-1.5 shrink-0">
        <div class="flex items-center bg-[#121212] border border-[#3a3a3a] rounded-lg px-1 py-0.5">
          <button id="prevMonthBtn" type="button" class="p-0.5 text-gray-400 hover:text-white" title="上個月"><svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15 19l-7-7 7-7"/></svg></button>
          <input type="month" id="monthPicker" value="2026-12" class="bg-transparent text-xs font-bold text-white w-[104px] text-center focus:outline-none [color-scheme:dark]" />
          <button id="nextMonthBtn" type="button" class="p-0.5 text-gray-400 hover:text-white" title="下個月"><svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7"/></svg></button>
        </div>
        <span id="rocBadge" class="hidden sm:inline-block text-[11px] font-semibold px-2 py-0.5 rounded bg-emerald-900/60 text-emerald-300 border border-emerald-700/50">115年12月</span>
        <button id="openHolidayBtn" type="button" class="admin-only px-2 py-1 rounded-lg bg-amber-500/20 hover:bg-amber-500/30 text-amber-300 border border-amber-500/40 text-[11px] font-bold">🎉 國定假日</button>
      </div>
      <div class="flex items-center gap-1.5 shrink-0">
        <button id="autoRestOffDaysBtn" type="button" class="admin-only px-2 py-1 rounded-lg bg-violet-500/20 hover:bg-violet-500/30 text-violet-200 border border-violet-500/40 text-[11px] font-bold">🗓️ 例假一鍵排休</button>
        <button id="addSoldierTopBtn" type="button" class="admin-only px-2 py-1 rounded-lg bg-emerald-700/60 hover:bg-emerald-600 text-white text-[11px] font-bold">+ 人員</button>
      </div>
    </div>
    <div id="brushBar" class="hidden flex items-center gap-1.5 overflow-x-auto no-scrollbar pt-1 border-t border-[#2d2d2d]">
      <button id="btnSingleToggle" type="button" class="shrink-0 px-2.5 py-1 rounded-full bg-sky-700 text-white text-xs font-bold">✏️ 單格</button>
      <div id="brushPalette" class="flex items-center gap-1.5 shrink-0"></div>
      <div class="h-4 w-px bg-[#3a3a3a] mx-0.5 shrink-0"></div>
      <button id="openBatchBtn" type="button" class="shrink-0 px-2.5 py-1 rounded-full bg-amber-500 text-black text-xs font-bold">⚡ 指定區間套用</button>
      <button id="quickCodesBtn" type="button" class="shrink-0 px-2.5 py-1 rounded-full bg-[#2d2d2d] text-gray-200 border border-[#444] text-xs font-bold">🎨 改色</button>
    </div>
  </header>

  <main class="flex-1 min-h-0 overflow-hidden relative bg-[#121212]">
    <section id="tab-schedule" class="h-full w-full flex flex-col">
      <div id="gridScrollContainer" class="sheet-scroll flex-1 overflow-auto relative view-mode">
        <table class="grid-table" id="scheduleTable">
          <thead id="scheduleHead"></thead>
          <tbody id="scheduleBody"></tbody>
          <tfoot id="scheduleFoot"></tfoot>
        </table>
      </div>
    </section>

    <section id="tab-duty" class="hidden h-full w-full overflow-y-auto sheet-scroll p-3 pb-6">
      <div class="max-w-5xl mx-auto space-y-3">
        <div class="bg-[#1e1e1e] border border-[#2d2d2d] rounded-xl p-3 flex flex-wrap items-center justify-between gap-2">
          <div class="flex items-center gap-2 flex-wrap">
            <h2 class="text-sm font-bold text-sky-300">當日勤務與課表</h2>
            <select id="dutyDaySelect" class="bg-[#121212] border border-[#3a3a3a] rounded-lg px-2 py-1 text-xs text-white"></select>
            <span id="dutyDaySummary" class="text-xs text-emerald-300 font-bold"></span>
          </div>
          <div class="flex flex-wrap items-center gap-1.5 text-xs">
            <input id="dutySearchInput" type="text" placeholder="查姓名/課表/教官" class="bg-[#121212] border border-[#3a3a3a] rounded-lg px-2 py-1 text-white w-36" />
            <label class="flex items-center gap-1 text-[11px] text-gray-300 px-1.5"><input id="dutyShowAllCb" type="checkbox" />全員</label>
            <button id="dutyTogglePoolBtn" type="button" class="px-2 py-1 rounded-lg bg-emerald-700 hover:bg-emerald-600 text-white font-bold">閒置 / 執勤總覽</button>
            <button id="dutyAddCourseTableBtn" type="button" class="duty-up px-2 py-1 rounded-lg bg-cyan-600 hover:bg-cyan-500 text-white font-bold">＋課表</button>
            <button id="dutyAddSelectTableBtn" type="button" class="duty-up px-2 py-1 rounded-lg bg-indigo-600 hover:bg-indigo-500 text-white font-bold">＋文字表格</button>
            <button id="dutyAddCarsBtn" type="button" class="duty-up px-2 py-1 rounded-lg bg-amber-600 hover:bg-amber-500 text-black font-bold">＋車長/駕駛</button>
            <button id="dutyAddStandbyBtn" type="button" class="duty-up px-2 py-1 rounded-lg bg-teal-600 hover:bg-teal-500 text-white font-bold">＋待命班</button>
            <button id="dutyAddTextBtn" type="button" class="duty-up px-2 py-1 rounded-lg bg-emerald-600 hover:bg-emerald-500 text-white font-bold">＋文字大格</button>
            <button id="dutyAddSlotsBtn" type="button" class="duty-up px-2 py-1 rounded-lg bg-purple-700 hover:bg-purple-600 text-white font-bold">＋格位</button>
            <button id="dutyCopyPrevBtn" type="button" class="duty-up px-2 py-1 rounded-lg bg-sky-700 hover:bg-sky-600 text-white font-bold">複製前日</button>
            <button id="dutyCopyReportBtn" type="button" class="px-2 py-1 rounded-lg bg-[#2d2d2d] hover:bg-[#3a3a3a] text-gray-200 font-bold">複製報表</button>
            <button id="dutyClearDayBtn" type="button" class="duty-up px-2 py-1 rounded-lg bg-rose-950 hover:bg-rose-900 text-rose-200 font-bold">清空當日</button>
          </div>
        </div>
        <div id="dutyPoolPanel" class="bg-[#1a1f1c] border border-emerald-700/50 rounded-xl p-3 space-y-2.5"></div>
        <div id="dutyHitBar" class="hidden text-xs text-emerald-200 bg-emerald-950/40 border border-emerald-700/40 rounded-lg px-3 py-2"></div>
        <div id="dutyDrawerBody" class="space-y-2.5"></div>
      </div>
    </section>

    <section id="tab-roster" class="hidden h-full w-full overflow-y-auto sheet-scroll p-3 pb-6">
      <div class="max-w-5xl mx-auto space-y-3">
        <div class="flex items-center justify-between gap-2 flex-wrap">
          <div>
            <h2 class="text-base font-bold text-white">人員總覽</h2>
            <p class="text-xs text-gray-400">可上下拖曳 ⋮⋮ 或按箭頭調整順序、直接修改階級與姓名，並查看積欠假與慰勞假（按年分算）</p>
          </div>
          <div class="flex items-center gap-2 flex-wrap">
            <button id="openRankStyleBtn" type="button" class="admin-only px-3 py-1.5 rounded-lg bg-amber-500/20 hover:bg-amber-500/30 text-amber-300 border border-amber-500/40 text-xs font-bold">🎨 階級配色</button>
            <button id="addSoldierRosterBtn" type="button" class="admin-only px-3 py-1.5 rounded-lg bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-bold shadow">+ 新增人員</button>
          </div>
        </div>
        <div class="bg-[#1e1e1e] border border-[#2d2d2d] rounded-xl overflow-x-auto sheet-scroll">
          <table class="w-full text-xs border-collapse min-w-[760px]">
            <thead>
              <tr class="bg-[#151515] text-gray-300 border-b border-[#2d2d2d]">
                <th class="sticky left-0 z-20 bg-[#151515] px-2 py-2.5 text-center border-r border-[#2d2d2d] w-[72px]">順序</th>
                <th class="sticky left-[72px] z-20 bg-[#151515] px-2 py-2.5 text-left border-r border-[#2d2d2d] w-[96px]">階級</th>
                <th class="sticky left-[168px] z-20 bg-[#151515] px-2 py-2.5 text-left border-r border-[#2d2d2d] w-[112px]">姓名</th>
                <th class="px-2 py-2.5 text-center border-r border-[#2d2d2d]">上月積欠</th>
                <th class="px-2 py-2.5 text-center border-r border-[#2d2d2d]">本月積欠</th>
                <th class="px-2 py-2.5 text-center border-r border-[#2d2d2d]">微調</th>
                <th class="px-2 py-2.5 text-center border-r border-[#2d2d2d]">年應慰</th>
                <th class="px-2 py-2.5 text-center border-r border-[#2d2d2d]">年已慰</th>
                <th class="px-2 py-2.5 text-center border-r border-[#2d2d2d]">年已慰調整</th>
                <th class="px-2 py-2.5 text-center border-r border-[#2d2d2d]">年未慰</th>
                <th class="px-2 py-2.5 text-center border-r border-[#2d2d2d]">年未慰調整</th>
                <th class="px-2 py-2.5 text-center">操作</th>
              </tr>
            </thead>
            <tbody id="rosterTableBody"></tbody>
          </table>
        </div>
      </div>
    </section>

    <section id="tab-codes" class="hidden h-full w-full overflow-y-auto sheet-scroll p-3 pb-6">
      <div class="max-w-3xl mx-auto space-y-3">
        <div class="flex items-center justify-between">
          <div><h2 class="text-base font-bold text-white">假別代碼與顏色設定</h2><p class="text-xs text-gray-400">修改名稱、背景色與文字色後將自動同步至雲端與本機快取</p></div>
          <button id="addCodeBtn" type="button" class="admin-only px-3 py-1.5 rounded-lg bg-purple-600 hover:bg-purple-500 text-white text-xs font-bold shadow">+ 新增假別</button>
        </div>
        <div id="codeListContainer" class="grid grid-cols-1 sm:grid-cols-2 gap-2"></div>
      </div>
    </section>

    <section id="tab-export" class="hidden h-full w-full overflow-y-auto sheet-scroll p-3 pb-6">
      <div class="max-w-xl mx-auto space-y-3">
        <div><h2 class="text-base font-bold text-white">雲端同步、匯出與密碼管理</h2><p class="text-xs text-gray-400">拆分文件：<code>schedules/5b1c_leave</code>、<code>schedules/5b1c_duty</code></p></div>
        <div class="bg-[#1e1e1e] border border-[#2d2d2d] rounded-xl p-4 space-y-2.5">
          <div class="text-xs font-bold text-amber-300">年度慰勞假結算與歸零（依目前選擇年份）</div>
          <p class="text-[11px] text-gray-400">歸零前會自動下載 JSON 備份；僅清除該年度的「年已慰／年未慰調整與起始基準」，不影響歷史月份排假紀錄。</p>
          <button id="resetYearComfortBtn" type="button" class="w-full py-2 rounded-lg bg-amber-600 hover:bg-amber-500 text-black text-xs font-bold transition">備份並歸零當年度年已慰／年未慰</button>
        </div>
        <div class="bg-[#1e1e1e] border border-[#2d2d2d] rounded-xl p-4 space-y-2.5">
          <div class="text-xs font-bold text-amber-300">修改三組身分通行碼（同步至雲端設定）</div>
          <div class="grid grid-cols-1 sm:grid-cols-3 gap-2">
            <input id="newViewerPwdInput" type="password" placeholder="新檢視密碼" class="bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-xs text-white" />
            <input id="newDutyPwdInput" type="password" placeholder="新值星密碼" class="bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-xs text-white" />
            <input id="newAdminPwdInput" type="password" placeholder="新管理員密碼" class="bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-xs text-white" />
          </div>
          <button id="savePasswordsBtn" type="button" class="w-full py-2 rounded-lg bg-amber-500 hover:bg-amber-400 text-black text-xs font-bold transition">儲存三組密碼</button>
        </div>
        <div class="bg-[#1e1e1e] border border-[#2d2d2d] rounded-xl p-4 space-y-2.5">
          <div class="flex items-center justify-between gap-2">
            <div><div class="text-xs font-bold text-emerald-300">帳號審核、授權與刪除</div><div class="text-[11px] text-gray-400">顯示級職、姓名、帳號與綁定狀態，管理員可授權、停用或刪除</div></div>
            <button id="refreshAccessListBtn" type="button" class="px-2.5 py-1 rounded-lg bg-[#2d2d2d] hover:bg-[#3f3f46] text-xs font-bold text-gray-200">重新整理</button>
          </div>
          <div id="accessRequestList" class="space-y-2 max-h-72 overflow-y-auto sheet-scroll"><div class="text-xs text-gray-500">尚未載入</div></div>
        </div>
        <div id="cloudUploadBanner" class="hidden bg-amber-950/50 border border-amber-500/60 rounded-xl p-3 flex items-center justify-between gap-2">
          <div class="text-xs text-amber-200"><div class="font-bold">偵測到雲端尚無拆分資料，但本機有排假/勤務紀錄</div><div class="text-[11px] text-amber-300/80">可一鍵將資料推送至 5b1c_leave 與 5b1c_duty。</div></div>
          <button id="bannerPushBtn" type="button" class="px-3 py-1.5 rounded-lg bg-amber-500 text-black text-xs font-bold shrink-0">一鍵上傳</button>
        </div>
        <div class="bg-[#1e1e1e] border border-[#2d2d2d] rounded-xl p-4 space-y-3">
          <button id="pushCloudBtn" type="button" class="w-full py-2.5 px-4 rounded-lg bg-emerald-600 hover:bg-emerald-500 text-white text-sm font-bold flex items-center justify-center gap-2 transition"><span>☁️</span> 手動推送目前資料到雲端（拆分同步）</button>
          <button id="pullCloudBtn" type="button" class="w-full py-2.5 px-4 rounded-lg bg-teal-700 hover:bg-teal-600 text-white text-sm font-bold flex items-center justify-center gap-2 transition"><span>🔄</span> 手動重新從雲端拉取同步</button>
          <button id="exportCsvBtn" type="button" class="w-full py-2.5 px-4 rounded-lg bg-emerald-800 hover:bg-emerald-700 text-white text-sm font-bold flex items-center justify-center gap-2 transition"><span>📊</span> 匯出當月 CSV 報表 (可用 Excel 開啟)</button>
          <button id="exportJsonBtn" type="button" class="w-full py-2.5 px-4 rounded-lg bg-sky-700 hover:bg-sky-600 text-white text-sm font-bold flex items-center justify-center gap-2 transition"><span>💾</span> 下載完整 JSON 備份檔</button>
          <label class="w-full py-2.5 px-4 rounded-lg bg-indigo-700 hover:bg-indigo-600 text-white text-sm font-bold flex items-center justify-center gap-2 cursor-pointer transition"><span>📂</span> 匯入 JSON 備份還原（並同步雲端）<input type="file" id="importJsonInput" accept=".json" class="hidden" /></label>
          <div class="border-t border-[#2d2d2d] pt-3"><button id="resetDemoBtn" type="button" class="w-full py-2 px-4 rounded-lg bg-red-900/50 hover:bg-red-800 text-red-200 border border-red-700/60 text-xs font-bold transition">重設為 ROC 115年12月 預設範例資料</button></div>
        </div>
      </div>
    </section>
  </main>

  <nav class="bg-[#1a1a1a] border-t border-[#2d2d2d] flex items-center shrink-0 z-40 min-h-[48px] overflow-x-auto no-scrollbar" style="padding-bottom: env(safe-area-inset-bottom, 0px);">
    <div class="flex items-center h-full px-1 border-r border-[#2d2d2d]"><div class="w-8 h-8 flex items-center justify-center text-emerald-400"><svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16M4 18h16"/></svg></div></div>
    <button data-tab="schedule" type="button" class="sheet-tab h-full px-4 text-xs font-bold whitespace-nowrap border-r border-[#2d2d2d] flex items-center transition">排假表</button>
    <button data-tab="duty" type="button" class="sheet-tab h-full px-4 text-xs font-bold whitespace-nowrap border-r border-[#2d2d2d] flex items-center transition">勤務課表</button>
    <button data-tab="roster" type="button" class="sheet-tab admin-only h-full px-4 text-xs font-bold whitespace-nowrap border-r border-[#2d2d2d] flex items-center transition">人員總覽</button>
    <button data-tab="codes" type="button" class="sheet-tab admin-only h-full px-4 text-xs font-bold whitespace-nowrap border-r border-[#2d2d2d] flex items-center transition">代碼設定</button>
    <button data-tab="export" type="button" class="sheet-tab admin-only h-full px-4 text-xs font-bold whitespace-nowrap border-r border-[#2d2d2d] flex items-center transition">匯出/備份</button>
  </nav>

  <!-- Modals（完整保留） -->
  <div id="accountLinkModal" class="hidden fixed inset-0 bg-black/75 z-50 flex items-center justify-center p-3">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-2xl w-full max-w-md overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between">
        <div>
          <h3 class="text-sm font-bold text-emerald-300">帳號資訊與雙向綁定</h3>
          <p class="text-[11px] text-gray-400">可綁定 Google 帳號，或為 Google 帳號補設自訂帳密</p>
        </div>
        <button onclick="closeModal('accountLinkModal')" class="text-gray-400 hover:text-white text-2xl leading-none">&times;</button>
      </div>
      <div class="p-4 space-y-3 text-xs">
        <div id="accountProvidersBox" class="bg-[#121212] border border-[#2d2d2d] rounded-xl p-3 space-y-1 text-gray-300"></div>
        <div id="linkGoogleSection" class="bg-[#121212] border border-[#2d2d2d] rounded-xl p-3 space-y-2">
          <div class="font-bold text-white">綁定 Google 帳號</div>
          <p class="text-[11px] text-gray-400">綁定後可用自訂帳密或 Google 登入同一組帳號（UID 不變）。</p>
          <button id="linkGoogleBtn" type="button" class="w-full py-2 rounded-lg bg-white text-black font-bold hover:bg-gray-200 transition">立即綁定 Google 帳號</button>
        </div>
        <form id="linkPasswordForm" class="bg-[#121212] border border-[#2d2d2d] rounded-xl p-3 space-y-2">
          <div class="font-bold text-white">設定／補設自訂帳號與密碼</div>
          <p class="text-[11px] text-gray-400">若你是用 Google 登入，可在此補設自訂帳密（@5b1c.local），之後免跳轉也能登入。</p>
          <input id="linkUsernameInput" type="text" placeholder="自訂帳號（例如：wang123）" class="w-full bg-[#1e1e1e] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-xs text-white" />
          <input id="linkPasswordInput" type="password" placeholder="密碼（至少 6 碼）" class="w-full bg-[#1e1e1e] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-xs text-white" />
          <button type="submit" class="w-full py-2 rounded-lg bg-emerald-600 hover:bg-emerald-500 text-white font-bold transition">儲存並綁定自訂帳密</button>
        </form>
        <form id="profileUpdateForm" class="bg-[#121212] border border-[#2d2d2d] rounded-xl p-3 space-y-2">
          <div class="font-bold text-white">更新級職與姓名</div>
          <div class="grid grid-cols-2 gap-2">
            <input id="profileRankInput" type="text" placeholder="級職" class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-xs text-white" />
            <input id="profileNameInput" type="text" placeholder="姓名" class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-xs text-white" />
          </div>
          <button type="submit" class="w-full py-2 rounded-lg bg-[#2d2d2d] hover:bg-[#3b3b3b] text-white font-bold transition">更新審核資料</button>
        </form>
      </div>
      <div class="px-4 py-3 bg-[#151515] border-t border-[#2d2d2d] flex justify-end">
        <button onclick="closeModal('accountLinkModal')" class="px-4 py-1.5 rounded-lg bg-[#2d2d2d] text-gray-200 text-xs font-bold">關閉</button>
      </div>
    </div>
  </div>
  <div id="dutyTextTableModal" class="hidden fixed inset-0 bg-black/70 z-50 flex items-center justify-center p-3">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-2xl w-full max-w-md overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between"><h3 class="text-sm font-bold text-cyan-300">＋新增課表</h3><button onclick="closeModal('dutyTextTableModal')" class="text-gray-400 hover:text-white text-xl leading-none">&times;</button></div>
      <div class="p-4 space-y-3">
        <div><label class="block text-xs font-bold text-gray-300 mb-1">表格標題</label><input id="dutyTextTableTitleInput" type="text" placeholder="例如：戰術課表、器材交接表" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-sm text-white" /></div>
        <div><label class="block text-xs font-bold text-gray-300 mb-1">列標籤（以逗號分隔）</label><input id="dutyTextTableRowsInput" type="text" value="2402,0204,0406,0608,0810,1012,1214,1416,1618,1820,2022,2224" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-sm text-white" /></div>
        <div><label class="block text-xs font-bold text-gray-300 mb-1">欄位標題（以逗號分隔）</label><input id="dutyTextTableColsInput" type="text" value="欄位1,欄位2" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-sm text-white" /></div>
      </div>
      <div class="px-4 py-3 bg-[#151515] border-t border-[#2d2d2d] flex justify-end gap-2"><button onclick="closeModal('dutyTextTableModal')" class="px-3.5 py-1.5 rounded-lg border border-[#3a3a3a] text-gray-300 text-xs">取消</button><button id="dutyTextTableConfirmBtn" type="button" class="px-4 py-1.5 rounded-lg bg-cyan-500 text-black text-xs font-bold">新增</button></div>
    </div>
  </div>
  <div id="dutySelectTableModal" class="hidden fixed inset-0 bg-black/70 z-50 flex items-center justify-center p-3">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-2xl w-full max-w-md overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between"><h3 class="text-sm font-bold text-indigo-300">＋新增文字表格（下拉選單）</h3><button onclick="closeModal('dutySelectTableModal')" class="text-gray-400 hover:text-white text-xl leading-none">&times;</button></div>
      <div class="p-4 space-y-3">
        <div><label class="block text-xs font-bold text-gray-300 mb-1">表格標題</label><input id="dutySelectTableTitleInput" type="text" placeholder="例如：備勤表、器材交接表" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-sm text-white" /></div>
        <div><label class="block text-xs font-bold text-gray-300 mb-1">列標籤（以逗號分隔）</label><input id="dutySelectTableRowsInput" type="text" value="2402,0204,0406,0608,0810,1012,1214,1416,1618,1820,2022,2224" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-sm text-white" /></div>
        <div><label class="block text-xs font-bold text-gray-300 mb-1">欄位標題（以逗號分隔）</label><input id="dutySelectTableColsInput" type="text" value="欄位1,欄位2" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-sm text-white" /></div>
      </div>
      <div class="px-4 py-3 bg-[#151515] border-t border-[#2d2d2d] flex justify-end gap-2"><button onclick="closeModal('dutySelectTableModal')" class="px-3.5 py-1.5 rounded-lg border border-[#3a3a3a] text-gray-300 text-xs">取消</button><button id="dutySelectTableConfirmBtn" type="button" class="px-4 py-1.5 rounded-lg bg-indigo-500 text-white text-xs font-bold">新增</button></div>
    </div>
  </div>
  <div id="dutyCarsModal" class="hidden fixed inset-0 bg-black/70 z-50 flex items-center justify-center p-3">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-2xl w-full max-w-sm overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between"><h3 class="text-sm font-bold text-amber-300">＋新增車長／駕駛區塊</h3><button onclick="closeModal('dutyCarsModal')" class="text-gray-400 hover:text-white text-xl leading-none">&times;</button></div>
      <div class="p-4 space-y-3">
        <div><label class="block text-xs font-bold text-gray-300 mb-1">區塊標題</label><input id="dutyCarsTitleInput" type="text" placeholder="例如：任務車輛派車、救護車" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-sm text-white" /></div>
        <div><label class="block text-xs font-bold text-gray-300 mb-1">車號／列標籤（以逗號分隔）</label><input id="dutyCarsPeriodsInput" type="text" value="車號 301,車號 302,車號 305" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-sm text-white" /></div>
      </div>
      <div class="px-4 py-3 bg-[#151515] border-t border-[#2d2d2d] flex justify-end gap-2"><button onclick="closeModal('dutyCarsModal')" class="px-3.5 py-1.5 rounded-lg border border-[#3a3a3a] text-gray-300 text-xs">取消</button><button id="dutyCarsConfirmBtn" type="button" class="px-4 py-1.5 rounded-lg bg-amber-500 text-black text-xs font-bold">新增</button></div>
    </div>
  </div>
  <div id="singleCellModal" class="hidden fixed inset-0 bg-black/70 z-50 flex items-end sm:items-center justify-center p-0 sm:p-4">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-t-2xl sm:rounded-2xl w-full max-w-sm overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between"><div><h3 id="scTitle" class="text-sm font-bold text-white">單人單格設定</h3><p id="scSubtitle" class="text-[11px] text-gray-400">請選擇要套用的假別</p></div><button onclick="closeModal('singleCellModal')" class="text-gray-400 hover:text-white text-2xl leading-none">&times;</button></div>
      <div class="p-4"><div id="scPalette" class="grid grid-cols-3 gap-2"></div><div class="mt-3 pt-3 border-t border-[#2d2d2d]"><label class="block text-[11px] font-bold text-gray-300 mb-1.5">自訂選項（可自選底色）</label><div class="flex gap-2 items-center"><input type="color" id="scCustomBg" value="#64748b" class="w-9 h-8 bg-[#121212] border border-[#3a3a3a] rounded-lg cursor-pointer p-0.5 shrink-0" /><input type="text" id="scCustomInput" maxlength="6" placeholder="如：支援、打靶" class="flex-1 bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-xs text-white" /><button type="button" id="scCustomApplyBtn" class="px-3 py-1.5 rounded-lg bg-emerald-600 text-white text-xs font-bold shrink-0">套用</button></div></div></div>
      <div class="px-4 py-3 bg-[#151515] border-t border-[#2d2d2d] flex justify-end"><button onclick="closeModal('singleCellModal')" class="px-4 py-1.5 rounded-lg bg-[#2d2d2d] text-gray-200 text-xs font-bold">取消</button></div>
    </div>
  </div>
  <div id="personDetailModal" class="hidden fixed inset-0 bg-black/70 z-50 flex items-end sm:items-center justify-center p-0 sm:p-4">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-t-2xl sm:rounded-2xl w-full max-w-sm overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between"><div><h3 id="pdName" class="text-base font-bold text-white">--</h3><p id="pdSubtitle" class="text-[11px] text-gray-400">個人休假統計摘要</p></div><button onclick="closeModal('personDetailModal')" class="text-gray-400 hover:text-white text-2xl leading-none">&times;</button></div>
      <div class="p-4 space-y-3" id="pdContent"></div>
      <div class="px-4 py-3 bg-[#151515] border-t border-[#2d2d2d] flex justify-between gap-2"><button id="pdEditBtn" type="button" class="admin-only flex-1 py-2 rounded-lg bg-[#2d2d2d] text-white text-xs font-bold">編輯額度 / 資料</button><button onclick="closeModal('personDetailModal')" class="px-4 py-2 rounded-lg bg-emerald-600 text-white text-xs font-bold ml-auto">關閉</button></div>
    </div>
  </div>
  <div id="batchModal" class="hidden fixed inset-0 bg-black/70 z-50 flex items-center justify-center p-3">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-2xl w-full max-w-md overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between"><h3 class="text-sm font-bold text-amber-400">⚡ 指定日期區間批次套用</h3><button onclick="closeModal('batchModal')" class="text-gray-400 hover:text-white text-xl leading-none">&times;</button></div>
      <div class="p-4 space-y-3 max-h-[78vh] overflow-y-auto sheet-scroll">
        <div><div class="flex items-center justify-between mb-1"><label class="text-xs font-bold text-gray-300">選擇人員</label><div class="flex gap-2 text-xs"><button type="button" id="batchSelectAll" class="text-emerald-400">全選</button><button type="button" id="batchSelectNone" class="text-gray-400">全不選</button></div></div><div id="batchRosterList" class="max-h-36 overflow-y-auto sheet-scroll grid grid-cols-2 gap-1.5 bg-[#121212] p-2 rounded-lg border border-[#2d2d2d]"></div></div>
        <div class="grid grid-cols-2 gap-2.5">
          <div><label class="block text-xs font-bold text-gray-300 mb-1">起始日期</label><input type="date" id="batchStartDate" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-xs text-white [color-scheme:dark]" /></div>
          <div><label class="block text-xs font-bold text-gray-300 mb-1">結束日期</label><input type="date" id="batchEndDate" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-xs text-white [color-scheme:dark]" /></div>
        </div>
        <div><label class="block text-xs font-bold text-gray-300 mb-1">套用假別</label><select id="batchCodeSelect" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-3 py-1.5 text-sm text-white"></select></div>
        <label class="flex items-center gap-2 text-xs text-gray-300 cursor-pointer"><input type="checkbox" id="batchOnlyWeekend" class="rounded bg-[#121212]" />僅套用於週六、週日與國定假日</label>
      </div>
      <div class="px-4 py-3 bg-[#151515] border-t border-[#2d2d2d] flex justify-end gap-2"><button onclick="closeModal('batchModal')" class="px-3.5 py-1.5 rounded-lg border border-[#3a3a3a] text-gray-300 text-xs">取消</button><button id="applyBatchBtn" type="button" class="px-4 py-1.5 rounded-lg bg-amber-500 text-black text-xs font-bold">立即套用</button></div>
    </div>
  </div>
  <div id="soldierModal" class="hidden fixed inset-0 bg-black/70 z-50 flex items-center justify-center p-3">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-2xl w-full max-w-sm overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between"><h3 id="soldierModalTitle" class="text-sm font-bold text-white">新增人員</h3><button onclick="closeModal('soldierModal')" class="text-gray-400 hover:text-white text-xl leading-none">&times;</button></div>
      <form id="soldierForm" class="p-4 space-y-3">
        <input type="hidden" id="editSoldierId" />
        <div class="grid grid-cols-2 gap-2.5"><div><label class="block text-xs font-bold text-gray-300 mb-1">階級</label><input type="text" id="sRank" required class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-sm text-white" /></div><div><label class="block text-xs font-bold text-gray-300 mb-1">姓名</label><input type="text" id="sName" required class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-sm text-white" /></div></div>
        <div class="grid grid-cols-2 gap-2.5"><div><label class="block text-xs font-bold text-gray-300 mb-1">本月應休</label><input type="number" id="sEntitled" min="0" max="31" value="10" required class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-sm text-white" /></div><div><label class="block text-xs font-bold text-gray-300 mb-1">初始上月積欠</label><input type="number" id="sPrevOwed" min="-30" max="90" value="0" required class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-sm text-white" /></div></div>
        <div class="grid grid-cols-2 gap-2.5"><div><label class="block text-xs font-bold text-gray-300 mb-1">年應休慰</label><input type="number" id="sAnnualComfort" min="0" max="60" value="14" required class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-sm text-white" /></div><div><label class="block text-xs font-bold text-gray-300 mb-1">年初/歷史已休慰</label><input type="number" id="sHistComfort" min="0" max="60" value="0" required class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-sm text-white" /></div></div>
        <div class="flex items-center justify-between pt-2 border-t border-[#2d2d2d]"><button type="button" id="deleteSoldierBtn" class="hidden px-3 py-1.5 rounded-lg text-rose-400 text-xs font-bold">刪除</button><div class="flex gap-2 ml-auto"><button type="button" onclick="closeModal('soldierModal')" class="px-3.5 py-1.5 rounded-lg border border-[#3a3a3a] text-gray-300 text-xs">取消</button><button type="submit" class="px-4 py-1.5 rounded-lg bg-emerald-600 text-white text-xs font-bold">儲存</button></div></div>
      </form>
    </div>
  </div>
  <div id="codeModal" class="hidden fixed inset-0 bg-black/70 z-50 flex items-center justify-center p-3">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-2xl w-full max-w-sm overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between"><h3 id="codeModalTitle" class="text-sm font-bold text-white">新增假別代碼</h3><button onclick="closeModal('codeModal')" class="text-gray-400 hover:text-white text-xl leading-none">&times;</button></div>
      <form id="codeForm" class="p-4 space-y-3">
        <input type="hidden" id="editCodeKey" />
        <div class="grid grid-cols-2 gap-2.5"><div><label class="block text-xs font-bold text-gray-300 mb-1">簡短顯示</label><input type="text" id="cLabel" required maxlength="4" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-sm text-white" /></div><div><label class="block text-xs font-bold text-gray-300 mb-1">統計類別</label><select id="cCategory" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-sm text-white"><option value="leave">休/例假</option><option value="comfort">慰/補假</option><option value="duty_stay">留守</option><option value="duty_guard">值星/衛哨</option><option value="other_leave">受訓/公假</option><option value="incamp">在營</option></select></div></div>
        <div class="grid grid-cols-2 gap-2.5"><div><label class="block text-xs font-bold text-gray-300 mb-1">背景色</label><input type="color" id="cBg" value="#a78bfa" class="w-full h-9 bg-[#121212] border border-[#3a3a3a] rounded-lg p-0.5" /></div><div><label class="block text-xs font-bold text-gray-300 mb-1">文字色</label><input type="color" id="cText" value="#1e1b4b" class="w-full h-9 bg-[#121212] border border-[#3a3a3a] rounded-lg p-0.5" /></div></div>
        <label class="flex items-center gap-2 text-xs text-gray-300"><input type="checkbox" id="cIsComfort" class="rounded bg-[#121212]" />平日排定時計入「年已休慰 +1」</label>
        <div class="flex items-center justify-between pt-2 border-t border-[#2d2d2d]"><button type="button" id="deleteCodeBtn" class="hidden px-3 py-1.5 rounded-lg text-rose-400 text-xs font-bold">刪除</button><div class="flex gap-2 ml-auto"><button type="button" onclick="closeModal('codeModal')" class="px-3.5 py-1.5 rounded-lg border border-[#3a3a3a] text-gray-300 text-xs">取消</button><button type="submit" class="px-4 py-1.5 rounded-lg bg-purple-600 text-white text-xs font-bold">儲存</button></div></div>
      </form>
    </div>
  </div>
  <div id="holidayModal" class="hidden fixed inset-0 bg-black/70 z-50 flex items-center justify-center p-3">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-2xl w-full max-w-sm overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between"><div><h3 class="text-sm font-bold text-amber-400">🎉 當月國定假日設定</h3><p id="holidaySubtitle" class="text-[11px] text-gray-400"></p></div><button onclick="closeModal('holidayModal')" class="text-gray-400 hover:text-white text-xl leading-none">&times;</button></div>
      <div class="p-4 space-y-3"><div id="holidayGrid" class="grid grid-cols-7 gap-1.5"></div><label class="flex items-center gap-2 text-xs text-gray-300 pt-2 border-t border-[#2d2d2d]"><input type="checkbox" id="holidayAutoFill" checked class="rounded bg-[#121212]" />儲存時自動設為全單位「休.例假」</label></div>
      <div class="px-4 py-3 bg-[#151515] border-t border-[#2d2d2d] flex justify-end gap-2"><button onclick="closeModal('holidayModal')" class="px-3.5 py-1.5 rounded-lg border border-[#3a3a3a] text-gray-300 text-xs">取消</button><button id="saveHolidaysBtn" type="button" class="px-4 py-1.5 rounded-lg bg-amber-500 text-black text-xs font-bold">儲存設定</button></div>
    </div>
  </div>
  <div id="rankStyleModal" class="hidden fixed inset-0 bg-black/75 z-50 flex items-center justify-center p-3">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-2xl w-full max-w-md overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between">
        <div>
          <h3 class="text-sm font-bold text-amber-300">自訂階級底色與字體顏色</h3>
          <p class="text-[11px] text-gray-400">修改後會同步至人員總覽、排假表與雲端</p>
        </div>
        <button onclick="closeModal('rankStyleModal')" class="text-gray-400 hover:text-white text-2xl leading-none">&times;</button>
      </div>
      <div class="px-4 pt-3 flex gap-2">
        <input id="newRankStyleNameInput" type="text" placeholder="新增階級名稱（如：少校）" class="flex-1 bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-xs text-white" />
        <button id="addRankStyleBtn" type="button" class="px-3 py-1.5 rounded-lg bg-[#2d2d2d] hover:bg-[#3a3a3a] text-xs font-bold text-emerald-300">+ 新增</button>
      </div>
      <div id="rankStyleList" class="p-4 space-y-2.5 max-h-[58vh] overflow-y-auto sheet-scroll"></div>
      <div class="px-4 py-3 bg-[#151515] border-t border-[#2d2d2d] flex justify-between gap-2">
        <button id="resetRankStylesBtn" type="button" class="px-3 py-1.5 rounded-lg bg-[#2d2d2d] text-gray-300 text-xs font-bold">還原預設</button>
        <div class="flex gap-2">
          <button onclick="closeModal('rankStyleModal')" class="px-3.5 py-1.5 rounded-lg border border-[#3a3a3a] text-gray-300 text-xs">關閉</button>
          <button id="saveRankStylesBtn" type="button" class="px-4 py-1.5 rounded-lg bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-bold">儲存並同步</button>
        </div>
      </div>
    </div>
  </div>
  <div id="editAccessProfileModal" class="hidden fixed inset-0 bg-black/75 z-50 flex items-center justify-center p-3">
    <div class="bg-[#1e1e1e] border border-[#3a3a3a] rounded-2xl w-full max-w-sm overflow-hidden shadow-2xl">
      <div class="px-4 py-3 border-b border-[#2d2d2d] flex items-center justify-between">
        <div>
          <h3 class="text-sm font-bold text-violet-300">編輯帳號階級與姓名</h3>
          <p id="editAccessUidHint" class="text-[10px] text-gray-400 break-all"></p>
        </div>
        <button onclick="closeModal('editAccessProfileModal')" class="text-gray-400 hover:text-white text-2xl leading-none">&times;</button>
      </div>
      <form id="editAccessProfileForm" class="p-4 space-y-3">
        <input type="hidden" id="editAccessUid" />
        <div class="grid grid-cols-2 gap-2.5">
          <div>
            <label class="block text-xs font-bold text-gray-300 mb-1">級職</label>
            <input id="editAccessRank" type="text" required placeholder="如：上士、中尉" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-sm text-white" />
          </div>
          <div>
            <label class="block text-xs font-bold text-gray-300 mb-1">姓名</label>
            <input id="editAccessName" type="text" required placeholder="如：王大明" class="w-full bg-[#121212] border border-[#3a3a3a] rounded-lg px-2.5 py-1.5 text-sm text-white" />
          </div>
        </div>
        <div class="flex justify-end gap-2 pt-2 border-t border-[#2d2d2d]">
          <button type="button" onclick="closeModal('editAccessProfileModal')" class="px-3.5 py-1.5 rounded-lg border border-[#3a3a3a] text-gray-300 text-xs">取消</button>
          <button type="submit" class="px-4 py-1.5 rounded-lg bg-violet-600 hover:bg-violet-500 text-white text-xs font-bold">儲存</button>
        </div>
      </form>
    </div>
  </div>
  <div id="toastContainer" class="fixed bottom-14 right-3 z-50 flex flex-col gap-1.5 pointer-events-none"></div>

  <script type="module">
    import { initializeApp } from 'https://www.gstatic.com/firebasejs/11.6.1/firebase-app.js';
    import {
      getAuth, GoogleAuthProvider, EmailAuthProvider,
      signInWithPopup, signInWithEmailAndPassword, createUserWithEmailAndPassword,
      linkWithPopup, linkWithCredential, signOut, onAuthStateChanged
    } from 'https://www.gstatic.com/firebasejs/11.6.1/firebase-auth.js';
    import { getFirestore, doc, getDoc, setDoc, deleteDoc, collection, getDocs, onSnapshot, serverTimestamp } from 'https://www.gstatic.com/firebasejs/11.6.1/firebase-firestore.js';

    const firebaseConfig = {
      apiKey: "AIzaSyBSytbe1mRaavE5_-dEPslM3Ui4Z7KVL4E",
      authDomain: "b1c-3adef.firebaseapp.com",
      projectId: "b1c-3adef",
      storageBucket: "b1c-3adef.firebasestorage.app",
      messagingSenderId: "823107475848",
      appId: "1:823107475848:web:6e7b2422a81ca98eb1823d",
      measurementId: "G-HNX7ETQRJZ"
    };

    const SUPER_ADMIN_UID = 'e9uvSCzRQmSTuVyLh72BAtd0Zqb2';
    const VIRTUAL_DOMAIN = '5b1c.local';
    const CACHE_PREFIX = 'roc_army_5b1c_sheet_v2_';
    const WEEKDAYS = ['日', '一', '二', '三', '四', '五', '六'];
    const DOC_LEAVE_PATH = ['schedules', '5b1c_leave'];
    const DOC_DUTY_PATH = ['schedules', '5b1c_duty'];
    const DOC_LEGACY_PATH = ['schedules', '5b1c_main'];
    const SHIFTS = ['2402','0204','0406','0608','0810','1012','1214','1416','1618','1820','2022','2224'];
    const STANDBY_RANKS = ['第一兵','第二兵','第三兵','第四兵','第五兵','第六兵','第七兵','第八兵','第九兵','第十兵','第十一兵'];

    const DEFAULT_RANK_STYLES = {
      '士官長': { bg: '#334155', text: '#f1f5f9' },
      '上士':   { bg: '#15803d', text: '#f0fdf4' },
      '中士':   { bg: '#ca8a04', text: '#fefce8' },
      '下士':   { bg: '#16a34a', text: '#052e16' },
    };
    const DEFAULT_CODES = [
      { id: 'rest', label: '休.例假', bg: '#b39ddb', text: '#1a102b', category: 'leave', isComfort: false },
      { id: 'comfort', label: '慰勞', bg: '#38bdf8', text: '#082f49', category: 'comfort', isComfort: true },
      { id: 'comp', label: '補假', bg: '#2dd4bf', text: '#042f2e', category: 'comfort', isComfort: false },
      { id: 'train', label: '受訓', bg: '#fb923c', text: '#431407', category: 'other_leave', isComfort: false },
      { id: 'stay', label: '留守', bg: '#86efac', text: '#052e16', category: 'duty_stay', isComfort: false },
      { id: 'guard', label: '值星官', bg: '#ef4444', text: '#ffffff', category: 'duty_guard', isComfort: false },
      { id: 'duty_sgt', label: '值星班', bg: '#f59e0b', text: '#451a03', category: 'duty_guard', isComfort: false },
    ];
    const DEFAULT_DUTY_BLOCKS = [
      { id: 'course', type: 'text', title: '課表 / 教官 / 備註' },
      { id: 'cars', type: 'cars', title: '車長 / 駕駛', periods: ['車號 301','車號 302','車號 305'] },
      { id: 'standby', type: 'standby', title: '待命班（上午 / 下午）' },
      { id: 'shifts', type: 'shifts', title: '哨表' },
      { id: 'ice', type: 'slots', title: '打冰', periods: ['單日'], count: 1 },
      { id: 'water', type: 'slots', title: '水', periods: ['單日'], count: 1 },
      { id: 'log', type: 'slots', title: '簿冊', periods: ['單日'], count: 1 },
      { id: 'mon', type: 'slots', title: '警監', periods: ['單日'], count: 1 },
      { id: 'cam', type: 'slots', title: '相機', periods: ['單日'], count: 1 },
      { id: 'pwd', type: 'slots', title: '口令', periods: ['單日'], count: 1 },
      { id: 'up', type: 'slots', title: '升旗 (0540/0610)', periods: ['單日'], count: 3 },
      { id: 'down', type: 'slots', title: '降旗 (1710/1650)', periods: ['單日'], count: 3 },
      { id: 'meal', type: 'slots', title: '打飯班', periods: ['早','中','晚'], count: 3 }
    ];

    function normalizeUsername(raw) { return String(raw || '').trim().toLowerCase().replace(/[^a-z0-9._-]/g, ''); }
    function usernameToVirtualEmail(raw) { const u = normalizeUsername(raw); return u ? `${u}@${VIRTUAL_DOMAIN}` : ''; }
    function extractUsernameFromEmail(email) {
      const e = String(email || '').trim().toLowerCase();
      return e.endsWith(`@${VIRTUAL_DOMAIN}`) ? e.slice(0, -(VIRTUAL_DOMAIN.length + 1)) : '';
    }
    function cleanEnumValue(v) { return String(v || '').trim().replace(/^["']+|["']+$/g, '').toLowerCase(); }
    function isSuperAdminUser(user) { return !!(user && user.uid === SUPER_ADMIN_UID); }
    function isHexColor(v) { return /^#[0-9a-fA-F]{6}$/.test(String(v || '')); }
    function fmtTime(ts) {
      if (!ts) return '';
      const d = new Date(ts);
      return `${String(d.getHours()).padStart(2,'0')}:${String(d.getMinutes()).padStart(2,'0')}:${String(d.getSeconds()).padStart(2,'0')}`;
    }

    function normalizeDutyBlocks(blocks) {
      const list = Array.isArray(blocks) && blocks.length ? blocks.slice() : JSON.parse(JSON.stringify(DEFAULT_DUTY_BLOCKS));
      let hasShifts = false;
      const normalized = list.map(b => {
        if (b && (b.type === 'shifts' || b.id === 'shifts')) { hasShifts = true; return { ...b, id: 'shifts', type: 'shifts', title: '哨表' }; }
        if (b && (b.type === 'text_table' || b.type === 'select_table')) {
          return { ...b, rows: Array.isArray(b.rows) && b.rows.length ? b.rows : SHIFTS.slice(), cols: Array.isArray(b.cols) && b.cols.length ? b.cols : ['欄位1', '欄位2'] };
        }
        return b;
      });
      if (!hasShifts) normalized.splice(Math.min(3, normalized.length), 0, { id: 'shifts', type: 'shifts', title: '哨表' });
      return normalized;
    }

    function getRankColor(rank) {
      const custom = state.rankStyles?.[rank];
      if (custom && isHexColor(custom.bg) && isHexColor(custom.text)) return custom;
      if (['上尉', '中尉', '少尉', '少校', '中校'].some(r => rank.includes(r))) return { bg: '#b91c1c', text: '#fef2f2' };
      if (rank.includes('士官長')) return { bg: '#334155', text: '#f1f5f9' };
      if (rank.includes('上士')) return { bg: '#15803d', text: '#f0fdf4' };
      if (rank.includes('中士')) return { bg: '#ca8a04', text: '#fefce8' };
      if (rank.includes('下士')) return { bg: '#16a34a', text: '#052e16' };
      return { bg: '#ea580c', text: '#fff7ed' };
    }

    function createDemoState() {
      const soldiers = [
        { id: 'p01', rank: '上尉', name: '王大中', entitled: 10, prevOwed: 0, annualComfort: 14, histComfort: 0 },
        { id: 'p02', rank: '少尉', name: '劉致瑋', entitled: 10, prevOwed: 1, annualComfort: 7, histComfort: 0 },
        { id: 'p03', rank: '中尉', name: '李俊豪', entitled: 10, prevOwed: 0, annualComfort: 14, histComfort: 0 },
        { id: 'p04', rank: '士官長', name: '賴柏宇', entitled: 10, prevOwed: 0, annualComfort: 21, histComfort: 0 },
        { id: 'p05', rank: '士官長', name: '張大中', entitled: 10, prevOwed: 2, annualComfort: 21, histComfort: 0 },
        { id: 'p06', rank: '士官長', name: '李世昌', entitled: 10, prevOwed: 0, annualComfort: 21, histComfort: 0 },
        { id: 'p07', rank: '上士', name: '黃偉銘', entitled: 10, prevOwed: 0, annualComfort: 14, histComfort: 0 },
        { id: 'p08', rank: '上士', name: '林俊凱', entitled: 10, prevOwed: 1, annualComfort: 14, histComfort: 0 },
        { id: 'p09', rank: '上士', name: '劉育愷', entitled: 10, prevOwed: 0, annualComfort: 14, histComfort: 0 },
        { id: 'p10', rank: '中士', name: '楊文豪', entitled: 10, prevOwed: 0, annualComfort: 14, histComfort: 0 },
        { id: 'p11', rank: '中士', name: '黃譯民', entitled: 10, prevOwed: 0, annualComfort: 14, histComfort: 0 },
        { id: 'p12', rank: '中士', name: '彭展坤', entitled: 10, prevOwed: 2, annualComfort: 14, histComfort: 0 },
        { id: 'p13', rank: '中士', name: '陳右得', entitled: 10, prevOwed: 0, annualComfort: 14, histComfort: 0 },
        { id: 'p14', rank: '下士', name: '余忠霖', entitled: 10, prevOwed: 0, annualComfort: 7, histComfort: 0 },
        { id: 'p15', rank: '下士', name: '陳書行', entitled: 10, prevOwed: 1, annualComfort: 7, histComfort: 0 },
        { id: 'p16', rank: '下士', name: '劉銘浩', entitled: 10, prevOwed: 0, annualComfort: 7, histComfort: 0 },
        { id: 'p17', rank: '上兵', name: '蔡承恩', entitled: 10, prevOwed: 0, annualComfort: 7, histComfort: 0 },
        { id: 'p18', rank: '上兵', name: '許哲銘', entitled: 10, prevOwed: 0, annualComfort: 0, histComfort: 0 },
        { id: 'p19', rank: '一兵', name: '鄭宇翔', entitled: 10, prevOwed: 1, annualComfort: 0, histComfort: 0 },
        { id: 'p20', rank: '二兵', name: '江秉杰', entitled: 10, prevOwed: 0, annualComfort: 0, histComfort: 0 },
      ];
      const dec = {};
      soldiers.forEach((s, i) => {
        const row = {};
        for (let d = 1; d <= 31; d++) {
          const wd = new Date(2026, 11, d).getDay();
          if (wd === 0 || wd === 6) row[d] = ((i + Math.floor(d / 7)) % 5 === 0) ? 'stay' : ((i + Math.floor(d / 7)) % 7 === 0) ? 'guard' : 'rest';
          else if ((i + d) % 19 === 0) row[d] = 'comfort';
          else if ((i + d) % 23 === 0) row[d] = 'train';
          else if ((i * 2 + d) % 29 === 0) row[d] = 'comp';
          else if ((i + d) % 11 === 0) row[d] = 'guard';
          else if (d % 4 === 0 && i % 3 === 0) row[d] = 'stay';
        }
        dec[s.id] = row;
      });
      return {
        currentMonth: '2026-12', mode: 'view', singleMode: false, activeTab: 'schedule', activeBrush: 'rest',
        codes: JSON.parse(JSON.stringify(DEFAULT_CODES)),
        rankStyles: JSON.parse(JSON.stringify(DEFAULT_RANK_STYLES)),
        comfortAdjustments: {},
        comfortYearBaselines: {},
        soldiers,
        holidays: { '2026-12': [25] }, adjustments: {}, records: { '2026-12': dec },
        dutyDay: 20, dutyBlocks: JSON.parse(JSON.stringify(DEFAULT_DUTY_BLOCKS)),
        dutyRecords: { '2026-12': { 20: { texts: { course: '0800-1000 戰術課 教官：王大中' }, cars: {}, shifts: {}, slots: {}, standby: {}, textTables: {}, selectTables: {} } } },
        leaveRev: 0,
        dutyRev: 0,
        lastSyncAt: 0,
        updatedAt: 0
      };
    }

    let state = createDemoState(), hasLocalCache = false, isPointerDown = false;
    let isApplyingLeave = false, isApplyingDuty = false;
    const pushing = { leave: false, duty: false };
    const dirty = { leave: false, duty: false };
    const debounceTimers = { leave: null, duty: null };
    let retryTimer = null, unsubLeave = null, unsubDuty = null;
    let currentUser = null, currentAccessDoc = null, accountRole = 'none', sessionRole = 'none';
    let authMode = 'login', showDutyPoolPanel = true;
    let openBlockColPanels = new Set();
    let dutyShiftMode = 'idle', dutyManualShift = '1012', dutyClockTimer = null, lastAutoShiftStamp = '';
    let authConfigPasswords = { viewer: 'view1234', duty: 'duty1234', admin: 'admin1234' };
    let db = null, auth = null, leaveDocRef = null, dutyDocRef = null, legacyDocRef = null, authConfigDocRef = null;

    try {
      const app = initializeApp(firebaseConfig);
      auth = getAuth(app); db = getFirestore(app);
      leaveDocRef = doc(db, DOC_LEAVE_PATH[0], DOC_LEAVE_PATH[1]);
      dutyDocRef = doc(db, DOC_DUTY_PATH[0], DOC_DUTY_PATH[1]);
      legacyDocRef = doc(db, DOC_LEGACY_PATH[0], DOC_LEGACY_PATH[1]);
      authConfigDocRef = doc(db, 'schedules', 'auth_config');
    } catch (err) { console.error(err); setSyncStatus('error', '設定錯誤'); }

    const isAdmin = () => isSuperAdminUser(currentUser) || (sessionRole === 'admin' && accountRole === 'admin');
    const isDutyOnly = () => sessionRole === 'duty' && (accountRole === 'duty' || accountRole === 'admin');
    const canEditSchedule = () => isAdmin() && state.mode === 'admin';
    const canEditDuty = () => (isAdmin() || isDutyOnly()) && state.mode !== 'view';

    function adminGuard(msg = '僅管理員可執行此操作') {
      if (!isAdmin()) { showToast(msg, true); return false; }
      return true;
    }
    function applyResponsiveTableScale() {
      const wrap = document.getElementById('gridScrollContainer'), table = document.getElementById('scheduleTable');
      if (!wrap || !table) return;
      table.style.zoom = String(Math.max(0.78, Math.min(1, Number((wrap.clientWidth / 760).toFixed(2)))));
    }
    function setSyncStatus(status, label) {
      const dot = document.getElementById('syncDot'), text = document.getElementById('syncText');
      if (!dot || !text) return;
      const suffix = state.lastSyncAt ? ` · ${fmtTime(state.lastSyncAt)}` : '';
      text.textContent = label + suffix;
      dot.className = 'w-2 h-2 rounded-full ' + (status === 'live' ? 'bg-emerald-400 animate-pulse' : status === 'syncing' ? 'bg-amber-400 animate-ping' : status === 'offline' ? 'bg-sky-400' : 'bg-rose-500');
    }
    function applyRolePermissions() {
      const admin = isAdmin();
      document.querySelectorAll('.admin-only').forEach(el => el.classList.toggle('hidden', !admin));
      document.querySelectorAll('.duty-up').forEach(el => el.classList.toggle('hidden', !(admin || isDutyOnly())));
      if (!admin && ['roster','codes','export'].includes(state.activeTab)) state.activeTab = 'schedule';
      if (isDutyOnly() && state.mode === 'admin') state.mode = 'duty';
      if (sessionRole === 'viewer' || accountRole === 'viewer') state.mode = 'view';
      renderModeUI(); renderTabs();
    }

    function getCacheKey() { return `${CACHE_PREFIX}${currentUser?.uid || 'guest'}`; }
    function loadLocalState() {
      try {
        const raw = localStorage.getItem(getCacheKey());
        if (raw) {
          const parsed = JSON.parse(raw);
          if (parsed && Array.isArray(parsed.soldiers) && Array.isArray(parsed.codes)) {
            hasLocalCache = true;
            state = {
              ...createDemoState(), ...parsed,
              records: parsed.records || {}, holidays: parsed.holidays || {}, adjustments: parsed.adjustments || {},
              comfortAdjustments: parsed.comfortAdjustments || {}, comfortYearBaselines: parsed.comfortYearBaselines || {},
              dutyBlocks: normalizeDutyBlocks(parsed.dutyBlocks), dutyRecords: parsed.dutyRecords || {},
              leaveRev: Number(parsed.leaveRev) || 0, dutyRev: Number(parsed.dutyRev) || 0
            };
            return;
          }
        }
      } catch {}
      hasLocalCache = false; state = createDemoState();
    }
    function saveLocalState() {
      try { localStorage.setItem(getCacheKey(), JSON.stringify(state)); hasLocalCache = true; } catch {}
    }

    function buildLeavePayload() {
      return {
        currentMonth: state.currentMonth || '2026-12',
        activeBrush: state.activeBrush || 'rest',
        codes: Array.isArray(state.codes) ? state.codes : DEFAULT_CODES,
        rankStyles: state.rankStyles && typeof state.rankStyles === 'object' ? state.rankStyles : {},
        soldiers: Array.isArray(state.soldiers) ? state.soldiers : [],
        holidays: state.holidays || {},
        adjustments: state.adjustments || {},
        comfortAdjustments: state.comfortAdjustments || {},
        comfortYearBaselines: state.comfortYearBaselines || {},
        records: state.records || {},
        rev: Number(state.leaveRev) || 0,
        updatedAt: Date.now()
      };
    }
    function buildDutyPayload() {
      return {
        currentMonth: state.currentMonth || '2026-12',
        dutyBlocks: normalizeDutyBlocks(state.dutyBlocks),
        dutyRecords: state.dutyRecords || {},
        rev: Number(state.dutyRev) || 0,
        updatedAt: Date.now()
      };
    }

    async function pushScopeNow(scope, showMsg = false) {
      if (scope === 'leave' && !adminGuard('僅管理員可修改排假預劃表')) return false;
      if (scope === 'duty' && !(isAdmin() || isDutyOnly())) { if (showMsg) showToast('僅值星或管理員可修改勤務課表', true); return false; }
      if (!db || !currentUser) return false;
      if (pushing[scope]) { dirty[scope] = true; return false; }
      pushing[scope] = true;
      setSyncStatus('syncing', scope === 'duty' ? '同步哨表中' : '同步休假表中');
      try {
        if (scope === 'leave') {
          state.leaveRev = (Number(state.leaveRev) || 0) + 1;
          const payload = buildLeavePayload();
          state.updatedAt = payload.updatedAt;
          saveLocalState();
          await setDoc(leaveDocRef, { ...payload, serverUpdatedAt: serverTimestamp(), updatedBy: currentUser.uid }, { merge: true });
        } else {
          state.dutyRev = (Number(state.dutyRev) || 0) + 1;
          const payload = buildDutyPayload();
          state.updatedAt = payload.updatedAt;
          saveLocalState();
          await setDoc(dutyDocRef, { ...payload, serverUpdatedAt: serverTimestamp(), updatedBy: currentUser.uid }, { merge: true });
        }
        dirty[scope] = false;
        state.lastSyncAt = Date.now();
        saveLocalState();
        document.getElementById('cloudUploadBanner')?.classList.add('hidden');
        setSyncStatus('live', '已連線即時同步');
        if (showMsg) showToast(scope === 'leave' ? '休假表已同步至雲端' : '勤務課表已同步至雲端');
        return true;
      } catch (err) {
        console.error(err);
        dirty[scope] = true;
        setSyncStatus('error', '待重試同步');
        if (showMsg) showToast('雲端寫入失敗，已排入重試佇列', true);
        return false;
      } finally {
        pushing[scope] = false;
        if (dirty[scope]) {
          dirty[scope] = false;
          scheduleCloudPush(scope, 400);
        }
      }
    }

    function scheduleCloudPush(scope = 'duty', delayMs = 350) {
      saveLocalState();
      if ((scope === 'leave' && isApplyingLeave) || (scope === 'duty' && isApplyingDuty)) return;
      dirty[scope] = true;
      setSyncStatus('syncing', '準備同步');
      if (debounceTimers[scope]) clearTimeout(debounceTimers[scope]);
      debounceTimers[scope] = setTimeout(() => {
        debounceTimers[scope] = null;
        pushScopeNow(scope, false);
      }, delayMs);
    }

    function applyRemoteLeave(data) {
      if (!data || !Array.isArray(data.soldiers)) return;
      const incomingRev = Number(data.rev) || 0;
      if (!dirty.leave && incomingRev < (Number(state.leaveRev) || 0) && data.updatedAt && data.updatedAt <= state.updatedAt) return;
      isApplyingLeave = true;
      state = {
        ...state,
        currentMonth: data.currentMonth || state.currentMonth,
        activeBrush: data.activeBrush || state.activeBrush,
        codes: Array.isArray(data.codes) && data.codes.length ? data.codes : state.codes,
        soldiers: data.soldiers,
        holidays: data.holidays || {},
        rankStyles: data.rankStyles && typeof data.rankStyles === 'object' ? data.rankStyles : (state.rankStyles || DEFAULT_RANK_STYLES),
        adjustments: data.adjustments || {},
        comfortAdjustments: data.comfortAdjustments || {},
        comfortYearBaselines: data.comfortYearBaselines || {},
        records: data.records || {},
        leaveRev: Math.max(Number(state.leaveRev) || 0, incomingRev),
        lastSyncAt: Date.now(),
        updatedAt: Math.max(Number(state.updatedAt) || 0, Number(data.updatedAt) || 0)
      };
      saveLocalState();
      renderAll();
      setTimeout(() => { isApplyingLeave = false; }, 60);
    }

    function applyRemoteDuty(data) {
      if (!data) return;
      const incomingRev = Number(data.rev) || 0;
      if (!dirty.duty && incomingRev < (Number(state.dutyRev) || 0) && data.updatedAt && data.updatedAt <= state.updatedAt) return;
      isApplyingDuty = true;
      state = {
        ...state,
        dutyBlocks: normalizeDutyBlocks(data.dutyBlocks || state.dutyBlocks),
        dutyRecords: data.dutyRecords || state.dutyRecords || {},
        dutyRev: Math.max(Number(state.dutyRev) || 0, incomingRev),
        lastSyncAt: Date.now(),
        updatedAt: Math.max(Number(state.updatedAt) || 0, Number(data.updatedAt) || 0)
      };
      saveLocalState();
      renderAll();
      setTimeout(() => { isApplyingDuty = false; }, 60);
    }

    async function pullFromCloudOnce(showMsg = false) {
      if (!leaveDocRef || !dutyDocRef || !currentUser) return;
      setSyncStatus('syncing', '拉取中');
      try {
        const [lSnap, dSnap] = await Promise.all([getDoc(leaveDocRef), getDoc(dutyDocRef)]);
        let foundAny = false;
        if (lSnap.exists()) { applyRemoteLeave(lSnap.data()); foundAny = true; }
        if (dSnap.exists()) { applyRemoteDuty(dSnap.data()); foundAny = true; }
        if (!foundAny && legacyDocRef) {
          const leg = await getDoc(legacyDocRef);
          if (leg.exists()) {
            const ld = leg.data();
            applyRemoteLeave(ld);
            applyRemoteDuty(ld);
            foundAny = true;
            if (isAdmin()) {
              await Promise.all([
                setDoc(leaveDocRef, { ...buildLeavePayload(), serverUpdatedAt: serverTimestamp(), migratedFrom: '5b1c_main' }, { merge: true }),
                setDoc(dutyDocRef, { ...buildDutyPayload(), serverUpdatedAt: serverTimestamp(), migratedFrom: '5b1c_main' }, { merge: true })
              ]);
            }
          }
        }
        if (!foundAny && hasLocalCache && isAdmin()) {
          document.getElementById('cloudUploadBanner')?.classList.remove('hidden');
        }
        state.lastSyncAt = Date.now();
        saveLocalState();
        setSyncStatus('live', '已連線即時同步');
        if (showMsg) showToast('已從雲端重新同步');
      } catch { setSyncStatus('offline', '權限不足或離線'); }
    }

    function startRealtimeListeners() {
      stopRealtimeListeners();
      if (!leaveDocRef || !dutyDocRef || !currentUser) return;
      setSyncStatus('syncing', '連線中');
      let leaveReady = false, dutyReady = false;

      unsubLeave = onSnapshot(leaveDocRef, (snap) => {
        leaveReady = true;
        if (snap.exists()) {
          const d = snap.data();
          if (!isPointerDown && !pushing.leave && !dirty.leave) applyRemoteLeave(d);
          state.lastSyncAt = Date.now();
          setSyncStatus('live', '已連線即時同步');
        } else if (leaveReady && dutyReady && hasLocalCache && isAdmin()) {
          document.getElementById('cloudUploadBanner')?.classList.remove('hidden');
        }
      }, () => setSyncStatus('offline', '權限不足或離線'));

      unsubDuty = onSnapshot(dutyDocRef, (snap) => {
        dutyReady = true;
        if (snap.exists()) {
          const d = snap.data();
          if (!pushing.duty && !dirty.duty) applyRemoteDuty(d);
          state.lastSyncAt = Date.now();
          setSyncStatus('live', '已連線即時同步');
        } else if (leaveReady && dutyReady && hasLocalCache && isAdmin()) {
          document.getElementById('cloudUploadBanner')?.classList.remove('hidden');
        }
      }, () => setSyncStatus('offline', '權限不足或離線'));

      retryTimer = setInterval(() => {
        if (!currentUser || sessionRole === 'none') return;
        if (dirty.leave && !pushing.leave && isAdmin()) pushScopeNow('leave', false);
        if (dirty.duty && !pushing.duty && (isAdmin() || isDutyOnly())) pushScopeNow('duty', false);
      }, 8000);
    }

    function stopRealtimeListeners() {
      if (unsubLeave) { unsubLeave(); unsubLeave = null; }
      if (unsubDuty) { unsubDuty(); unsubDuty = null; }
      if (debounceTimers.leave) { clearTimeout(debounceTimers.leave); debounceTimers.leave = null; }
      if (debounceTimers.duty) { clearTimeout(debounceTimers.duty); debounceTimers.duty = null; }
      if (retryTimer) { clearInterval(retryTimer); retryTimer = null; }
      if (dutyClockTimer) { clearInterval(dutyClockTimer); dutyClockTimer = null; }
    }

    async function flushPendingNow() {
      if (!currentUser || sessionRole === 'none') return;
      saveLocalState();
      if (dirty.leave && isAdmin()) await pushScopeNow('leave', false);
      if (dirty.duty && (isAdmin() || isDutyOnly())) await pushScopeNow('duty', false);
    }

    async function loadAuthConfig() {
      if (!authConfigDocRef) return;
      try {
        const snap = await getDoc(authConfigDocRef);
        if (snap.exists()) {
          const d = snap.data();
          authConfigPasswords = { viewer: d.viewerPassword || 'view1234', duty: d.dutyPassword || 'duty1234', admin: d.adminPassword || 'admin1234' };
        }
      } catch {}
    }

    function setAuthError(msg = '') {
      const el = document.getElementById('authErrorHint'); if (!el) return;
      if (!msg) { el.classList.add('hidden'); el.textContent = ''; return; }
      el.textContent = msg; el.classList.remove('hidden');
    }
    function switchAuthMode(mode) {
      authMode = mode === 'register' ? 'register' : 'login';
      const isReg = authMode === 'register';
      document.getElementById('authTabLoginBtn').className = `py-1.5 rounded-lg text-xs font-bold ${!isReg ? 'bg-emerald-600 text-white' : 'text-gray-400 hover:text-white'}`;
      document.getElementById('authTabRegisterBtn').className = `py-1.5 rounded-lg text-xs font-bold ${isReg ? 'bg-emerald-600 text-white' : 'text-gray-400 hover:text-white'}`;
      document.getElementById('authRegisterFields').classList.toggle('hidden', !isReg);
      document.getElementById('authCredSubmitBtn').textContent = isReg ? '送出註冊並等待審核' : '登入系統';
      setAuthError('');
    }
    function showAuthStep(step, msg = '') {
      document.getElementById('authGate').classList.remove('hidden');
      document.getElementById('authStepLogin').classList.toggle('hidden', step !== 'login');
      document.getElementById('authStepPending').classList.toggle('hidden', step !== 'pending');
      document.getElementById('authStepRole').classList.toggle('hidden', step !== 'role');
      if (msg) document.getElementById('authSubtitle').textContent = msg;
    }
    function getProviderSummary(user) {
      const providers = (user?.providerData || []).map(p => p.providerId);
      return { hasPassword: providers.includes('password'), hasGoogle: providers.includes('google.com'), providers };
    }
    function syncPreRoleSetupUI(user) {
      const prov = getProviderSummary(user);
      const docData = currentAccessDoc || {};
      document.getElementById('preRoleRankInput').value = docData.rank || '';
      document.getElementById('preRoleNameInput').value = docData.name || user?.displayName || '';
      document.getElementById('preRoleUsernameInput').value = docData.username || extractUsernameFromEmail(user?.email || '') || '';
      document.getElementById('preRolePasswordInput').value = '';
      document.getElementById('preRoleCredFields').classList.toggle('hidden', prov.hasPassword);
      document.getElementById('preRoleSetupBody').classList.remove('hidden');
    }
    document.getElementById('togglePreRoleSetupBtn').onclick = () => document.getElementById('preRoleSetupBody').classList.toggle('hidden');
    document.getElementById('savePreRoleSetupBtn').onclick = async () => {
      if (!currentUser) return;
      const rank = document.getElementById('preRoleRankInput').value.trim();
      const name = document.getElementById('preRoleNameInput').value.trim();
      const username = normalizeUsername(document.getElementById('preRoleUsernameInput').value);
      const pwd = document.getElementById('preRolePasswordInput').value;
      const prov = getProviderSummary(currentUser);
      try {
        if (!prov.hasPassword && (username || pwd)) {
          if (!username || username.length < 3) return showToast('自訂帳號至少 3 個英數字', true);
          if (!pwd || pwd.length < 6) return showToast('密碼至少 6 碼', true);
          const cred = EmailAuthProvider.credential(usernameToVirtualEmail(username), pwd);
          const res = await linkWithCredential(currentUser, cred);
          currentUser = res.user;
        }
        const patch = { rank, name, providers: getProviderSummary(currentUser).providers, updatedAt: serverTimestamp() };
        if (username) patch.username = username;
        await setDoc(doc(db, 'access_requests', currentUser.uid), patch, { merge: true });
        currentAccessDoc = { ...(currentAccessDoc || {}), ...patch };
        const profileLabel = `${currentAccessDoc.rank || '未填級職'} ${currentAccessDoc.name || currentUser.displayName || '未填姓名'}${currentAccessDoc.username ? `（帳號：${currentAccessDoc.username}）` : ''}`;
        document.getElementById('approvedEmailText').textContent = `${currentAccessDoc.username || currentUser.email || currentUser.uid} (${accountRole})`;
        document.getElementById('approvedProfileText').textContent = `級職姓名：${profileLabel}`;
        syncPreRoleSetupUI(currentUser);
        showToast('已儲存級職姓名與帳號密碼');
      } catch (err) {
        const code = err?.code || '';
        if (code === 'auth/email-already-in-use' || code === 'auth/credential-already-in-use') showToast('此自訂帳號已被其他帳號使用', true);
        else showToast(`儲存失敗（${code || 'unknown'}）`, true);
      }
    };

    async function checkAccessAndGate(user) {
      currentUser = user;
      stopRealtimeListeners();
      if (!user) {
        currentAccessDoc = null; accountRole = 'none'; sessionRole = 'none';
        showAuthStep('login', '請先登入或註冊帳號，經站長審核後輸入通行碼');
        return;
      }
      const reqRef = doc(db, 'access_requests', user.uid);
      const prov = getProviderSummary(user);
      const username = extractUsernameFromEmail(user.email || '');
      try {
        const snap = await getDoc(reqRef);
        if (isSuperAdminUser(user)) {
          currentAccessDoc = snap.exists() ? { id: snap.id, ...snap.data() } : { uid: user.uid, role: 'admin', status: 'approved', name: user.displayName || '最高管理員' };
          accountRole = 'admin';
          await loadAuthConfig();
          const profileLabel = `${currentAccessDoc.rank ? currentAccessDoc.rank + ' ' : ''}${currentAccessDoc.name || user.displayName || '最高管理員'}`;
          document.getElementById('approvedEmailText').textContent = `${currentAccessDoc.username || user.email || user.uid} (super admin)`;
          document.getElementById('approvedProfileText').textContent = `級職姓名：${profileLabel}`;
          syncPreRoleSetupUI(user);
          document.getElementById('rolePasswordInput').value = '';
          showAuthStep('role', '最高管理員已通過審核，請輸入通行碼');
          return;
        }
        const pendingRank = (document.getElementById('authRankInput')?.value || '').trim();
        const pendingName = (document.getElementById('authNameInput')?.value || '').trim();
        const pendingUsername = normalizeUsername(document.getElementById('authUsernameInput')?.value || '') || username;
        if (!snap.exists()) {
          const docPayload = { uid: user.uid, email: user.email || '', username: pendingUsername || '', rank: pendingRank || '', name: pendingName || user.displayName || '', providers: prov.providers, status: 'pending', role: 'viewer', createdAt: serverTimestamp() };
          await setDoc(reqRef, docPayload);
          currentAccessDoc = docPayload;
        } else {
          currentAccessDoc = { id: snap.id, ...snap.data() };
          const patch = { providers: prov.providers };
          if (pendingRank && !currentAccessDoc.rank) patch.rank = pendingRank;
          if (pendingName && !currentAccessDoc.name) patch.name = pendingName;
          if (pendingUsername && !currentAccessDoc.username) patch.username = pendingUsername;
          if (user.email && currentAccessDoc.email !== user.email) patch.email = user.email;
          await setDoc(reqRef, patch, { merge: true });
          currentAccessDoc = { ...currentAccessDoc, ...patch };
        }
        const statusClean = cleanEnumValue(currentAccessDoc.status);
        const roleClean = cleanEnumValue(currentAccessDoc.role);
        const profileLabel = `${currentAccessDoc.rank || '未填級職'} ${currentAccessDoc.name || user.displayName || '未填姓名'}${currentAccessDoc.username ? `（帳號：${currentAccessDoc.username}）` : ''}`;
        if (statusClean !== 'approved') {
          document.getElementById('pendingProfileText').textContent = `資料：${profileLabel}`;
          document.getElementById('pendingUidText').textContent = `UID: ${user.uid}`;
          document.getElementById('pendingStatusText').textContent = `目前狀態：${currentAccessDoc.status || 'pending'}`;
          showAuthStep('pending', '尚未通過站長同意');
          return;
        }
        accountRole = roleClean === 'admin' ? 'admin' : roleClean === 'duty' ? 'duty' : 'viewer';
        await loadAuthConfig();
        document.getElementById('approvedEmailText').textContent = `${currentAccessDoc.username || user.email || user.uid} (${accountRole})`;
        document.getElementById('approvedProfileText').textContent = `級職姓名：${profileLabel}`;
        syncPreRoleSetupUI(user);
        document.getElementById('rolePasswordInput').value = '';
        showAuthStep('role', '請輸入對應身分通行碼');
      } catch (err) {
        console.error(err);
        const code = err?.code || err?.message || 'unknown';
        document.getElementById('pendingProfileText').textContent = `UID: ${user.uid}`;
        document.getElementById('pendingUidText').textContent = `錯誤代碼：${code}`;
        document.getElementById('pendingStatusText').textContent = '請截圖此錯誤代碼以便排查';
        showAuthStep('pending', `審核檢查失敗（${code}）`);
      }
    }

    let draftRankStyles = {};
    function renderRankStyleList() {
      const ranks = [...new Set([...Object.keys(DEFAULT_RANK_STYLES), ...Object.keys(draftRankStyles), ...state.soldiers.map(s => (s.rank || '').trim()).filter(Boolean)])];
      const list = document.getElementById('rankStyleList');
      list.innerHTML = ranks.map(rk => {
        const cur = draftRankStyles[rk] || getRankColor(rk);
        return `<div class="bg-[#121212] border border-[#2d2d2d] rounded-xl p-2.5 flex items-center justify-between gap-2"><span class="px-3 py-1 rounded-lg text-xs font-bold min-w-[76px] text-center" data-preview="${escapeHtml(rk)}" style="background:${cur.bg};color:${cur.text};">${escapeHtml(rk)}</span><div class="flex items-center gap-2 text-[11px] text-gray-300"><label class="flex items-center gap-1">底色<input type="color" data-rk="${escapeHtml(rk)}" data-field="bg" value="${cur.bg}" class="rank-color-inp w-8 h-7 bg-transparent cursor-pointer" /></label><label class="flex items-center gap-1">字色<input type="color" data-rk="${escapeHtml(rk)}" data-field="text" value="${cur.text}" class="rank-color-inp w-8 h-7 bg-transparent cursor-pointer" /></label></div></div>`;
      }).join('');
      list.querySelectorAll('.rank-color-inp').forEach(inp => {
        inp.oninput = () => {
          const rk = inp.dataset.rk, field = inp.dataset.field;
          draftRankStyles[rk] = { ...(draftRankStyles[rk] || getRankColor(rk)), [field]: inp.value };
          const preview = list.querySelector(`[data-preview="${CSS.escape(rk)}"]`);
          if (preview) { preview.style.backgroundColor = draftRankStyles[rk].bg; preview.style.color = draftRankStyles[rk].text; }
        };
      });
    }
    document.getElementById('openRankStyleBtn').onclick = () => {
      if (!adminGuard('僅管理員可自訂階級配色')) return;
      draftRankStyles = JSON.parse(JSON.stringify(state.rankStyles || DEFAULT_RANK_STYLES));
      document.getElementById('newRankStyleNameInput').value = '';
      renderRankStyleList(); openModal('rankStyleModal');
    };
    document.getElementById('addRankStyleBtn').onclick = () => {
      if (!adminGuard()) return;
      const inp = document.getElementById('newRankStyleNameInput'), rk = inp.value.trim();
      if (!rk) return showToast('請輸入階級名稱', true);
      if (!draftRankStyles[rk]) draftRankStyles[rk] = { ...getRankColor(rk) };
      inp.value = ''; renderRankStyleList();
    };
    document.getElementById('resetRankStylesBtn').onclick = () => { if (!adminGuard()) return; draftRankStyles = JSON.parse(JSON.stringify(DEFAULT_RANK_STYLES)); renderRankStyleList(); };
    document.getElementById('saveRankStylesBtn').onclick = () => { if (!adminGuard()) return; state.rankStyles = JSON.parse(JSON.stringify(draftRankStyles)); scheduleCloudPush('leave'); closeModal('rankStyleModal'); renderAll(); showToast('已更新階級底色與字體顏色'); };

    function getMonthMeta(ym) {
      const [y, m] = ym.split('-').map(Number), daysInMonth = new Date(y, m, 0).getDate(), hSet = new Set((state.holidays?.[ym]) || []), days = [];
      for (let d = 1; d <= daysInMonth; d++) { const wd = new Date(y, m - 1, d).getDay(); days.push({ day: d, weekday: WEEKDAYS[wd], isWeekend: wd === 0 || wd === 6, isHoliday: hSet.has(d) }); }
      return { year: y, month: m, rocYear: y - 1911, daysInMonth, days };
    }
    function getCodeObj(id) {
      if (!id) return null; const c = state.codes.find(x => x.id === id); if (c) return c;
      if (id.startsWith('custom:')) { const [label, bgRaw] = id.slice(7).split('|'); const bg = isHexColor(bgRaw) ? bgRaw : '#64748b'; const lum = (0.299*parseInt(bg.slice(1,3),16)+0.587*parseInt(bg.slice(3,5),16)+0.114*parseInt(bg.slice(5,7),16))/255; return { id, label, bg, text: lum > 0.55 ? '#0f172a' : '#f8fafc', category: 'other_leave', isComfort: false }; }
      return null;
    }
    function getMonthDelta(s, ym) {
      const meta = getMonthMeta(ym), rec = state.records?.[ym]?.[s.id] || {};
      let holidayDutyPlus = 0, weekdayCompMinus = 0, comfortMonth = 0;
      meta.days.forEach(d => { const c = getCodeObj(rec[d.day] || ''); if (!c) return; const off = d.isWeekend || d.isHoliday; if (off && ['guard','duty_sgt','stay'].includes(c.id)) holidayDutyPlus++; if (!off && c.id === 'comp') weekdayCompMinus++; if (c.isComfort || c.category === 'comfort') comfortMonth++; });
      return { holidayDutyPlus, weekdayCompMinus, comfortMonth, adj: typeof state.adjustments?.[ym]?.[s.id] === 'number' ? state.adjustments[ym][s.id] : 0 };
    }
    function calcSoldierStats(s, targetYm = state.currentMonth, depth = 0) {
      const [y, m] = targetYm.split('-').map(Number), prevDt = new Date(y, m - 2, 1), prevYm = `${prevDt.getFullYear()}-${String(prevDt.getMonth() + 1).padStart(2, '0')}`;
      let prevOwed = Number(s.prevOwed) || 0; if (depth < 24 && state.records?.[prevYm]) prevOwed = calcSoldierStats(s, prevYm, depth + 1).owed;
      const delta = getMonthDelta(s, targetYm), owed = prevOwed + delta.holidayDutyPlus - delta.weekdayCompMinus + delta.adj;
      const yr = targetYm.slice(0, 4), yrPrefix = `${yr}-`;
      let yrComfort = 0;
      Object.keys(state.records || {}).forEach(k => { if (k.startsWith(yrPrefix)) yrComfort += getMonthDelta(s, k).comfortMonth; });
      const comfortUsedAdj = typeof state.comfortAdjustments?.[yr]?.used?.[s.id] === 'number' ? state.comfortAdjustments[yr].used[s.id] : 0;
      const comfortRemainAdj = typeof state.comfortAdjustments?.[yr]?.remain?.[s.id] === 'number' ? state.comfortAdjustments[yr].remain[s.id] : 0;
      const hasYearBaseline = Object.prototype.hasOwnProperty.call(state.comfortYearBaselines?.[yr] || {}, s.id);
      const yrBaseline = hasYearBaseline ? (Number(state.comfortYearBaselines[yr][s.id]) || 0) : (Number(s.histComfort) || 0);
      const yrComfortUsed = yrBaseline + yrComfort + comfortUsedAdj;
      const yrComfortRemain = (Number(s.annualComfort) || 0) - yrComfortUsed + comfortRemainAdj;
      return { prevOwed, adj: delta.adj, owed, yrComfortUsed, comfortUsedAdj, comfortRemainAdj, yrComfortRemain };
    }

    document.getElementById('resetYearComfortBtn').onclick = () => {
      if (!adminGuard('僅管理員可執行年度慰勞假歸零')) return;
      const yr = state.currentMonth.slice(0, 4);
      if (!confirm(`確定要備份並歸零 ${yr} 年的「年已慰／年未慰」調整與起始基準嗎？`)) return;
      const a = document.createElement('a');
      a.href = URL.createObjectURL(new Blob([JSON.stringify({ ...buildLeavePayload(), ...buildDutyPayload() }, null, 2)], { type: 'application/json' }));
      a.download = `特戰第五大隊第一中隊_${yr}年度結算備份.json`;
      a.click();
      state.comfortAdjustments[yr] = { used: {}, remain: {} };
      state.comfortYearBaselines[yr] = {};
      state.soldiers.forEach(s => { state.comfortYearBaselines[yr][s.id] = 0; s.histComfort = 0; });
      scheduleCloudPush('leave'); renderAll(); showToast(`已備份並歸零 ${yr} 年慰勞假`);
    };

    const getMonthRec = () => {
      if (!state.records[state.currentMonth]) { state.records[state.currentMonth] = {}; const meta = getMonthMeta(state.currentMonth); state.soldiers.forEach(s => { const row = {}; meta.days.forEach(d => { if (d.isWeekend || d.isHoliday) row[d.day] = 'rest'; }); state.records[state.currentMonth][s.id] = row; }); }
      return state.records[state.currentMonth];
    };
    const getCell = (sid, day) => getMonthRec()[sid]?.[day] || '';
    const setCell = (sid, day, codeId) => { if (!isAdmin()) return; const r = getMonthRec(); if (!r[sid]) r[sid] = {}; if (!codeId) delete r[sid][day]; else r[sid][day] = codeId; };
    function getDutyDayObj(day) {
      state.dutyRecords[state.currentMonth] = state.dutyRecords[state.currentMonth] || {};
      const r = state.dutyRecords[state.currentMonth][day] || {};
      r.texts = r.texts || {}; r.cars = r.cars || {}; r.shifts = r.shifts || {};
      r.slots = r.slots || {}; r.standby = r.standby || {}; r.textTables = r.textTables || {}; r.selectTables = r.selectTables || {};
      return state.dutyRecords[state.currentMonth][day] = r;
    }
    function showToast(msg, isError = false) { const c = document.getElementById('toastContainer'), el = document.createElement('div'); el.className = `toast-item px-3.5 py-2 rounded-xl text-xs font-bold shadow-lg border ${isError ? 'bg-red-900 border-red-600 text-red-100' : 'bg-[#262626] border-emerald-600/70 text-emerald-200'}`; el.textContent = msg; c.appendChild(el); setTimeout(() => { el.style.opacity = '0'; setTimeout(() => el.remove(), 220); }, 2200); }
    const escapeHtml = (str) => String(str).replace(/[&<>"']/g, s => ({ '&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;' }[s]));
    window.openModal = (id) => document.getElementById(id).classList.remove('hidden');
    window.closeModal = (id) => document.getElementById(id).classList.add('hidden');

    function renderModeUI() {
      const admin = isAdmin(), dutyOnly = isDutyOnly();
      const bV = document.getElementById('btnViewMode'), bD = document.getElementById('btnDutyMode'), bA = document.getElementById('btnAdminMode');
      const off = 'px-2 py-0.5 rounded-md text-[11px] font-bold transition text-gray-400 hover:text-white';
      bV.className = off; bD.className = off; bA.className = off;
      bD.classList.toggle('hidden', !(admin || dutyOnly)); bA.classList.toggle('hidden', !admin);
      const container = document.getElementById('gridScrollContainer');
      if (admin && state.mode === 'admin') { bA.className = 'px-2 py-0.5 rounded-md text-[11px] font-bold transition bg-emerald-600 text-white shadow'; container.classList.remove('view-mode'); container.classList.add('brush-mode'); }
      else if ((admin || dutyOnly) && state.mode === 'duty') { bD.className = 'px-2 py-0.5 rounded-md text-[11px] font-bold transition bg-sky-600 text-white shadow'; container.classList.add('view-mode'); container.classList.remove('brush-mode'); }
      else { bV.className = 'px-2 py-0.5 rounded-md text-[11px] font-bold transition bg-[#2d2d2d] text-white shadow'; container.classList.add('view-mode'); container.classList.remove('brush-mode'); }
      document.getElementById('brushBar').classList.toggle('hidden', !(canEditSchedule() && state.activeTab === 'schedule'));
      const singleBtn = document.getElementById('btnSingleToggle');
      if (singleBtn) singleBtn.className = state.singleMode ? 'shrink-0 px-2.5 py-1 rounded-full bg-amber-400 text-black text-xs font-bold' : 'shrink-0 px-2.5 py-1 rounded-full bg-sky-700 text-white text-xs font-bold';
    }
    function renderTabs() {
      const admin = isAdmin();
      ['schedule','duty','roster','codes','export'].forEach(t => {
        const el = document.getElementById(`tab-${t}`), tabBtn = document.querySelector(`.sheet-tab[data-tab="${t}"]`);
        if (['roster','codes','export'].includes(t) && !admin) { el.classList.add('hidden'); tabBtn.classList.add('hidden'); return; }
        tabBtn.classList.remove('hidden'); el.classList.toggle('hidden', state.activeTab !== t);
        tabBtn.className = state.activeTab === t ? 'sheet-tab h-full px-4 text-xs font-bold whitespace-nowrap border-r border-[#2d2d2d] flex items-center bg-[#2d2d2d] text-emerald-400 border-t-2 border-t-emerald-500' : 'sheet-tab h-full px-4 text-xs font-medium whitespace-nowrap border-r border-[#2d2d2d] flex items-center text-gray-400 hover:text-white';
      });
      document.getElementById('brushBar').classList.toggle('hidden', !(canEditSchedule() && state.activeTab === 'schedule'));
    }
    function renderBrushPalette() {
      const wrap = document.getElementById('brushPalette'); wrap.innerHTML = '';
      state.codes.forEach(c => {
        const btn = document.createElement('button'); btn.type = 'button';
        btn.className = `px-2.5 py-1 rounded-full text-xs font-bold shrink-0 transition border ${!state.singleMode && state.activeBrush === c.id ? 'ring-2 ring-white scale-105 border-white shadow' : 'border-transparent opacity-85'}`;
        btn.style.backgroundColor = c.bg; btn.style.color = c.text; btn.textContent = c.label;
        btn.onclick = () => { if (!adminGuard()) return; state.singleMode = false; state.activeBrush = c.id; scheduleCloudPush('leave'); renderModeUI(); renderBrushPalette(); };
        wrap.appendChild(btn);
      });
      const clearBtn = document.createElement('button'); clearBtn.type = 'button';
      clearBtn.className = `px-2.5 py-1 rounded-full text-xs font-bold shrink-0 transition border ${!state.singleMode && state.activeBrush === '' ? 'bg-gray-200 text-black ring-2 ring-white border-white' : 'bg-[#2d2d2d] text-gray-300 border-[#444]'}`;
      clearBtn.textContent = '清除(在營)'; clearBtn.onclick = () => { if (!adminGuard()) return; state.singleMode = false; state.activeBrush = ''; scheduleCloudPush('leave'); renderModeUI(); renderBrushPalette(); };
      wrap.appendChild(clearBtn);
    }

    function renderGrid(meta) {
      const canPaint = canEditSchedule();
      const thead = document.getElementById('scheduleHead'), tbody = document.getElementById('scheduleBody'), tfoot = document.getElementById('scheduleFoot');
      let h = `<tr><th class="sticky-corner px-1.5 py-1.5 text-center text-[11px] text-gray-300 font-bold" style="width:94px;min-width:94px;max-width:94px;"><div class="text-[10px] text-gray-500">日期</div><div>階級姓名</div></th>`;
      meta.days.forEach(d => { const cls = d.isHoliday ? 'text-amber-300 bg-[#3a2a10]' : d.isWeekend ? 'text-rose-400 bg-[#2a1717]' : 'text-gray-200 bg-[#1e1e1e]'; h += `<th class="sticky-top ${cls} text-center py-1" style="width:46px;min-width:46px;"><div class="text-[11px] font-bold leading-tight">${d.day}</div><div class="text-[9px] opacity-90 leading-tight">${d.isHoliday ? '國' : d.weekday}</div></th>`; });
      thead.innerHTML = h + '</tr>';
      const dailyInCamp = Array(meta.daysInMonth + 1).fill(0), dailyLeave = Array(meta.daysInMonth + 1).fill(0), dailyTrain = Array(meta.daysInMonth + 1).fill(0);
      tbody.innerHTML = state.soldiers.map(s => {
        const rc = getRankColor(s.rank);
        let row = `<tr><td class="sticky-left px-1.5 text-[11px] font-bold whitespace-nowrap overflow-hidden text-ellipsis cursor-pointer" style="width:94px;min-width:94px;max-width:94px;height:26px;background:${rc.bg};color:${rc.text};" onclick="window.onNameClick('${escapeHtml(s.id)}')">${escapeHtml(s.rank)}${escapeHtml(s.name)}</td>`;
        meta.days.forEach(d => {
          const c = getCodeObj(getCell(s.id, d.day));
          if (!c || ['incamp','duty_stay','duty_guard'].includes(c.category)) dailyInCamp[d.day]++; else if (['leave','comfort'].includes(c.category)) dailyLeave[d.day]++; else if (c.id === 'train') dailyTrain[d.day]++;
          const pillHtml = c ? `<div class="pill" style="background:${c.bg};color:${c.text};">${escapeHtml(c.label)}</div>` : `<div class="pill text-[10px] text-gray-600/60">·</div>`;
          row += `<td class="${d.isHoliday ? 'bg-[#1f1a0f]' : d.isWeekend ? 'bg-[#171212]' : 'bg-[#121212]'}"><div class="cell-box" data-sid="${escapeHtml(s.id)}" data-day="${d.day}">${pillHtml}</div></td>`;
        });
        return row + '</tr>';
      }).join('');
      if (canPaint) {
        tbody.querySelectorAll('.cell-box').forEach(box => {
          box.addEventListener('pointerdown', () => { if (!state.singleMode) { isPointerDown = true; setCell(box.dataset.sid, Number(box.dataset.day), state.activeBrush); scheduleCloudPush('leave'); renderAll(); } });
          box.addEventListener('pointerenter', () => { if (!state.singleMode && isPointerDown) { setCell(box.dataset.sid, Number(box.dataset.day), state.activeBrush); scheduleCloudPush('leave'); renderAll(); } });
          box.addEventListener('click', () => { if (state.singleMode) openSingleCellModal(box.dataset.sid, Number(box.dataset.day)); });
        });
      }
      const makeFoot = (label, arr) => `<tr><td class="summary-label">${label}</td>` + meta.days.map(d => `<td class="summary-cell">${arr[d.day]}</td>`).join('') + '</tr>';
      tfoot.innerHTML = makeFoot('在營人數', dailyInCamp) + makeFoot('休假人數', dailyLeave) + makeFoot('受訓人數', dailyTrain);
      applyResponsiveTableScale();
    }

    function getBlockColumnDetections(b, dayObj) {
      if (b.type === 'standby') return [];
      const findByName = (txt) => (!txt || typeof txt !== 'string') ? [] : state.soldiers.filter(s => s.name && txt.includes(s.name)).map(s => s.id);
      const uniq = (arr) => [...new Set(arr.filter(Boolean))];
      if (b.type === 'text') return [{ key: 'main', label: b.title, ids: uniq(findByName(dayObj.texts[b.id] || '')) }];
      if (b.type === 'cars') { const cRec = dayObj.cars[b.id] || {}; return (b.periods || []).map((p, idx) => { const r = cRec[p] || {}; return { key: `row_${idx}`, label: p, ids: uniq([r.c, r.d]) }; }); }
      if (b.type === 'shifts') { const shRec = dayObj.shifts[b.id] || {}; return SHIFTS.map((s, idx) => { const r = shRec[s] || {}; return { key: `row_${idx}`, label: s, ids: uniq([r.o, r.l]) }; }); }
      if (b.type === 'text_table') { const tRec = dayObj.textTables[b.id] || {}, cols = b.cols || ['欄位1']; return (b.rows || []).map((rk, idx) => { const rObj = tRec[rk] || {}, ids = []; cols.forEach((_, ci) => ids.push(...findByName(rObj['c' + ci] || ''))); return { key: `row_${idx}`, label: rk, ids: uniq(ids) }; }); }
      if (b.type === 'select_table') { const sRec = dayObj.selectTables[b.id] || {}, cols = b.cols || ['欄位1']; return (b.rows || []).map((rk, idx) => { const rObj = sRec[rk] || {}, ids = []; cols.forEach((_, ci) => { if (rObj['c' + ci]) ids.push(rObj['c' + ci]); }); return { key: `row_${idx}`, label: rk, ids: uniq(ids) }; }); }
      if (b.type === 'slots') { const slRec = dayObj.slots[b.id] || {}; return (b.periods || ['單日']).map((p, idx) => { const ids = []; for (let k = 0; k < (b.count || 1); k++) { const v = slRec[`${p}__${k}`]; if (v) ids.push(v); } return { key: `row_${idx}`, label: p === '單日' ? b.title : p, ids: uniq(ids) }; }); }
      return [];
    }
    function getShiftIndexByHour(hour) { return Math.floor(((hour % 24) + 24) % 24 / 2); }
    function getLocalHandoverState(now = new Date()) {
      const hour = now.getHours(), minute = now.getMinutes(), curIdx = getShiftIndexByHour(hour), nextIdx = (curIdx + 1) % SHIFTS.length;
      const curShift = SHIFTS[curIdx], nextShift = SHIFTS[nextIdx];
      if (minute >= 40 && minute < 50) return { phase: 'handovering', phaseLabel: `交接中（${curShift} → ${nextShift}）`, primaryShift: curShift, secondaryShift: nextShift, minute };
      if (minute >= 50) return { phase: 'completed', phaseLabel: `交接完畢（現為 ${nextShift}）`, primaryShift: nextShift, secondaryShift: null, minute };
      return { phase: 'normal', phaseLabel: `正常執勤（${curShift}）`, primaryShift: curShift, secondaryShift: null, minute };
    }
    function renderBeaconBadge(clockState) {
      if (dutyShiftMode === 'idle') return `<span class="handover-beacon" style="background:rgba(113,113,122,0.18);border-color:rgba(161,161,170,0.45);color:#d4d4d8;"><span class="beacon-bulb" style="background:#71717a;box-shadow:none;animation:none;"></span><span>閒置（未啟用燈號）</span></span>`;
      if (dutyShiftMode === 'manual') return `<span class="handover-beacon beacon-completed"><span class="beacon-bulb"></span><span>手動鎖定：${escapeHtml(dutyManualShift)}</span></span>`;
      const cls = clockState.phase === 'handovering' ? 'beacon-handovering' : clockState.phase === 'completed' ? 'beacon-completed' : 'beacon-normal';
      return `<span class="handover-beacon ${cls}"><span class="beacon-bulb"></span><span>${escapeHtml(clockState.phaseLabel)}</span></span>`;
    }
    function computeDutyAndIdlePool(dayObj, inCampPpl) {
      const activeMap = new Map(), handoverSet = new Set();
      const addActive = (sid, tag) => { if (!sid) return; if (!activeMap.has(sid)) activeMap.set(sid, new Set()); activeMap.get(sid).add(tag); };
      const clockState = getLocalHandoverState(new Date());
      let litCount = 0;
      state.dutyBlocks.forEach(b => {
        if (b.type === 'shifts' || b.id === 'shifts') return;
        getBlockColumnDetections(b, dayObj).forEach(row => {
          const panelKey = `${b.id}::${row.key}`;
          if (!openBlockColPanels.has(panelKey)) return;
          litCount++;
          row.ids.forEach(sid => addActive(sid, `${b.title}·${row.label}`));
        });
      });
      const shiftBlock = state.dutyBlocks.find(b => b.type === 'shifts' || b.id === 'shifts'), shRec = shiftBlock ? (dayObj.shifts[shiftBlock.id] || {}) : {};
      let targetShifts = [];
      if (dutyShiftMode === 'idle') targetShifts = [];
      else if (dutyShiftMode === 'manual') targetShifts = [{ shift: dutyManualShift, roleTag: '手動哨段' }];
      else if (clockState.phase === 'handovering') {
        targetShifts = [{ shift: clockState.primaryShift, roleTag: '交接中·原哨' }, { shift: clockState.secondaryShift, roleTag: '交接中·接哨' }];
        const nextRec = shRec[clockState.secondaryShift] || {}; [nextRec.o, nextRec.l].filter(Boolean).forEach(id => handoverSet.add(id));
      } else targetShifts = [{ shift: clockState.primaryShift, roleTag: '哨表執勤' }];
      if (targetShifts.length > 0) litCount += targetShifts.length;
      targetShifts.forEach(({ shift, roleTag }) => { const r = shRec[shift] || {}; [r.o, r.l].filter(Boolean).forEach(sid => addActive(sid, `哨表 ${shift}（${roleTag}）`)); });
      return { activeList: state.soldiers.filter(s => activeMap.has(s.id)).map(s => ({ soldier: s, tags: Array.from(activeMap.get(s.id)), isHandover: handoverSet.has(s.id) })), idleList: inCampPpl.filter(s => !activeMap.has(s.id)), clockState, litCount };
    }
    function startDutyShiftClock() {
      if (dutyClockTimer) clearInterval(dutyClockTimer);
      const tick = () => {
        if (dutyShiftMode !== 'auto') return;
        const now = new Date(), st = getLocalHandoverState(now), stamp = `${now.getFullYear()}-${now.getMonth()+1}-${now.getDate()}_${st.primaryShift}_${st.phase}`;
        if (stamp !== lastAutoShiftStamp) { lastAutoShiftStamp = stamp; if (state.activeTab === 'duty' && currentUser && sessionRole !== 'none') renderDutyTab(getMonthMeta(state.currentMonth)); }
      };
      tick(); dutyClockTimer = setInterval(tick, 15000);
    }
    const canControlDutyBeacon = () => isAdmin() || isDutyOnly();
    window.setDutyShiftMode = (mode) => {
      if (!canControlDutyBeacon()) return showToast('檢視者僅供唯讀，無法控制燈號', true);
      dutyShiftMode = mode === 'manual' ? 'manual' : (mode === 'auto' ? 'auto' : 'idle');
      if (dutyShiftMode === 'auto') lastAutoShiftStamp = '';
      renderDutyTab(getMonthMeta(state.currentMonth));
    };
    window.setDutyManualShift = (shift) => {
      if (!canControlDutyBeacon()) return showToast('檢視者僅供唯讀，無法控制燈號', true);
      dutyShiftMode = 'manual'; dutyManualShift = shift;
      renderDutyTab(getMonthMeta(state.currentMonth));
    };
    function isInCampOnDay(sid, day) { const c = getCodeObj(getCell(sid, day)); return !c || ['incamp','duty_stay','duty_guard'].includes(c.category); }
    function dutyPersonLabel(sid, day) { const s = state.soldiers.find(x => x.id === sid); if (!s) return ''; const c = getCodeObj(getCell(sid, day)); return `${s.rank} ${s.name}${c && !['incamp','duty_stay','duty_guard'].includes(c.category) ? `(${c.label})` : ''}`; }
    function dutyOpts(day, ppl, sel) { return `<option value="">-- 未排 --</option>` + ppl.map(p => `<option value="${escapeHtml(p.id)}" ${p.id === sel ? 'selected' : ''}>${escapeHtml(dutyPersonLabel(p.id, day))}</option>`).join(''); }

    function renderDutyTab(meta) {
      const day = Math.min(meta.daysInMonth, Math.max(1, Number(state.dutyDay) || 20)); state.dutyDay = day;
      const inCampPpl = state.soldiers.filter(s => isInCampOnDay(s.id, day));
      document.getElementById('dutyDaySummary').textContent = `在營 ${inCampPpl.length}/${state.soldiers.length}`;
      const daySel = document.getElementById('dutyDaySelect');
      daySel.innerHTML = meta.days.map(d => `<option value="${d.day}" ${d.day === day ? 'selected' : ''}>${meta.month}/${d.day} (${d.weekday})</option>`).join('');
      const q = (document.getElementById('dutySearchInput').value || '').trim(), showAll = document.getElementById('dutyShowAllCb').checked;
      const ppl = showAll ? state.soldiers : inCampPpl, dayObj = getDutyDayObj(day), hits = [], editable = canEditDuty();
      state.dutyBlocks = normalizeDutyBlocks(state.dutyBlocks);
      const poolEl = document.getElementById('dutyPoolPanel'), poolBtn = document.getElementById('dutyTogglePoolBtn');
      if (poolBtn) poolBtn.className = `px-2 py-1 rounded-lg text-xs font-bold transition ${showDutyPoolPanel ? 'bg-emerald-600 text-white' : 'bg-[#2a2a2a] text-emerald-300'}`;
      if (poolEl) {
        poolEl.classList.toggle('hidden', !showDutyPoolPanel);
        if (showDutyPoolPanel) {
          const { activeList, idleList, clockState, litCount } = computeDutyAndIdlePool(dayObj, inCampPpl);
          const handoverCount = activeList.filter(x => x.isHandover).length;
          poolEl.innerHTML = `
            <div class="flex flex-wrap items-center justify-between gap-2 bg-[#121212] border border-[#2d2d2d] rounded-lg px-2.5 py-1.5 text-[11px]">
              <div class="flex items-center gap-2 flex-wrap">${renderBeaconBadge(clockState)}<span class="text-gray-500">本機 ${String(clockState.minute).padStart(2,'0')} 分（40交接 / 50完畢）</span></div>
              <div class="flex items-center gap-1.5">
                <button type="button" ${canControlDutyBeacon()?'':'disabled'} onclick="window.setDutyShiftMode('idle')" class="px-2 py-0.5 rounded font-bold disabled:opacity-40 ${dutyShiftMode==='idle'?'bg-zinc-500 text-white':'bg-[#252525] text-gray-300'}">閒置</button>
                <button type="button" ${canControlDutyBeacon()?'':'disabled'} onclick="window.setDutyShiftMode('auto')" class="px-2 py-0.5 rounded font-bold disabled:opacity-40 ${dutyShiftMode==='auto'?'bg-emerald-600 text-white ring-1 ring-emerald-300':'bg-[#252525] text-gray-300'}">綠燈值勤</button>
                <select ${canControlDutyBeacon()?'':'disabled'} onchange="window.setDutyManualShift(this.value)" class="bg-[#1e1e1e] border border-[#3a3a3a] rounded px-1.5 py-0.5 text-white disabled:opacity-40">${SHIFTS.map(s => `<option value="${s}" ${dutyShiftMode==='manual'&&dutyManualShift===s?'selected':''}>手動 ${s}</option>`).join('')}</select>
              </div>
            </div>
            <div class="flex items-center justify-between flex-wrap gap-1 border-b border-emerald-800/50 pb-1.5"><div class="text-xs font-bold text-emerald-300">人員動態整合（未亮燈＝閒置；亮燈時段＝執勤中，不含待命班）</div><div class="text-[11px] text-gray-300">亮燈時段 <span class="font-bold text-amber-300">${litCount}</span> ｜ 執勤中 <span class="font-bold text-sky-300">${activeList.length}</span> 人${handoverCount ? `（交接 <span class="font-bold text-amber-300">${handoverCount}</span>）` : ''} ｜ 閒置 <span class="font-bold text-emerald-300">${idleList.length}</span> 人</div></div>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-2.5 text-xs">
              <div class="bg-[#121212] border border-sky-900/60 rounded-lg p-2"><div class="text-[11px] font-bold text-sky-300 mb-1.5">執勤中 / 交接中 (${activeList.length})</div>${activeList.length ? `<div class="flex flex-wrap gap-1.5">${activeList.map(({ soldier, tags, isHandover }) => `<span class="px-2 py-0.5 rounded border text-[11px] ${isHandover ? 'bg-amber-950/80 border-amber-500/70 text-amber-100' : 'bg-sky-950/90 border-sky-700/60 text-sky-100'}" title="${escapeHtml(tags.join('、'))}"><b>${escapeHtml(soldier.rank)}${escapeHtml(soldier.name)}</b> <span class="opacity-80">(${escapeHtml(tags.join(' / '))})</span></span>`).join('')}</div>` : `<div class="text-[11px] text-gray-500">目前尚無執勤指派</div>`}</div>
              <div class="bg-[#121212] border border-emerald-900/60 rounded-lg p-2"><div class="text-[11px] font-bold text-emerald-300 mb-1.5">閒置人員 (${idleList.length})</div>${idleList.length ? `<div class="flex flex-wrap gap-1.5">${idleList.map(s => `<span class="px-2 py-0.5 rounded bg-emerald-950/70 border border-emerald-700/50 text-emerald-200 text-[11px]">${escapeHtml(s.rank)} ${escapeHtml(s.name)}</span>`).join('')}</div>` : `<div class="text-[11px] text-gray-500">在營人員皆已排定勤務</div>`}</div>
            </div>`;
        }
      }
      const drawerBody = document.getElementById('dutyDrawerBody');
      drawerBody.innerHTML = state.dutyBlocks.map((b, i) => {
        const isShiftBlock = b.type === 'shifts' || b.id === 'shifts';
        let body = '';
        if (b.type === 'text') {
          const v = dayObj.texts[b.id] || '', m = q && v.includes(q); if (m) hits.push(b.title);
          body = `<div class="flex flex-wrap gap-1 mb-1.5">` + ppl.map(p => `<button type="button" ${editable?'':'disabled'} data-ins-block="${escapeHtml(b.id)}" data-ins-name="${escapeHtml(p.name)}" class="duty-ins-btn px-1.5 py-0.5 rounded bg-[#2a2a2a] text-[11px] disabled:opacity-30">${escapeHtml(p.name)}</button>`).join('') + `</div><textarea id="duty_ta_${escapeHtml(b.id)}" ${editable?'':'disabled'} rows="2" data-block-id="${escapeHtml(b.id)}" class="duty-text-area w-full bg-[#121212] border ${m?'duty-hit':''} border-[#3a3a3a] rounded-lg p-2 text-xs text-white">${escapeHtml(v)}</textarea>`;
        } else if (b.type === 'text_table') {
          const rows = b.rows || SHIFTS.slice(), cols = b.cols || ['欄位1', '欄位2'], tRec = dayObj.textTables[b.id] || {};
          body = `<div class="flex items-center justify-between gap-2 mb-1.5 flex-wrap"><span class="text-[11px] text-gray-400">列標籤、欄位標題與內容皆可自由修改</span><div class="flex gap-1.5"><button type="button" ${editable?'':'disabled'} onclick="window.dutyAddTextCol('${escapeHtml(b.id)}')" class="px-2 py-0.5 rounded bg-[#2a2a2a] hover:bg-[#3a3a3a] text-cyan-300 text-[11px] font-bold disabled:opacity-30">+ 欄</button><button type="button" ${editable?'':'disabled'} onclick="window.dutyAddTextRow('${escapeHtml(b.id)}')" class="px-2 py-0.5 rounded bg-[#2a2a2a] hover:bg-[#3a3a3a] text-cyan-300 text-[11px] font-bold disabled:opacity-30">+ 列</button></div></div>`
            + `<table class="w-full text-xs min-w-[460px]"><thead><tr class="text-gray-400 border-b border-[#2d2d2d]"><th class="py-1 pr-1 text-left w-28">列標籤</th>`
            + cols.map((col, ci) => `<th class="py-1 pr-1 text-left"><div class="flex items-center gap-1"><input ${editable?'':'disabled'} value="${escapeHtml(col)}" onchange="window.dutyRenameTextCol('${escapeHtml(b.id)}',${ci},this.value)" class="w-full bg-[#121212] border border-[#3a3a3a] rounded px-2 py-0.5 text-xs font-bold text-cyan-300"/><button type="button" ${editable&&cols.length>1?'':'disabled'} onclick="window.dutyDelTextCol('${escapeHtml(b.id)}',${ci})" class="px-1 rounded bg-rose-950 text-rose-300 disabled:opacity-30 text-[10px]">×</button></div></th>`).join('')
            + `<th class="w-10 text-center">刪</th></tr></thead><tbody>`
            + rows.map((rk, ri) => {
              const rObj = tRec[rk] || {};
              return `<tr class="border-b border-[#242424]"><td class="py-1 pr-1"><input ${editable?'':'disabled'} value="${escapeHtml(rk)}" onchange="window.dutyRenameTextRow('${escapeHtml(b.id)}',${ri},this.value)" class="w-full bg-[#121212] border border-[#3a3a3a] rounded px-2 py-1 text-xs font-mono text-emerald-300"/></td>`
                + cols.map((col, ci) => {
                  const val = rObj[`c${ci}`] || '', m = q && val.includes(q);
                  if (m) hits.push(`${b.title} ${rk} ${col}`);
                  return `<td class="py-1 pr-1"><input ${editable?'':'disabled'} value="${escapeHtml(val)}" placeholder="輸入文字..." data-block-id="${escapeHtml(b.id)}" data-row-key="${escapeHtml(rk)}" data-col-idx="${ci}" class="duty-text-cell w-full bg-[#121212] border ${m?'duty-hit':''} border-[#3a3a3a] rounded px-2 py-1 text-xs text-white"/></td>`;
                }).join('')
                + `<td class="text-center"><button type="button" ${editable&&rows.length>1?'':'disabled'} onclick="window.dutyDelTextRow('${escapeHtml(b.id)}',${ri})" class="px-1.5 py-0.5 rounded bg-rose-950 text-rose-300 disabled:opacity-30 text-[11px]">×</button></td></tr>`;
            }).join('') + `</tbody></table>`;
        } else if (b.type === 'select_table') {
          const rows = b.rows || SHIFTS.slice(), cols = b.cols || ['欄位1', '欄位2'], sRec = dayObj.selectTables[b.id] || {};
          body = `<div class="flex items-center justify-between gap-2 mb-1.5 flex-wrap"><span class="text-[11px] text-gray-400">列標籤與欄位標題可修改，內容為人員下拉選單</span><div class="flex gap-1.5"><button type="button" ${editable?'':'disabled'} onclick="window.dutyAddSelectCol('${escapeHtml(b.id)}')" class="px-2 py-0.5 rounded bg-[#2a2a2a] hover:bg-[#3a3a3a] text-indigo-300 text-[11px] font-bold disabled:opacity-30">+ 欄</button><button type="button" ${editable?'':'disabled'} onclick="window.dutyAddSelectRow('${escapeHtml(b.id)}')" class="px-2 py-0.5 rounded bg-[#2a2a2a] hover:bg-[#3a3a3a] text-indigo-300 text-[11px] font-bold disabled:opacity-30">+ 列</button></div></div>`
            + `<table class="w-full text-xs min-w-[460px]"><thead><tr class="text-gray-400 border-b border-[#2d2d2d]"><th class="py-1 pr-1 text-left w-28">列標籤</th>`
            + cols.map((col, ci) => `<th class="py-1 pr-1 text-left"><div class="flex items-center gap-1"><input ${editable?'':'disabled'} value="${escapeHtml(col)}" onchange="window.dutyRenameSelectCol('${escapeHtml(b.id)}',${ci},this.value)" class="w-full bg-[#121212] border border-[#3a3a3a] rounded px-2 py-0.5 text-xs font-bold text-indigo-300"/><button type="button" ${editable&&cols.length>1?'':'disabled'} onclick="window.dutyDelSelectCol('${escapeHtml(b.id)}',${ci})" class="px-1 rounded bg-rose-950 text-rose-300 disabled:opacity-30 text-[10px]">×</button></div></th>`).join('')
            + `<th class="w-10 text-center">刪</th></tr></thead><tbody>`
            + rows.map((rk, ri) => {
              const rObj = sRec[rk] || {};
              return `<tr class="border-b border-[#242424]"><td class="py-1 pr-1"><input ${editable?'':'disabled'} value="${escapeHtml(rk)}" onchange="window.dutyRenameSelectRow('${escapeHtml(b.id)}',${ri},this.value)" class="w-full bg-[#121212] border border-[#3a3a3a] rounded px-2 py-1 text-xs font-mono text-emerald-300"/></td>`
                + cols.map((col, ci) => {
                  const val = rObj[`c${ci}`] || '', m = q && dutyPersonLabel(val, day).includes(q);
                  if (m) hits.push(`${b.title} ${rk} ${col}`);
                  return `<td class="py-1 pr-1"><select ${editable?'':'disabled'} data-block-id="${escapeHtml(b.id)}" data-row-key="${escapeHtml(rk)}" data-col-idx="${ci}" class="duty-select-cell w-full bg-[#121212] border ${m?'duty-hit':''} border-[#3a3a3a] rounded px-2 py-1 text-xs text-white">${dutyOpts(day, ppl, val)}</select></td>`;
                }).join('')
                + `<td class="text-center"><button type="button" ${editable&&rows.length>1?'':'disabled'} onclick="window.dutyDelSelectRow('${escapeHtml(b.id)}',${ri})" class="px-1.5 py-0.5 rounded bg-rose-950 text-rose-300 disabled:opacity-30 text-[11px]">×</button></td></tr>`;
            }).join('') + `</tbody></table>`;
        } else if (b.type === 'cars') {
          const periods = b.periods || ['車號 301','車號 302','車號 305'];
          body = `<div class="flex items-center justify-between gap-2 mb-1.5 flex-wrap"><span class="text-[11px] text-gray-400">可依車號或時段區分；可新增車號列</span><button type="button" ${editable?'':'disabled'} onclick="window.dutyAddCarRow('${escapeHtml(b.id)}')" class="px-2 py-0.5 rounded bg-[#2a2a2a] hover:bg-[#3a3a3a] text-amber-300 text-[11px] font-bold disabled:opacity-30">+ 車號列</button></div>`
            + `<table class="w-full text-xs min-w-[460px]"><thead><tr class="text-gray-400 border-b border-[#2d2d2d]"><th class="py-1 text-left w-36">車號 / 時段</th><th class="text-left">車長</th><th class="text-left">駕駛</th><th class="w-10 text-center">刪</th></tr></thead><tbody>`
            + periods.map((p, pi) => {
              const r = (dayObj.cars[b.id]||{})[p] || {};
              const cM = q && dutyPersonLabel(r.c,day).includes(q), dM = q && dutyPersonLabel(r.d,day).includes(q);
              if (cM) hits.push(`${b.title} ${p} 車長`); if (dM) hits.push(`${b.title} ${p} 駕駛`);
              return `<tr class="border-b border-[#242424]"><td class="py-1 pr-1"><input ${editable?'':'disabled'} value="${escapeHtml(p)}" onchange="window.dutyRenameCarRow('${escapeHtml(b.id)}',${pi},this.value)" class="w-full bg-[#121212] border border-[#3a3a3a] rounded px-2 py-1 text-xs font-bold text-amber-300"/></td><td><select ${editable?'':'disabled'} data-block-id="${escapeHtml(b.id)}" data-period="${escapeHtml(p)}" data-field="c" class="duty-car-sel w-full bg-[#121212] border ${cM?'duty-hit':''} border-[#3a3a3a] rounded px-2 py-1 text-white">${dutyOpts(day,ppl,r.c)}</select></td><td><select ${editable?'':'disabled'} data-block-id="${escapeHtml(b.id)}" data-period="${escapeHtml(p)}" data-field="d" class="duty-car-sel w-full bg-[#121212] border ${dM?'duty-hit':''} border-[#3a3a3a] rounded px-2 py-1 text-white">${dutyOpts(day,ppl,r.d)}</select></td><td class="text-center"><button type="button" ${editable&&periods.length>1?'':'disabled'} onclick="window.dutyDelCarRow('${escapeHtml(b.id)}',${pi})" class="px-1.5 py-0.5 rounded bg-rose-950 text-rose-300 disabled:opacity-30 text-[11px]">×</button></td></tr>`;
            }).join('') + `</tbody></table>`;
        } else if (b.type === 'standby') {
          const stRec = dayObj.standby[b.id] || {};
          body = `<div class="overflow-x-auto"><table class="w-full text-xs min-w-[540px]"><thead><tr class="text-gray-400 border-b border-[#2d2d2d]"><th class="py-1.5 text-left w-24">班別</th><th class="py-1.5 text-left text-teal-300">上午</th><th class="py-1.5 text-left text-sky-300">下午</th></tr></thead><tbody>`
            + STANDBY_RANKS.map(rk => {
              const amVal = (stRec.am || {})[rk] || '', pmVal = (stRec.pm || {})[rk] || '';
              const amM = q && dutyPersonLabel(amVal,day).includes(q), pmM = q && dutyPersonLabel(pmVal,day).includes(q);
              if (amM) hits.push(`${b.title} 上午 ${rk}`); if (pmM) hits.push(`${b.title} 下午 ${rk}`);
              return `<tr class="border-b border-[#242424]"><td class="py-1 font-bold text-gray-200">${rk}</td><td class="pr-2"><select ${editable?'':'disabled'} onchange="window.dutySetStandby('${escapeHtml(b.id)}','am','${rk}',this.value)" class="w-full bg-[#121212] border ${amM?'duty-hit':''} border-[#3a3a3a] rounded px-2 py-1 text-white">${dutyOpts(day,ppl,amVal)}</select></td><td><select ${editable?'':'disabled'} onchange="window.dutySetStandby('${escapeHtml(b.id)}','pm','${rk}',this.value)" class="w-full bg-[#121212] border ${pmM?'duty-hit':''} border-[#3a3a3a] rounded px-2 py-1 text-white">${dutyOpts(day,ppl,pmVal)}</select></td></tr>`;
            }).join('') + `</tbody></table></div>`;
        } else if (b.type === 'shifts') {
          const clockState = getLocalHandoverState(new Date());
          body = `<table class="w-full text-xs min-w-[420px]"><thead><tr class="text-gray-400 border-b border-[#2d2d2d]"><th class="py-1 text-left">時段</th><th class="text-left">安官</th><th class="text-left">哨長</th></tr></thead><tbody>` + SHIFTS.map(s => {
            const r = (dayObj.shifts[b.id]||{})[s]||{};
            const oM = q && dutyPersonLabel(r.o,day).includes(q), lM = q && dutyPersonLabel(r.l,day).includes(q);
            if (oM) hits.push(`${s} 安官`); if (lM) hits.push(`${s} 哨長`);
            const isPrimary = dutyShiftMode === 'auto' && s === clockState.primaryShift, isSecondary = dutyShiftMode === 'auto' && clockState.secondaryShift && s === clockState.secondaryShift, isManual = dutyShiftMode === 'manual' && s === dutyManualShift;
            const badge = isPrimary ? '<span class="ml-1 px-1 py-0.5 rounded bg-emerald-700 text-white text-[10px]">執勤</span>' : isSecondary ? '<span class="ml-1 px-1 py-0.5 rounded bg-amber-600 text-black text-[10px] font-bold">交接</span>' : isManual ? '<span class="ml-1 px-1 py-0.5 rounded bg-sky-700 text-white text-[10px]">手動</span>' : '';
            return `<tr class="border-b border-[#242424] ${isPrimary?'bg-emerald-950/40':isSecondary?'bg-amber-950/40':isManual?'bg-sky-950/40':''}"><td class="py-1 font-mono text-emerald-300">${s}${badge}</td><td><select ${editable?'':'disabled'} data-block-id="${escapeHtml(b.id)}" data-shift="${escapeHtml(s)}" data-field="o" class="duty-shift-sel bg-[#121212] border ${oM?'duty-hit':''} border-[#3a3a3a] rounded px-2 py-1 text-white">${dutyOpts(day,ppl,r.o)}</select></td><td><select ${editable?'':'disabled'} data-block-id="${escapeHtml(b.id)}" data-shift="${escapeHtml(s)}" data-field="l" class="duty-shift-sel bg-[#121212] border ${lM?'duty-hit':''} border-[#3a3a3a] rounded px-2 py-1 text-white">${dutyOpts(day,ppl,r.l)}</select></td></tr>`;
          }).join('') + `</tbody></table>`;
        } else {
          const sr = dayObj.slots[b.id]||{}, cnt = b.count||1;
          body = `<div class="flex justify-end gap-1 mb-1"><button type="button" ${editable&&cnt>1?'':'disabled'} onclick="window.dutyChgCnt('${escapeHtml(b.id)}',-1)" class="px-2 rounded bg-[#2a2a2a]">-</button><span class="text-[11px] text-gray-400">${cnt}格</span><button type="button" ${editable?'':'disabled'} onclick="window.dutyChgCnt('${escapeHtml(b.id)}',1)" class="px-2 rounded bg-[#2a2a2a]">+</button></div>` + (b.periods||['單日']).map(p => `<div class="mb-1">${p!=='單日'?`<div class="text-[11px] text-gray-400">${escapeHtml(p)}</div>`:''}<div class="grid grid-cols-2 sm:grid-cols-3 gap-1.5">` + Array.from({length:cnt},(_,k)=>{ const key=`${p}__${k}`, val=sr[key]||'', m=q&&dutyPersonLabel(val,day).includes(q); if(m) hits.push(p==='單日'?b.title:`${b.title}(${p})`); return `<select ${editable?'':'disabled'} onchange="window.dutySetSlot('${escapeHtml(b.id)}','${escapeHtml(key)}',this.value)" class="bg-[#121212] border ${m?'duty-hit':''} border-[#3a3a3a] rounded px-2 py-1 text-white">${dutyOpts(day,ppl,val)}</select>`; }).join('') + `</div></div>`).join('');
        }
        const rowDefs = isShiftBlock ? [] : getBlockColumnDetections(b, dayObj);
        const rowTogglesHtml = rowDefs.map(row => {
          const panelKey = `${b.id}::${row.key}`, isOpen = openBlockColPanels.has(panelKey);
          return `<button type="button" onclick="window.dutyToggleColDetect('${escapeHtml(b.id)}','${escapeHtml(row.key)}')" class="px-2 py-0.5 rounded text-[10px] font-bold border transition ${isOpen ? 'bg-emerald-600 text-white border-emerald-400' : 'bg-[#252525] text-emerald-300 border-[#3d3d3d] hover:bg-[#333]'}">${isOpen ? '●' : '○'} ${escapeHtml(row.label)} (${row.ids.length})</button>`;
        }).join('');
        const openDetails = rowDefs.filter(row => openBlockColPanels.has(`${b.id}::${row.key}`));
        const rowDetectPanelHtml = openDetails.length ? `<div class="mt-2 p-2 rounded-lg bg-[#141414] border border-emerald-800/60 space-y-1.5">` + openDetails.map(row => {
          const names = row.ids.map(sid => { const s = state.soldiers.find(x => x.id === sid); return s ? `${s.rank}${s.name}` : ''; }).filter(Boolean);
          return `<div class="flex items-start gap-2 text-[11px]"><span class="px-1.5 py-0.5 rounded bg-emerald-950 text-emerald-300 font-bold shrink-0">${escapeHtml(row.label)} (${names.length})</span><span class="text-gray-200">${names.length ? escapeHtml(names.join('、')) : '<span class="text-gray-500">無偵測人員</span>'}</span></div>`;
        }).join('') + `</div>` : '';
        const actionsHtml = isShiftBlock ? '' : `<button type="button" ${editable&&i>0?'':'disabled'} onclick="window.dutyMoveB(${i},-1)" class="px-2 py-0.5 rounded bg-[#2a2a2a] disabled:opacity-30 text-xs">↑</button><button type="button" ${editable&&i<state.dutyBlocks.length-1?'':'disabled'} onclick="window.dutyMoveB(${i},1)" class="px-2 py-0.5 rounded bg-[#2a2a2a] disabled:opacity-30 text-xs">↓</button><button type="button" ${editable?'':'disabled'} onclick="window.dutyDelB('${escapeHtml(b.id)}')" class="px-2 py-0.5 rounded bg-rose-950 text-rose-300 disabled:opacity-30 text-xs">刪</button>`;
        const shiftBeaconHtml = isShiftBlock ? renderBeaconBadge(getLocalHandoverState(new Date())) : '';
        return `<div class="bg-[#1e1e1e] border border-[#2d2d2d] rounded-xl p-2.5 space-y-2 overflow-x-auto"><div class="flex items-center gap-2 border-b border-[#2d2d2d] pb-1.5 flex-wrap"><input ${editable?'':'disabled'} value="${escapeHtml(b.title)}" onchange="window.dutyRenameB('${escapeHtml(b.id)}',this.value)" class="bg-transparent font-bold text-xs flex-1 min-w-[120px] text-white"/>${shiftBeaconHtml}<div class="flex items-center gap-1 flex-wrap">${rowTogglesHtml}</div>${actionsHtml}</div>${body}${rowDetectPanelHtml}</div>`;
      }).join('');
      drawerBody.querySelectorAll('.duty-ins-btn').forEach(btn => { btn.onclick = () => window.dutyInsName(btn.dataset.insBlock, btn.dataset.insName); });
      drawerBody.querySelectorAll('.duty-text-area').forEach(ta => { ta.oninput = () => { if (!canEditDuty()) return; getDutyDayObj(state.dutyDay).texts[ta.dataset.blockId] = ta.value; scheduleCloudPush('duty'); }; });
      drawerBody.querySelectorAll('.duty-text-cell').forEach(inp => { inp.oninput = () => { if (!canEditDuty()) return; const t = getDutyDayObj(state.dutyDay).textTables, id = inp.dataset.blockId, rk = inp.dataset.rowKey, ci = inp.dataset.colIdx; t[id] = t[id] || {}; t[id][rk] = t[id][rk] || {}; t[id][rk]['c' + ci] = inp.value; scheduleCloudPush('duty'); }; });
      drawerBody.querySelectorAll('.duty-select-cell').forEach(sel => { sel.onchange = () => { if (!canEditDuty()) return; const t = getDutyDayObj(state.dutyDay).selectTables, id = sel.dataset.blockId, rk = sel.dataset.rowKey, ci = sel.dataset.colIdx; t[id] = t[id] || {}; t[id][rk] = t[id][rk] || {}; if (!sel.value) delete t[id][rk]['c' + ci]; else t[id][rk]['c' + ci] = sel.value; scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); }; });
      drawerBody.querySelectorAll('.duty-car-sel').forEach(sel => { sel.onchange = () => { if (!canEditDuty()) return; const c = getDutyDayObj(state.dutyDay).cars, id = sel.dataset.blockId, p = sel.dataset.period, f = sel.dataset.field; c[id] = c[id] || {}; c[id][p] = c[id][p] || {}; c[id][p][f] = sel.value; scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); }; });
      drawerBody.querySelectorAll('.duty-shift-sel').forEach(sel => { sel.onchange = () => { if (!canEditDuty()) return; const x = getDutyDayObj(state.dutyDay).shifts, id = sel.dataset.blockId, s = sel.dataset.shift, f = sel.dataset.field; x[id] = x[id] || {}; x[id][s] = x[id][s] || {}; x[id][s][f] = sel.value; scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); }; });
      const hitBar = document.getElementById('dutyHitBar'), u = [...new Set(hits)];
      if (q) { hitBar.classList.remove('hidden'); hitBar.textContent = u.length ? `${q}（${u.length}）：${u.join('、')}` : `${q} 當日無符合勤務。`; } else hitBar.classList.add('hidden');
    }

    function renderRosterTab() {
      const tbody = document.getElementById('rosterTableBody'); if (!tbody) return;
      tbody.innerHTML = state.soldiers.map((s, idx) => {
        const st = calcSoldierStats(s, state.currentMonth), rc = getRankColor(s.rank), adjText = st.adj > 0 ? `+${st.adj}` : String(st.adj);
        return `<tr class="roster-row border-b border-[#2d2d2d]" data-idx="${idx}"><td class="sticky left-0 z-10 bg-[#1e1e1e] px-1 py-1.5 text-center border-r border-[#2d2d2d] whitespace-nowrap"><span class="drag-handle inline-block px-1" data-idx="${idx}">⋮⋮</span><button type="button" data-roster-act="move" data-idx="${idx}" data-dir="-1" ${idx===0?'disabled':''} class="px-1 py-0.5 rounded bg-[#2d2d2d] text-[11px]">↑</button><button type="button" data-roster-act="move" data-idx="${idx}" data-dir="1" ${idx===state.soldiers.length-1?'disabled':''} class="px-1 py-0.5 rounded bg-[#2d2d2d] text-[11px]">↓</button></td><td class="sticky left-[72px] z-10 px-1.5 py-1.5 border-r border-[#2d2d2d]" style="background:${rc.bg};color:${rc.text};"><input type="text" data-roster-act="rank" data-sid="${escapeHtml(s.id)}" value="${escapeHtml(s.rank)}" class="w-full bg-black/25 rounded px-1.5 py-1 text-xs font-bold" style="color:${rc.text};"/></td><td class="sticky left-[168px] z-10 bg-[#1e1e1e] px-1.5 py-1.5 border-r border-[#2d2d2d]"><input type="text" data-roster-act="name" data-sid="${escapeHtml(s.id)}" value="${escapeHtml(s.name)}" class="w-full bg-[#121212] border border-[#3a3a3a] rounded px-1.5 py-1 text-xs font-bold text-white"/></td><td class="px-2 py-1.5 text-center border-r border-[#2d2d2d] font-bold">${st.prevOwed}</td><td class="px-2 py-1.5 text-center border-r border-[#2d2d2d] font-bold ${st.owed>0?'text-rose-400':'text-emerald-400'}">${st.owed}</td><td class="px-2 py-1.5 text-center border-r border-[#2d2d2d] whitespace-nowrap"><button type="button" data-roster-act="owed" data-sid="${escapeHtml(s.id)}" data-delta="-1" class="w-6 h-6 rounded bg-[#2d2d2d] font-bold">-</button><span class="inline-block min-w-[26px] font-bold">${adjText}</span><button type="button" data-roster-act="owed" data-sid="${escapeHtml(s.id)}" data-delta="1" class="w-6 h-6 rounded bg-[#2d2d2d] font-bold">+</button></td><td class="px-2 py-1.5 text-center border-r border-[#2d2d2d] font-bold text-cyan-300">${s.annualComfort}</td><td class="px-2 py-1.5 text-center border-r border-[#2d2d2d] font-bold text-cyan-400">${st.yrComfortUsed}</td><td class="px-2 py-1.5 text-center border-r border-[#2d2d2d] whitespace-nowrap"><button type="button" data-roster-act="used" data-sid="${escapeHtml(s.id)}" data-delta="-1" class="w-6 h-6 rounded bg-[#2d2d2d] font-bold">-</button><span class="inline-block min-w-[26px] font-bold text-cyan-300">${st.comfortUsedAdj>0?'+'+st.comfortUsedAdj:st.comfortUsedAdj}</span><button type="button" data-roster-act="used" data-sid="${escapeHtml(s.id)}" data-delta="1" class="w-6 h-6 rounded bg-[#2d2d2d] font-bold">+</button></td><td class="px-2 py-1.5 text-center border-r border-[#2d2d2d] font-bold ${st.yrComfortRemain<0?'text-rose-400':'text-emerald-400'}">${st.yrComfortRemain}</td><td class="px-2 py-1.5 text-center border-r border-[#2d2d2d] whitespace-nowrap"><button type="button" data-roster-act="remain" data-sid="${escapeHtml(s.id)}" data-delta="-1" class="w-6 h-6 rounded bg-[#2d2d2d] font-bold">-</button><span class="inline-block min-w-[26px] font-bold text-emerald-300">${st.comfortRemainAdj>0?'+'+st.comfortRemainAdj:st.comfortRemainAdj}</span><button type="button" data-roster-act="remain" data-sid="${escapeHtml(s.id)}" data-delta="1" class="w-6 h-6 rounded bg-[#2d2d2d] font-bold">+</button></td><td class="px-2 py-1.5 text-center"><button type="button" data-roster-act="edit" data-sid="${escapeHtml(s.id)}" class="px-2 py-1 rounded bg-[#2d2d2d] text-gray-200 text-[11px]">額度</button></td></tr>`;
      }).join('');
      tbody.querySelectorAll('button[data-roster-act]').forEach(btn => {
        btn.onclick = () => {
          const act = btn.dataset.rosterAct, sid = btn.dataset.sid, delta = Number(btn.dataset.delta || 0);
          if (act === 'move') window.moveSoldier(Number(btn.dataset.idx), Number(btn.dataset.dir));
          else if (act === 'owed') window.adjustRosterOwed(sid, delta);
          else if (act === 'used') window.adjustRosterComfortUsed(sid, delta);
          else if (act === 'remain') window.adjustRosterComfortRemain(sid, delta);
          else if (act === 'edit') window.openEditSoldier(sid);
        };
      });
      tbody.querySelectorAll('input[data-roster-act]').forEach(inp => {
        inp.onchange = () => window.inlineEditSoldier(inp.dataset.sid, inp.dataset.rosterAct, inp.value);
      });
    }
    window.moveSoldier = (idx, dir) => { if (!adminGuard()) return; const t = idx + dir; if (t < 0 || t >= state.soldiers.length) return; const [m] = state.soldiers.splice(idx, 1); state.soldiers.splice(t, 0, m); scheduleCloudPush('leave'); renderAll(); };
    window.inlineEditSoldier = (sid, field, val) => { if (!adminGuard()) return; const s = state.soldiers.find(x => x.id === sid); if (!s) return; const v = String(val || '').trim(); if (!v) return; if (field === 'rank') s.rank = v; else if (field === 'name') s.name = v; scheduleCloudPush('leave'); renderAll(); };
    window.adjustRosterOwed = (sid, delta) => { if (!adminGuard()) return; state.adjustments[state.currentMonth] = state.adjustments[state.currentMonth] || {}; state.adjustments[state.currentMonth][sid] = (Number(state.adjustments[state.currentMonth][sid]) || 0) + delta; scheduleCloudPush('leave'); renderRosterTab(); };
    window.adjustRosterComfortUsed = (sid, delta) => { if (!adminGuard()) return; const yr = state.currentMonth.slice(0, 4); state.comfortAdjustments[yr] = state.comfortAdjustments[yr] || { used: {}, remain: {} }; state.comfortAdjustments[yr].used[sid] = (Number(state.comfortAdjustments[yr].used[sid]) || 0) + delta; scheduleCloudPush('leave'); renderRosterTab(); };
    window.adjustRosterComfortRemain = (sid, delta) => { if (!adminGuard()) return; const yr = state.currentMonth.slice(0, 4); state.comfortAdjustments[yr] = state.comfortAdjustments[yr] || { used: {}, remain: {} }; state.comfortAdjustments[yr].remain[sid] = (Number(state.comfortAdjustments[yr].remain[sid]) || 0) + delta; scheduleCloudPush('leave'); renderRosterTab(); };

    function renderCodesTab() {
      const catNames = { leave: '休/例假', comfort: '慰/補假', duty_stay: '留守', duty_guard: '值星/衛哨', other_leave: '受訓/公假', incamp: '在營' };
      document.getElementById('codeListContainer').innerHTML = state.codes.map(c => `<div class="bg-[#1e1e1e] border border-[#2d2d2d] rounded-xl p-3 flex items-center justify-between gap-2"><div class="flex items-center gap-2.5"><div class="px-3 py-1 rounded-full text-xs font-bold min-w-[58px] text-center" style="background:${c.bg};color:${c.text};">${escapeHtml(c.label)}</div><div><div class="text-xs text-gray-200 font-bold">${catNames[c.category] || c.category}</div><div class="text-[10px] text-gray-500">${c.isComfort ? '排定時計入年已休慰 +1' : '一般代碼'}</div></div></div><button type="button" onclick="window.openEditCode('${escapeHtml(c.id)}')" class="px-2.5 py-1 rounded-lg bg-[#2d2d2d] text-xs text-gray-200">編輯</button></div>`).join('');
    }
    function renderAll() {
      const meta = getMonthMeta(state.currentMonth);
      document.getElementById('monthPicker').value = state.currentMonth;
      document.getElementById('rocBadge').textContent = `${meta.rocYear}年${meta.month}月`;
      const firstTab = document.querySelector('[data-tab="schedule"]'); if (firstTab) firstTab.textContent = `${meta.month}月排假表`;
      renderModeUI(); renderTabs(); renderBrushPalette(); renderGrid(meta); renderDutyTab(meta);
      if (isAdmin()) { renderRosterTab(); renderCodesTab(); }
    }

    document.getElementById('authTabLoginBtn').onclick = () => switchAuthMode('login');
    document.getElementById('authTabRegisterBtn').onclick = () => switchAuthMode('register');
    document.getElementById('authUsernameInput').oninput = (e) => { document.getElementById('authVirtualPreview').textContent = `${normalizeUsername(e.target.value) || '...'}@${VIRTUAL_DOMAIN}`; };
    document.getElementById('authCredForm').onsubmit = async (e) => {
      e.preventDefault(); setAuthError('');
      if (!auth) return setAuthError('Auth 尚未初始化');
      const username = normalizeUsername(document.getElementById('authUsernameInput').value), pwd = document.getElementById('authPasswordInput').value;
      if (!username || username.length < 3) return setAuthError('請輸入至少 3 個英數字的自訂帳號');
      if (!pwd || pwd.length < 6) return setAuthError('密碼至少需要 6 碼');
      const virtualEmail = usernameToVirtualEmail(username);
      if (authMode === 'register') {
        const rank = document.getElementById('authRankInput').value.trim(), name = document.getElementById('authNameInput').value.trim();
        if (!rank || !name) return setAuthError('註冊時請填寫「級職」與「姓名」');
        try { await createUserWithEmailAndPassword(auth, virtualEmail, pwd); }
        catch (err) { setAuthError(err?.code === 'auth/email-already-in-use' ? '此自訂帳號已被註冊' : `註冊失敗（${err?.code || 'unknown'}）`); }
      } else {
        try { await signInWithEmailAndPassword(auth, virtualEmail, pwd); }
        catch (err) { setAuthError((err?.code === 'auth/user-not-found' || err?.code === 'auth/invalid-credential') ? '帳號或密碼錯誤' : `登入失敗（${err?.code || 'unknown'}）`); }
      }
    };
    document.getElementById('googleLoginBtn').onclick = async () => {
      setAuthError(''); if (!auth) return showToast('Auth 尚未初始化', true);
      if (location.protocol === 'file:') return showToast('請改用 http://localhost 或 https:// 網址開啟', true);
      const provider = new GoogleAuthProvider(); provider.setCustomParameters({ prompt: 'select_account' });
      try { await signInWithPopup(auth, provider); }
      catch (err) { setAuthError(`Google 登入失敗（${err?.code || 'unknown'}）`); }
    };
    document.getElementById('recheckAuthBtn').onclick = () => { if (currentUser) checkAccessAndGate(currentUser); };
    const handleLogout = async () => {
      await flushPendingNow();
      stopRealtimeListeners();
      sessionRole = 'none'; accountRole = 'none'; currentAccessDoc = null;
      try { await signOut(auth); } catch {}
      showAuthStep('login', '已登出，請重新登入或切換帳號');
    };
    document.getElementById('logoutBtn').onclick = handleLogout;
    document.getElementById('pendingLogoutBtn').onclick = handleLogout;
    document.getElementById('roleLogoutBtn').onclick = handleLogout;

    document.getElementById('verifyRoleBtn').onclick = () => {
      const pwd = document.getElementById('rolePasswordInput').value;
      if (!pwd) return showToast('請輸入通行碼', true);
      if (pwd === authConfigPasswords.admin && accountRole === 'admin') { sessionRole = 'admin'; state.mode = 'admin'; state.activeTab = 'schedule'; }
      else if (pwd === authConfigPasswords.duty && (accountRole === 'duty' || accountRole === 'admin')) { sessionRole = 'duty'; state.mode = 'duty'; state.activeTab = 'duty'; }
      else if (pwd === authConfigPasswords.viewer) { sessionRole = 'viewer'; state.mode = 'view'; state.activeTab = 'schedule'; }
      else return showToast('通行碼錯誤或帳號身分不符', true);
      document.getElementById('authGate').classList.add('hidden');
      loadLocalState();
      applyRolePermissions(); renderAll(); startRealtimeListeners(); pullFromCloudOnce(false);
      showToast(`已以${sessionRole === 'admin' ? '管理員' : sessionRole === 'duty' ? '值星' : '檢視'}身分登入`);
    };

    document.querySelectorAll('.sheet-tab').forEach(btn => {
      btn.onclick = () => {
        const t = btn.dataset.tab;
        if (['roster','codes','export'].includes(t) && !isAdmin()) return showToast('僅管理員可開啟此分頁', true);
        state.activeTab = t; saveLocalState(); renderTabs();
        if (t === 'schedule') applyResponsiveTableScale();
        if (t === 'duty') renderDutyTab(getMonthMeta(state.currentMonth));
        if (t === 'roster') renderRosterTab();
        if (t === 'codes') renderCodesTab();
      };
    });
    document.getElementById('btnViewMode').onclick = () => { state.mode = 'view'; saveLocalState(); renderAll(); };
    document.getElementById('btnDutyMode').onclick = () => { if (!isAdmin() && !isDutyOnly()) return showToast('需值星或管理員權限', true); state.mode = 'duty'; saveLocalState(); renderAll(); };
    document.getElementById('btnAdminMode').onclick = () => { if (!adminGuard('僅管理員可使用管理員模式')) return; state.mode = 'admin'; saveLocalState(); renderAll(); };
    document.getElementById('monthPicker').onchange = (e) => { if (!e.target.value) return; state.currentMonth = e.target.value; if (isAdmin()) scheduleCloudPush('leave'); renderAll(); };
    const shiftMonth = (d) => { const [y, m] = state.currentMonth.split('-').map(Number); const dt = new Date(y, m - 1 + d, 1); state.currentMonth = `${dt.getFullYear()}-${String(dt.getMonth() + 1).padStart(2, '0')}`; if (isAdmin()) scheduleCloudPush('leave'); renderAll(); };
    document.getElementById('prevMonthBtn').onclick = () => shiftMonth(-1);
    document.getElementById('nextMonthBtn').onclick = () => shiftMonth(1);
    window.addEventListener('pointerup', () => { isPointerDown = false; });
    window.addEventListener('resize', applyResponsiveTableScale);

    window.dutyToggleColDetect = (blockId, rowKey) => { const k = `${blockId}::${rowKey}`; if (openBlockColPanels.has(k)) openBlockColPanels.delete(k); else openBlockColPanels.add(k); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyInsName = (id, n) => { if (!canEditDuty()) return; const ta = document.getElementById('duty_ta_' + id); if (!ta) return; const s = ta.selectionStart ?? ta.value.length, e = ta.selectionEnd ?? ta.value.length; ta.value = ta.value.slice(0, s) + n + ta.value.slice(e); getDutyDayObj(state.dutyDay).texts[id] = ta.value; scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyAddTextCol = (id) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b) return; b.cols = b.cols || ['欄位1']; b.cols.push(`欄位${b.cols.length + 1}`); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyAddTextRow = (id) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b) return; b.rows = b.rows || SHIFTS.slice(); b.rows.push(`列${b.rows.length + 1}`); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyRenameTextCol = (id, ci, val) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b || !b.cols) return; b.cols[ci] = val.trim() || `欄位${ci + 1}`; scheduleCloudPush('duty'); };
    window.dutyRenameTextRow = (id, ri, val) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b || !b.rows) return; const oldKey = b.rows[ri], newKey = val.trim() || `列${ri + 1}`; b.rows[ri] = newKey; const tRec = getDutyDayObj(state.dutyDay).textTables[id]; if (tRec && oldKey !== newKey && tRec[oldKey]) { tRec[newKey] = tRec[oldKey]; delete tRec[oldKey]; } scheduleCloudPush('duty'); };
    window.dutyDelTextCol = (id, ci) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b || !b.cols || b.cols.length <= 1) return; b.cols.splice(ci, 1); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyDelTextRow = (id, ri) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b || !b.rows || b.rows.length <= 1) return; const rk = b.rows[ri]; b.rows.splice(ri, 1); const tRec = getDutyDayObj(state.dutyDay).textTables[id]; if (tRec && tRec[rk]) delete tRec[rk]; scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyAddSelectCol = (id) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b) return; b.cols = b.cols || ['欄位1']; b.cols.push(`欄位${b.cols.length + 1}`); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyAddSelectRow = (id) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b) return; b.rows = b.rows || SHIFTS.slice(); b.rows.push(`列${b.rows.length + 1}`); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyRenameSelectCol = (id, ci, val) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b || !b.cols) return; b.cols[ci] = val.trim() || `欄位${ci + 1}`; scheduleCloudPush('duty'); };
    window.dutyRenameSelectRow = (id, ri, val) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b || !b.rows) return; const oldKey = b.rows[ri], newKey = val.trim() || `列${ri + 1}`; b.rows[ri] = newKey; const sRec = getDutyDayObj(state.dutyDay).selectTables[id]; if (sRec && oldKey !== newKey && sRec[oldKey]) { sRec[newKey] = sRec[oldKey]; delete sRec[oldKey]; } scheduleCloudPush('duty'); };
    window.dutyDelSelectCol = (id, ci) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b || !b.cols || b.cols.length <= 1) return; b.cols.splice(ci, 1); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyDelSelectRow = (id, ri) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b || !b.rows || b.rows.length <= 1) return; const rk = b.rows[ri]; b.rows.splice(ri, 1); const sRec = getDutyDayObj(state.dutyDay).selectTables[id]; if (sRec && sRec[rk]) delete sRec[rk]; scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyAddCarRow = (id) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b) return; b.periods = b.periods || []; b.periods.push(`車號 ${300 + b.periods.length + 1}`); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyRenameCarRow = (id, pi, val) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b || !b.periods) return; const oldP = b.periods[pi], newP = val.trim() || `車號 ${pi + 1}`; b.periods[pi] = newP; const cRec = getDutyDayObj(state.dutyDay).cars[id]; if (cRec && oldP !== newP && cRec[oldP]) { cRec[newP] = cRec[oldP]; delete cRec[oldP]; } scheduleCloudPush('duty'); };
    window.dutyDelCarRow = (id, pi) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b || !b.periods || b.periods.length <= 1) return; const p = b.periods[pi]; b.periods.splice(pi, 1); const cRec = getDutyDayObj(state.dutyDay).cars[id]; if (cRec && cRec[p]) delete cRec[p]; scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutySetStandby = (id, half, rk, val) => { if (!canEditDuty()) return; const st = getDutyDayObj(state.dutyDay).standby; st[id] = st[id] || { am: {}, pm: {} }; st[id][half] = st[id][half] || {}; if (!val) delete st[id][half][rk]; else st[id][half][rk] = val; scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyChgCnt = (id, d) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (!b) return; b.count = Math.max(1, (b.count || 1) + d); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutySetSlot = (id, key, val) => { if (!canEditDuty()) return; const sl = getDutyDayObj(state.dutyDay).slots; sl[id] = sl[id] || {}; if (!val) delete sl[id][key]; else sl[id][key] = val; scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyMoveB = (i, d) => { if (!canEditDuty()) return; const t = i + d; if (t < 0 || t >= state.dutyBlocks.length) return; const [m] = state.dutyBlocks.splice(i, 1); state.dutyBlocks.splice(t, 0, m); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyDelB = (id) => { if (!canEditDuty()) return; if (id === 'shifts') return; state.dutyBlocks = state.dutyBlocks.filter(x => x.id !== id); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    window.dutyRenameB = (id, val) => { if (!canEditDuty()) return; const b = state.dutyBlocks.find(x => x.id === id); if (b && val.trim()) { b.title = val.trim(); scheduleCloudPush('duty'); } };

    document.getElementById('dutyDaySelect').onchange = (e) => { state.dutyDay = Number(e.target.value) || 1; renderDutyTab(getMonthMeta(state.currentMonth)); };
    document.getElementById('dutySearchInput').oninput = () => renderDutyTab(getMonthMeta(state.currentMonth));
    document.getElementById('dutyShowAllCb').onchange = () => renderDutyTab(getMonthMeta(state.currentMonth));
    document.getElementById('dutyTogglePoolBtn').onclick = () => { showDutyPoolPanel = !showDutyPoolPanel; renderDutyTab(getMonthMeta(state.currentMonth)); };
    document.getElementById('dutyAddCourseTableBtn').onclick = () => { if (!canEditDuty()) return showToast('僅值星或管理員可新增', true); openModal('dutyTextTableModal'); };
    document.getElementById('dutyTextTableConfirmBtn').onclick = () => { if (!canEditDuty()) return; const title = document.getElementById('dutyTextTableTitleInput').value.trim() || '課表'; const rows = (document.getElementById('dutyTextTableRowsInput').value || '').split(',').map(s => s.trim()).filter(Boolean); const cols = (document.getElementById('dutyTextTableColsInput').value || '').split(',').map(s => s.trim()).filter(Boolean); state.dutyBlocks.push({ id: 'tt_' + Date.now(), type: 'text_table', title, rows: rows.length ? rows : SHIFTS.slice(), cols: cols.length ? cols : ['欄位1', '欄位2'] }); closeModal('dutyTextTableModal'); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    document.getElementById('dutyAddSelectTableBtn').onclick = () => { if (!canEditDuty()) return showToast('僅值星或管理員可新增', true); openModal('dutySelectTableModal'); };
    document.getElementById('dutySelectTableConfirmBtn').onclick = () => { if (!canEditDuty()) return; const title = document.getElementById('dutySelectTableTitleInput').value.trim() || '文字表格'; const rows = (document.getElementById('dutySelectTableRowsInput').value || '').split(',').map(s => s.trim()).filter(Boolean); const cols = (document.getElementById('dutySelectTableColsInput').value || '').split(',').map(s => s.trim()).filter(Boolean); state.dutyBlocks.push({ id: 'st_' + Date.now(), type: 'select_table', title, rows: rows.length ? rows : SHIFTS.slice(), cols: cols.length ? cols : ['欄位1', '欄位2'] }); closeModal('dutySelectTableModal'); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    document.getElementById('dutyAddCarsBtn').onclick = () => { if (!canEditDuty()) return showToast('僅值星或管理員可新增', true); openModal('dutyCarsModal'); };
    document.getElementById('dutyCarsConfirmBtn').onclick = () => { if (!canEditDuty()) return; const title = document.getElementById('dutyCarsTitleInput').value.trim() || '車長 / 駕駛'; const periods = (document.getElementById('dutyCarsPeriodsInput').value || '').split(',').map(s => s.trim()).filter(Boolean); state.dutyBlocks.push({ id: 'cars_' + Date.now(), type: 'cars', title, periods: periods.length ? periods : ['車號 301'] }); closeModal('dutyCarsModal'); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    document.getElementById('dutyAddStandbyBtn').onclick = () => { if (!canEditDuty()) return showToast('僅值星或管理員可新增', true); state.dutyBlocks.push({ id: 'sb_' + Date.now(), type: 'standby', title: '待命班' }); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    document.getElementById('dutyAddTextBtn').onclick = () => { if (!canEditDuty()) return showToast('僅值星或管理員可新增', true); state.dutyBlocks.push({ id: 'txt_' + Date.now(), type: 'text', title: '文字大格' }); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    document.getElementById('dutyAddSlotsBtn').onclick = () => { if (!canEditDuty()) return showToast('僅值星或管理員可新增', true); state.dutyBlocks.push({ id: 'sl_' + Date.now(), type: 'slots', title: '格位', periods: ['單日'], count: 2 }); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); };
    document.getElementById('dutyCopyPrevBtn').onclick = () => { if (!canEditDuty()) return showToast('僅值星或管理員可複製', true); const d = state.dutyDay; if (d <= 1) return showToast('已是當月第 1 日', true); const recs = state.dutyRecords[state.currentMonth] || {}; if (!recs[d - 1]) return showToast('前一日無勤務紀錄', true); recs[d] = JSON.parse(JSON.stringify(recs[d - 1])); scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); showToast(`已複製 ${d - 1} 日勤務課表`); };
    document.getElementById('dutyClearDayBtn').onclick = () => { if (!canEditDuty()) return showToast('僅值星或管理員可清空', true); if (!confirm(`確定要清空 ${state.dutyDay} 日勤務課表？`)) return; const recs = state.dutyRecords[state.currentMonth] || {}; delete recs[state.dutyDay]; scheduleCloudPush('duty'); renderDutyTab(getMonthMeta(state.currentMonth)); showToast('已清空當日勤務課表'); };

    const pushBothManual = async () => {
      if (!adminGuard('僅管理員可完整推送兩份文件')) return;
      const okL = await pushScopeNow('leave', false);
      const okD = await pushScopeNow('duty', false);
      showToast(okL && okD ? '已同步休假表與勤務課表至雲端' : '部分同步失敗，已排入重試', !(okL && okD));
    };
    document.getElementById('syncStatusBtn').onclick = () => pullFromCloudOnce(true);
    document.getElementById('pushCloudBtn').onclick = pushBothManual;
    document.getElementById('bannerPushBtn').onclick = pushBothManual;
    document.getElementById('pullCloudBtn').onclick = () => pullFromCloudOnce(true);
    document.addEventListener('visibilitychange', () => {
      if (document.visibilityState === 'visible' && currentUser && sessionRole !== 'none') {
        flushPendingNow().then(() => pullFromCloudOnce(false));
      } else if (document.visibilityState === 'hidden') {
        flushPendingNow();
      }
    });
    window.addEventListener('online', () => { if (currentUser && sessionRole !== 'none') flushPendingNow(); });
    window.addEventListener('beforeunload', () => { saveLocalState(); flushPendingNow(); });
    startDutyShiftClock();

    let currentDetailSoldierId = null;
    function openSingleCellModal(sid, day) {
      if (!adminGuard()) return;
      const s = state.soldiers.find(x => x.id === sid); if (!s) return;
      const meta = getMonthMeta(state.currentMonth), cur = getCell(sid, day);
      document.getElementById('scTitle').textContent = `${s.rank}${s.name} · ${meta.month}/${day}`;
      document.getElementById('scSubtitle').textContent = `目前：${getCodeObj(cur)?.label || '在營'}`;
      const pal = document.getElementById('scPalette'); pal.innerHTML = '';
      state.codes.forEach(c => {
        const btn = document.createElement('button'); btn.type = 'button';
        btn.className = `py-2 px-2 rounded-lg text-xs font-bold border ${cur === c.id ? 'ring-2 ring-white border-white' : 'border-transparent'}`;
        btn.style.backgroundColor = c.bg; btn.style.color = c.text; btn.textContent = c.label;
        btn.onclick = () => { setCell(sid, day, c.id); closeModal('singleCellModal'); scheduleCloudPush('leave'); renderAll(); };
        pal.appendChild(btn);
      });
      const clr = document.createElement('button'); clr.type = 'button';
      clr.className = 'py-2 px-2 rounded-lg text-xs font-bold bg-[#2d2d2d] text-gray-200 border border-[#444]';
      clr.textContent = '清除(在營)';
      clr.onclick = () => { setCell(sid, day, ''); closeModal('singleCellModal'); scheduleCloudPush('leave'); renderAll(); };
      pal.appendChild(clr);
      document.getElementById('scCustomInput').value = cur.startsWith('custom:') ? cur.slice(7).split('|')[0] : '';
      document.getElementById('scCustomBg').value = cur.startsWith('custom:') && isHexColor(cur.slice(7).split('|')[1]) ? cur.slice(7).split('|')[1] : '#64748b';
      document.getElementById('scCustomApplyBtn').onclick = () => {
        const lbl = document.getElementById('scCustomInput').value.trim(), bg = document.getElementById('scCustomBg').value || '#64748b';
        if (!lbl) return showToast('請輸入自訂選項文字', true);
        setCell(sid, day, `custom:${lbl}|${bg}`);
        closeModal('singleCellModal'); scheduleCloudPush('leave'); renderAll();
      };
      openModal('singleCellModal');
    }
    window.adjustModalOwed = (sid, delta) => { if (!adminGuard()) return; state.adjustments[state.currentMonth] = state.adjustments[state.currentMonth] || {}; state.adjustments[state.currentMonth][sid] = (Number(state.adjustments[state.currentMonth][sid]) || 0) + delta; scheduleCloudPush('leave'); window.onNameClick(sid); renderAll(); };
    window.adjustModalComfortUsed = (sid, delta) => { if (!adminGuard()) return; const yr = state.currentMonth.slice(0, 4); state.comfortAdjustments[yr] = state.comfortAdjustments[yr] || { used: {}, remain: {} }; state.comfortAdjustments[yr].used[sid] = (Number(state.comfortAdjustments[yr].used[sid]) || 0) + delta; scheduleCloudPush('leave'); window.onNameClick(sid); renderAll(); };
    window.adjustModalComfortRemain = (sid, delta) => { if (!adminGuard()) return; const yr = state.currentMonth.slice(0, 4); state.comfortAdjustments[yr] = state.comfortAdjustments[yr] || { used: {}, remain: {} }; state.comfortAdjustments[yr].remain[sid] = (Number(state.comfortAdjustments[yr].remain[sid]) || 0) + delta; scheduleCloudPush('leave'); window.onNameClick(sid); renderAll(); };
    window.onNameClick = (sid) => {
      const s = state.soldiers.find(x => x.id === sid); if (!s) return;
      currentDetailSoldierId = sid;
      const meta = getMonthMeta(state.currentMonth), st = calcSoldierStats(s, state.currentMonth), showAdjust = isAdmin();
      const fmtSign = (n) => (n > 0 ? `+${n}` : String(n));
      document.getElementById('pdName').textContent = `${s.rank} ${s.name}`;
      document.getElementById('pdSubtitle').textContent = `${meta.rocYear}年${meta.month}月 個人休假統計摘要`;
      document.getElementById('pdContent').innerHTML = `
        <div class="grid grid-cols-2 gap-2.5 text-xs">
          <div class="bg-[#121212] border border-[#2d2d2d] rounded-xl p-3"><div class="text-gray-400">上月結轉積欠</div><div class="text-lg font-bold text-white mt-0.5">${st.prevOwed} 天</div></div>
          <div class="bg-[#121212] border border-[#2d2d2d] rounded-xl p-3"><div class="text-gray-400">本月積欠假</div><div class="text-lg font-bold ${st.owed>0?'text-rose-400':'text-emerald-400'} mt-0.5">${st.owed} 天</div></div>
        </div>
        ${showAdjust ? `<div class="bg-[#121212] border border-[#2d2d2d] rounded-xl px-3.5 py-2.5 flex items-center justify-between gap-2 text-xs"><span class="text-gray-300 font-bold">積欠假微調</span><div class="flex items-center gap-2"><button type="button" onclick="window.adjustModalOwed('${escapeHtml(s.id)}',-1)" class="w-7 h-7 rounded-lg bg-[#2a2a2a] text-white font-bold">-</button><span class="min-w-[28px] text-center font-bold text-white">${fmtSign(st.adj)}</span><button type="button" onclick="window.adjustModalOwed('${escapeHtml(s.id)}',1)" class="w-7 h-7 rounded-lg bg-[#2a2a2a] text-white font-bold">+</button></div></div>` : ''}
        <div class="grid grid-cols-2 gap-2.5 text-xs">
          <div class="bg-[#121212] border border-[#2d2d2d] rounded-xl p-3"><div class="text-gray-400">年應休慰</div><div class="text-lg font-bold text-cyan-400 mt-0.5">${s.annualComfort} 天</div></div>
          <div class="bg-[#121212] border border-[#2d2d2d] rounded-xl p-3"><div class="text-gray-400">年已休慰 / 年未休慰</div><div class="text-lg font-bold text-white mt-0.5">${st.yrComfortUsed} / <span class="${st.yrComfortRemain<0?'text-rose-400':'text-emerald-400'}">${st.yrComfortRemain}</span> 天</div></div>
        </div>
        ${showAdjust ? `<div class="grid grid-cols-2 gap-2 text-xs"><div class="bg-[#121212] border border-[#2d2d2d] rounded-xl px-3 py-2 flex items-center justify-between gap-1.5"><span class="text-cyan-300 font-bold">已慰微調</span><div class="flex items-center gap-1.5"><button type="button" onclick="window.adjustModalComfortUsed('${escapeHtml(s.id)}',-1)" class="w-6 h-6 rounded bg-[#2a2a2a] text-white font-bold">-</button><span class="min-w-[22px] text-center font-bold text-cyan-300">${fmtSign(st.comfortUsedAdj)}</span><button type="button" onclick="window.adjustModalComfortUsed('${escapeHtml(s.id)}',1)" class="w-6 h-6 rounded bg-[#2a2a2a] text-white font-bold">+</button></div></div><div class="bg-[#121212] border border-[#2d2d2d] rounded-xl px-3 py-2 flex items-center justify-between gap-1.5"><span class="text-emerald-300 font-bold">未慰微調</span><div class="flex items-center gap-1.5"><button type="button" onclick="window.adjustModalComfortRemain('${escapeHtml(s.id)}',-1)" class="w-6 h-6 rounded bg-[#2a2a2a] text-white font-bold">-</button><span class="min-w-[22px] text-center font-bold text-emerald-300">${fmtSign(st.comfortRemainAdj)}</span><button type="button" onclick="window.adjustModalComfortRemain('${escapeHtml(s.id)}',1)" class="w-6 h-6 rounded bg-[#2a2a2a] text-white font-bold">+</button></div></div></div>` : ''}`;
      openModal('personDetailModal');
    };
    document.getElementById('pdEditBtn').onclick = () => { closeModal('personDetailModal'); if (currentDetailSoldierId) window.openEditSoldier(currentDetailSoldierId); };
    const openAddSoldier = () => { if (!adminGuard()) return; document.getElementById('soldierModalTitle').textContent = '新增人員'; document.getElementById('editSoldierId').value = ''; document.getElementById('sRank').value = '上兵'; document.getElementById('sName').value = ''; document.getElementById('sEntitled').value = '10'; document.getElementById('sPrevOwed').value = '0'; document.getElementById('sAnnualComfort').value = '7'; document.getElementById('sHistComfort').value = '0'; document.getElementById('deleteSoldierBtn').classList.add('hidden'); openModal('soldierModal'); };
    window.openEditSoldier = (sid) => {
      if (!adminGuard()) return; const s = state.soldiers.find(x => x.id === sid); if (!s) return;
      document.getElementById('soldierModalTitle').textContent = `編輯人員 · ${s.rank}${s.name}`; document.getElementById('editSoldierId').value = s.id; document.getElementById('sRank').value = s.rank; document.getElementById('sName').value = s.name; document.getElementById('sEntitled').value = s.entitled ?? 10; document.getElementById('sPrevOwed').value = s.prevOwed ?? 0; document.getElementById('sAnnualComfort').value = s.annualComfort ?? 0; document.getElementById('sHistComfort').value = s.histComfort ?? 0;
      const delBtn = document.getElementById('deleteSoldierBtn'); delBtn.classList.remove('hidden');
      delBtn.onclick = () => { if (!confirm(`確定要刪除 ${s.rank}${s.name}？`)) return; state.soldiers = state.soldiers.filter(x => x.id !== s.id); closeModal('soldierModal'); scheduleCloudPush('leave'); renderAll(); showToast('已刪除人員'); };
      openModal('soldierModal');
    };
    document.getElementById('addSoldierTopBtn').onclick = openAddSoldier;
    document.getElementById('addSoldierRosterBtn').onclick = openAddSoldier;
    document.getElementById('soldierForm').onsubmit = (e) => {
      e.preventDefault(); if (!adminGuard()) return;
      const id = document.getElementById('editSoldierId').value;
      const payload = { rank: document.getElementById('sRank').value.trim(), name: document.getElementById('sName').value.trim(), entitled: Number(document.getElementById('sEntitled').value) || 0, prevOwed: Number(document.getElementById('sPrevOwed').value) || 0, annualComfort: Number(document.getElementById('sAnnualComfort').value) || 0, histComfort: Number(document.getElementById('sHistComfort').value) || 0 };
      if (!payload.rank || !payload.name) return;
      const yr = state.currentMonth.slice(0, 4); state.comfortYearBaselines = state.comfortYearBaselines || {}; state.comfortYearBaselines[yr] = state.comfortYearBaselines[yr] || {};
      if (id) { const s = state.soldiers.find(x => x.id === id); if (s) { Object.assign(s, payload); state.comfortYearBaselines[yr][s.id] = payload.histComfort; } }
      else { const newId = 'p_' + Date.now(); state.soldiers.push({ id: newId, ...payload }); state.comfortYearBaselines[yr][newId] = payload.histComfort; }
      closeModal('soldierModal'); scheduleCloudPush('leave'); renderAll(); showToast('已儲存人員資料');
    };
    document.getElementById('addCodeBtn').onclick = () => { if (!adminGuard()) return; document.getElementById('codeModalTitle').textContent = '新增假別代碼'; document.getElementById('editCodeKey').value = ''; document.getElementById('cLabel').value = ''; document.getElementById('cCategory').value = 'other_leave'; document.getElementById('cBg').value = '#a78bfa'; document.getElementById('cText').value = '#1e1b4b'; document.getElementById('cIsComfort').checked = false; document.getElementById('deleteCodeBtn').classList.add('hidden'); openModal('codeModal'); };
    window.openEditCode = (cid) => { if (!adminGuard()) return; const c = state.codes.find(x => x.id === cid); if (!c) return; document.getElementById('codeModalTitle').textContent = `編輯假別 · ${c.label}`; document.getElementById('editCodeKey').value = c.id; document.getElementById('cLabel').value = c.label; document.getElementById('cCategory').value = c.category || 'other_leave'; document.getElementById('cBg').value = c.bg || '#64748b'; document.getElementById('cText').value = c.text || '#ffffff'; document.getElementById('cIsComfort').checked = !!c.isComfort; const delBtn = document.getElementById('deleteCodeBtn'); delBtn.classList.remove('hidden'); delBtn.onclick = () => { state.codes = state.codes.filter(x => x.id !== c.id); closeModal('codeModal'); scheduleCloudPush('leave'); renderAll(); }; openModal('codeModal'); };
    document.getElementById('codeForm').onsubmit = (e) => { e.preventDefault(); if (!adminGuard()) return; const id = document.getElementById('editCodeKey').value; const obj = { id: id || ('code_' + Date.now()), label: document.getElementById('cLabel').value.trim(), category: document.getElementById('cCategory').value, bg: document.getElementById('cBg').value, text: document.getElementById('cText').value, isComfort: document.getElementById('cIsComfort').checked }; if (!obj.label) return; if (id) { const idx = state.codes.findIndex(x => x.id === id); if (idx >= 0) state.codes[idx] = obj; } else state.codes.push(obj); closeModal('codeModal'); scheduleCloudPush('leave'); renderAll(); showToast('已儲存假別代碼'); };
    document.getElementById('btnSingleToggle').onclick = () => { if (!adminGuard()) return; state.singleMode = !state.singleMode; renderModeUI(); renderBrushPalette(); };
    document.getElementById('quickCodesBtn').onclick = () => { if (!adminGuard()) return; state.activeTab = 'codes'; renderTabs(); renderCodesTab(); };
    document.getElementById('openBatchBtn').onclick = () => { if (!adminGuard()) return; const meta = getMonthMeta(state.currentMonth), pad = n => String(n).padStart(2, '0'); document.getElementById('batchStartDate').value = `${state.currentMonth}-01`; document.getElementById('batchEndDate').value = `${state.currentMonth}-${pad(Math.min(5, meta.daysInMonth))}`; document.getElementById('batchRosterList').innerHTML = state.soldiers.map(s => `<label class="flex items-center gap-1.5 text-xs text-gray-200 cursor-pointer"><input type="checkbox" class="batch-sid" value="${escapeHtml(s.id)}" checked />${escapeHtml(s.rank)}${escapeHtml(s.name)}</label>`).join(''); document.getElementById('batchCodeSelect').innerHTML = `<option value="">清除(在營)</option>` + state.codes.map(c => `<option value="${escapeHtml(c.id)}">${escapeHtml(c.label)}</option>`).join(''); openModal('batchModal'); };
    document.getElementById('batchSelectAll').onclick = () => document.querySelectorAll('.batch-sid').forEach(cb => cb.checked = true);
    document.getElementById('batchSelectNone').onclick = () => document.querySelectorAll('.batch-sid').forEach(cb => cb.checked = false);
    document.getElementById('applyBatchBtn').onclick = () => {
      if (!adminGuard()) return; const sids = [...document.querySelectorAll('.batch-sid:checked')].map(cb => cb.value); if (!sids.length) return showToast('請至少勾選一位人員', true);
      const codeId = document.getElementById('batchCodeSelect').value, onlyWk = document.getElementById('batchOnlyWeekend').checked, sVal = document.getElementById('batchStartDate').value, eVal = document.getElementById('batchEndDate').value;
      if (!sVal || !eVal) return showToast('請選擇起始與結束日期', true);
      const [sy, sm, sd] = sVal.split('-').map(Number), [ey, em, ed] = eVal.split('-').map(Number), cur = new Date(sy, sm - 1, sd), endDt = new Date(ey, em - 1, ed);
      if (cur > endDt) return showToast('起始日期不可晚於結束日期', true);
      let appliedCount = 0;
      while (cur <= endDt) {
        const ym = `${cur.getFullYear()}-${String(cur.getMonth() + 1).padStart(2, '0')}`, day = cur.getDate(), hSet = new Set((state.holidays?.[ym]) || []), wd = cur.getDay(), isOff = wd === 0 || wd === 6 || hSet.has(day);
        if (!onlyWk || isOff) { state.records[ym] = state.records[ym] || {}; sids.forEach(sid => { state.records[ym][sid] = state.records[ym][sid] || {}; if (!codeId) delete state.records[ym][sid][day]; else state.records[ym][sid][day] = codeId; appliedCount++; }); }
        cur.setDate(cur.getDate() + 1);
      }
      closeModal('batchModal'); scheduleCloudPush('leave'); renderAll(); showToast(`已完成批次套用（共 ${appliedCount} 格）`);
    };
    document.getElementById('openHolidayBtn').onclick = () => { if (!adminGuard()) return; const meta = getMonthMeta(state.currentMonth), curSet = new Set(state.holidays[state.currentMonth] || []); document.getElementById('holidaySubtitle').textContent = `${meta.rocYear}年${meta.month}月（共 ${meta.daysInMonth} 天）`; document.getElementById('holidayGrid').innerHTML = meta.days.map(d => `<button type="button" data-hday="${d.day}" class="hday-btn py-1.5 rounded-lg text-xs font-bold border ${curSet.has(d.day) ? 'bg-amber-500 text-black border-amber-300' : 'bg-[#121212] text-gray-300 border-[#3a3a3a]'}">${d.day}</button>`).join(''); document.querySelectorAll('.hday-btn').forEach(btn => { btn.onclick = () => { btn.classList.toggle('bg-amber-500'); btn.classList.toggle('text-black'); btn.classList.toggle('border-amber-300'); btn.classList.toggle('bg-[#121212]'); btn.classList.toggle('text-gray-300'); btn.classList.toggle('border-[#3a3a3a]'); }; }); openModal('holidayModal'); };
    document.getElementById('saveHolidaysBtn').onclick = () => { if (!adminGuard()) return; const days = [...document.querySelectorAll('.hday-btn.bg-amber-500')].map(b => Number(b.dataset.hday)); state.holidays[state.currentMonth] = days; if (document.getElementById('holidayAutoFill').checked) days.forEach(d => state.soldiers.forEach(s => setCell(s.id, d, 'rest'))); closeModal('holidayModal'); scheduleCloudPush('leave'); renderAll(); showToast('已儲存國定假日設定'); };
    document.getElementById('autoRestOffDaysBtn').onclick = () => { if (!adminGuard()) return; const meta = getMonthMeta(state.currentMonth); if (!confirm(`確定將 ${meta.rocYear}年${meta.month}月 的例假日／國定假日空白格一鍵填入「休.例假」？`)) return; meta.days.forEach(d => { if (d.isWeekend || d.isHoliday) state.soldiers.forEach(s => { if (!getCell(s.id, d.day)) setCell(s.id, d.day, 'rest'); }); }); scheduleCloudPush('leave'); renderAll(); showToast('已完成例假一鍵排休'); };

    document.getElementById('openAccountLinkBtn').onclick = () => { if (!currentUser) return; const prov = getProviderSummary(currentUser); document.getElementById('accountProvidersBox').innerHTML = `<div>UID：<code>${escapeHtml(currentUser.uid)}</code></div><div>已綁定：${prov.providers.join('、') || '無'}</div><div>身分：${accountRole}</div>`; document.getElementById('linkGoogleSection').classList.toggle('hidden', prov.hasGoogle); document.getElementById('linkUsernameInput').value = currentAccessDoc?.username || extractUsernameFromEmail(currentUser.email || '') || ''; document.getElementById('profileRankInput').value = currentAccessDoc?.rank || ''; document.getElementById('profileNameInput').value = currentAccessDoc?.name || currentUser.displayName || ''; openModal('accountLinkModal'); };
    document.getElementById('linkGoogleBtn').onclick = async () => { if (!currentUser) return; try { const res = await linkWithPopup(currentUser, new GoogleAuthProvider()); currentUser = res.user; await setDoc(doc(db, 'access_requests', currentUser.uid), { providers: getProviderSummary(currentUser).providers, email: currentUser.email || '' }, { merge: true }); showToast('已綁定 Google 帳號'); closeModal('accountLinkModal'); } catch (err) { showToast(`綁定失敗（${err?.code || 'unknown'}）`, true); } };
    document.getElementById('linkPasswordForm').onsubmit = async (e) => { e.preventDefault(); if (!currentUser) return; const u = normalizeUsername(document.getElementById('linkUsernameInput').value), p = document.getElementById('linkPasswordInput').value; if (u.length < 3 || p.length < 6) return showToast('帳號至少3碼、密碼至少6碼', true); try { const res = await linkWithCredential(currentUser, EmailAuthProvider.credential(usernameToVirtualEmail(u), p)); currentUser = res.user; await setDoc(doc(db, 'access_requests', currentUser.uid), { username: u, providers: getProviderSummary(currentUser).providers }, { merge: true }); showToast('已設定自訂帳密'); closeModal('accountLinkModal'); } catch (err) { showToast(`設定失敗（${err?.code || 'unknown'}）`, true); } };
    document.getElementById('profileUpdateForm').onsubmit = async (e) => { e.preventDefault(); if (!currentUser) return; const rank = document.getElementById('profileRankInput').value.trim(), name = document.getElementById('profileNameInput').value.trim(); await setDoc(doc(db, 'access_requests', currentUser.uid), { rank, name, updatedAt: serverTimestamp() }, { merge: true }); currentAccessDoc = { ...(currentAccessDoc || {}), rank, name }; showToast('已更新級職與姓名'); closeModal('accountLinkModal'); };
    document.getElementById('savePasswordsBtn').onclick = async () => { if (!adminGuard() || !authConfigDocRef) return; const v = document.getElementById('newViewerPwdInput').value.trim() || authConfigPasswords.viewer; const d = document.getElementById('newDutyPwdInput').value.trim() || authConfigPasswords.duty; const a = document.getElementById('newAdminPwdInput').value.trim() || authConfigPasswords.admin; await setDoc(authConfigDocRef, { viewerPassword: v, dutyPassword: d, adminPassword: a, updatedAt: serverTimestamp() }, { merge: true }); authConfigPasswords = { viewer: v, duty: d, admin: a }; showToast('已儲存三組通行碼'); };

    let accessDocsCache = new Map();
    const refreshAccessList = async () => { if (!adminGuard() || !db) return; const box = document.getElementById('accessRequestList'); const snap = await getDocs(collection(db, 'access_requests')); const docs = snap.docs.map(d => ({ id: d.id, ...d.data() })); accessDocsCache = new Map(docs.map(d => [d.id, d])); box.innerHTML = docs.map(d => `<div class="bg-[#121212] border border-[#2d2d2d] rounded-lg p-2 flex items-center justify-between gap-2 text-xs"><div><div class="font-bold text-white">${escapeHtml(d.rank||'')} ${escapeHtml(d.name||d.username||d.id)}</div><div class="text-[10px] text-gray-400">狀態:${escapeHtml(d.status||'pending')} / 身分:${escapeHtml(d.role||'viewer')}</div></div><div class="flex gap-1"><button type="button" onclick="window.openEditAccessDoc('${escapeHtml(d.id)}')" class="px-1.5 py-0.5 rounded bg-violet-700 hover:bg-violet-600 text-white text-[10px] font-bold">編輯</button><button type="button" onclick="window.setAccessDoc('${escapeHtml(d.id)}','approved','viewer')" class="px-1.5 py-0.5 rounded bg-emerald-700 text-white text-[10px]">檢視</button><button type="button" onclick="window.setAccessDoc('${escapeHtml(d.id)}','approved','duty')" class="px-1.5 py-0.5 rounded bg-sky-700 text-white text-[10px]">值星</button><button type="button" onclick="window.setAccessDoc('${escapeHtml(d.id)}','approved','admin')" class="px-1.5 py-0.5 rounded bg-amber-600 text-black text-[10px] font-bold">管理</button><button type="button" onclick="window.delAccessDoc('${escapeHtml(d.id)}')" class="px-1.5 py-0.5 rounded bg-rose-900 text-rose-100 text-[10px]">刪</button></div></div>`).join('') || '<div class="text-xs text-gray-500">無申請紀錄</div>'; };
    window.openEditAccessDoc = (uid) => { if (!adminGuard()) return; const d = accessDocsCache.get(uid) || {}; document.getElementById('editAccessUid').value = uid; document.getElementById('editAccessUidHint').textContent = `帳號：${d.username || d.email || uid}`; document.getElementById('editAccessRank').value = d.rank || ''; document.getElementById('editAccessName').value = d.name || ''; openModal('editAccessProfileModal'); };
    document.getElementById('editAccessProfileForm').onsubmit = async (e) => { e.preventDefault(); if (!adminGuard() || !db) return; const uid = document.getElementById('editAccessUid').value, rank = document.getElementById('editAccessRank').value.trim(), name = document.getElementById('editAccessName').value.trim(); if (!uid || !rank || !name) return showToast('請填寫完整的階級與姓名', true); try { await setDoc(doc(db, 'access_requests', uid), { rank, name, updatedAt: serverTimestamp() }, { merge: true }); if (currentUser && currentUser.uid === uid) currentAccessDoc = { ...(currentAccessDoc || {}), rank, name }; closeModal('editAccessProfileModal'); await refreshAccessList(); showToast('已更新帳號階級與姓名'); } catch { showToast('更新失敗，請檢查權限', true); } };
    window.setAccessDoc = async (uid, status, role) => { if (!adminGuard()) return; await setDoc(doc(db, 'access_requests', uid), { status, role }, { merge: true }); refreshAccessList(); showToast('已更新授權'); };
    window.delAccessDoc = async (uid) => { if (!adminGuard()) return; await deleteDoc(doc(db, 'access_requests', uid)); refreshAccessList(); showToast('已刪除帳號紀錄'); };
    document.getElementById('refreshAccessListBtn').onclick = refreshAccessList;

    document.getElementById('dutyCopyReportBtn').onclick = async () => { const day = state.dutyDay, dayObj = getDutyDayObj(day), lines = [`【${state.currentMonth} 第${day}日勤務報表】`]; if (dayObj.texts?.course) lines.push(`課表：${dayObj.texts.course}`); const sh = dayObj.shifts?.shifts || {}; SHIFTS.forEach(s => { const r = sh[s]; if (r?.o || r?.l) lines.push(`${s} 安官:${dutyPersonLabel(r.o,day)||'-'} 哨長:${dutyPersonLabel(r.l,day)||'-'}`); }); try { await navigator.clipboard.writeText(lines.join('\n')); showToast('已複製勤務報表'); } catch { showToast('複製失敗', true); } };
    document.getElementById('exportCsvBtn').onclick = () => { const meta = getMonthMeta(state.currentMonth), header = ['階級','姓名', ...meta.days.map(d => `${meta.month}/${d.day}`)]; const rows = state.soldiers.map(s => [s.rank, s.name, ...meta.days.map(d => getCodeObj(getCell(s.id, d.day))?.label || '在營')]); const csv = '\uFEFF' + [header, ...rows].map(r => r.map(v => `"${String(v).replace(/"/g,'""')}"`).join(',')).join('\n'); const a = document.createElement('a'); a.href = URL.createObjectURL(new Blob([csv], { type: 'text/csv;charset=utf-8;' })); a.download = `排假表_${state.currentMonth}.csv`; a.click(); };
    document.getElementById('exportJsonBtn').onclick = () => { const a = document.createElement('a'); a.href = URL.createObjectURL(new Blob([JSON.stringify({ ...buildLeavePayload(), ...buildDutyPayload() }, null, 2)], { type: 'application/json' })); a.download = `特戰第五大隊第一中隊_${state.currentMonth}.json`; a.click(); };
    document.getElementById('importJsonInput').onchange = async (e) => { if (!adminGuard()) return; const f = e.target.files?.[0]; if (!f) return; try { const data = JSON.parse(await f.text()); applyRemoteLeave(data); applyRemoteDuty(data); await pushBothManual(); showToast('已匯入並同步雲端'); } catch { showToast('JSON 格式錯誤', true); } };
    document.getElementById('resetDemoBtn').onclick = async () => { if (!adminGuard()) return; if (!confirm('確定重設為預設範例資料？')) return; state = createDemoState(); await pushBothManual(); renderAll(); showToast('已重設預設資料'); };

    if (auth) onAuthStateChanged(auth, (user) => checkAccessAndGate(user));
  </script>
</body>
</html>
