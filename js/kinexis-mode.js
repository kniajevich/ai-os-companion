// Autonomous Kinexis Mode Module (toggleable, fail-safe)
const KINEXIS_MODE_STORAGE_KEY = 'aios_kinexis_mode_enabled_v1';

const KinexisGate = {
  enabled: false,
  stats: { passed: 0, bypassed: 0, errors: 0 },

  init() {
    try {
      const saved = localStorage.getItem(KINEXIS_MODE_STORAGE_KEY);
      if (saved !== null) this.enabled = saved === 'true';
      else if (typeof STATE !== 'undefined' && typeof STATE.kinexisMode === 'boolean') {
        this.enabled = STATE.kinexisMode;
      }
    } catch (_) {}
    if (typeof STATE !== 'undefined') STATE.kinexisMode = this.enabled;
    this.syncUI();
  },

  setEnabled(value) {
    this.enabled = Boolean(value);
    if (typeof STATE !== 'undefined') STATE.kinexisMode = this.enabled;
    try {
      localStorage.setItem(KINEXIS_MODE_STORAGE_KEY, String(this.enabled));
      if (typeof saveState === 'function') saveState();
    } catch (_) {}
    this.syncUI();
    if (typeof toast === 'function') {
      toast(this.enabled ? '⚡ Kinexis-модуль ВКЛЮЧЁН' : '○ Kinexis-модуль ВЫКЛЮЧЕН', 'info');
    }
  },

  toggle() {
    this.setEnabled(!this.enabled);
  },

  syncUI() {
    if (typeof document === 'undefined') return;
    const btn = document.getElementById('btnKinexisMode');
    if (btn) {
      btn.classList.toggle('active', this.enabled);
      btn.textContent = this.enabled ? '⚡ Kinexis ON' : '○ Kinexis OFF';
    }
  },

  normalizeText(raw, opts = {}) {
    let out = String(raw ?? '');
    if (!out.trim()) return out;
    if (!opts.keepFence) {
      out = out.replace(/^\s*```(?:text|markdown|md)?\s*\n([\s\S]*?)\n```\s*$/i, '$1');
    }
    const moodMatch = out.match(/^\s*\[MOOD:(normal|smug|focus|shock)\]\s*/i);
    if (moodMatch) {
      out = `[MOOD:${moodMatch[1].toLowerCase()}] ` + out.slice(moodMatch[0].length).trim();
    }
    return out.trim();
  },

  async filterReply(rawReply, opts = {}) {
    if (!this.enabled) {
      this.stats.bypassed += 1;
      return rawReply;
    }
    try {
      const normalized = this.normalizeText(rawReply, opts);
      if (typeof checkBracketsAndStrings === 'function' && opts.checkBrackets) {
        const brErr = checkBracketsAndStrings(normalized);
        if (brErr) {
          this.stats.errors += 1;
          return rawReply;
        }
      }
      this.stats.passed += 1;
      return normalized || rawReply;
    } catch (_) {
      this.stats.errors += 1;
      return rawReply;
    }
  }
};

if (typeof window !== 'undefined') {
  window.KinexisGate = KinexisGate;
}
if (typeof globalThis !== 'undefined') {
  globalThis.KinexisGate = KinexisGate;
}
