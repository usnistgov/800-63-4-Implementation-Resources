// Start a Kaltura player in each placeholder left by the kaltura-video
// directive (directives/kaltura.py). Site addition: the theme loads this file
// and the Kaltura player library only on pages that embed a video (see
// add_kaltura_player in __init__.py); upstream references this file but does
// not ship it. Autoplay is off, as the theme documentation describes.
(function () {
  var PARTNER_ID = 684682;
  var UICONF_ID = 55674542;

  function start() {
    if (!window.KalturaPlayer) {
      console.error('Kaltura player library did not load');
      return;
    }
    var placeholders = document.querySelectorAll('.kaltura-video-player[data-entry-id]');
    Array.prototype.forEach.call(placeholders, function (el) {
      try {
        var player = window.KalturaPlayer.setup({
          targetId: el.id,
          provider: { partnerId: PARTNER_ID, uiConfId: UICONF_ID },
          playback: { autoplay: false }
        });
        player.loadMedia({ entryId: el.getAttribute('data-entry-id') });
      } catch (err) {
        console.error('Kaltura player failed for ' + el.id, err);
      }
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', start);
  } else {
    start();
  }
})();
