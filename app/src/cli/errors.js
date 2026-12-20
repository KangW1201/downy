const EXIT = Object.freeze({
  OK: 0,
  GENERAL: 1,
  USAGE: 2,
  APP_UNREACHABLE: 3,
  BAD_URL: 4,
  DOWNLOAD_FAILED: 5,
  NOT_FOUND: 6,
  TIMEOUT: 7,
});

class CliError extends Error {
  constructor(message, { code = "ERROR", exitCode = EXIT.GENERAL, download = null } = {}) {
    super(message);
    this.name = "CliError";
    this.code = code;
    this.exitCode = exitCode;
    if (download) this.download = download;
  }
}

module.exports = { EXIT, CliError };
