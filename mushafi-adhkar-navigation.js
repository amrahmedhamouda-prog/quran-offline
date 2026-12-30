/* Shared gesture/counter coordination for Mushafi's adhkar detail view. */
(function () {
  'use strict';
  const finiteCount = n => Number.isSafeInteger(n) && n >= 0;
  const hasTarget = n => Number.isSafeInteger(n) && n > 0;

  function create({ readCard, move, delay = 650 }) {
    let timer = null;
    const cancel = () => {
      if (timer !== null) clearTimeout(timer);
      timer = null;
    };
    function advanceBy(delta) {
      cancel();
      const current = readCard();
      if (!current || ![1, -1].includes(delta)) return false;
      const next = current.index + delta;
      if (next < 0 || next >= current.length) return false;
      move(next, { direction: delta });
      return true;
    }
    // Invoke only after a reader action committed a changed count on this card.
    // Plain card open/render/restore must never arm the timer.
    function afterCount(previousCount) {
      cancel();
      const card = readCard();
      if (!card || !hasTarget(card.target) || !finiteCount(previousCount)
        || previousCount >= card.target || card.count !== card.target
        || card.index >= card.length - 1) return false;
      const snapshot = { ...card };
      timer = setTimeout(() => {
        timer = null;
        const now = readCard();
        if (now && now.group === snapshot.group && now.id === snapshot.id
          && now.index === snapshot.index && now.target === snapshot.target
          && now.count === snapshot.target) advanceBy(1);
      }, delay);
      return true;
    }
    function bind(surface) {
      const dispose = new AbortController();
      const listen = (type, fn, capture = false) => surface.addEventListener(type, fn, {signal:dispose.signal,capture});
      let gesture = null;
      let blockClick = false;
      listen('pointerdown', event => {
        if (!event.isPrimary) { gesture = null; return; }
        if (event.button !== 0) return;
        blockClick = false;
        gesture = {id:event.pointerId,x:event.clientX,y:event.clientY,mouse:event.pointerType==='mouse'};
      });
      listen('pointermove', event => {
        if (!gesture || event.pointerId !== gesture.id) return;
        const dx = Math.abs(event.clientX - gesture.x), dy = Math.abs(event.clientY - gesture.y);
        if (dx > 15 && dx > dy * 1.3) {
          blockClick = true;
          cancel();
          if (gesture.mouse && !surface.hasPointerCapture(event.pointerId)) surface.setPointerCapture(event.pointerId);
        }
      });
      listen('pointerup', event => {
        if (!gesture || event.pointerId !== gesture.id) return;
        const dx = event.clientX - gesture.x, dy = event.clientY - gesture.y;
        gesture = null;
        if (Math.abs(dx) >= 42 && Math.abs(dx) > Math.abs(dy) * 1.35) {
          blockClick = true;
          advanceBy(dx > 0 ? 1 : -1);
        }
      });
      listen('pointercancel', () => { gesture = null; });
      listen('click', event => {
        if (!blockClick || event.detail === 0) return;
        blockClick = false;
        event.preventDefault();
        event.stopImmediatePropagation();
      }, true);
      listen('keydown', event => {
        if (event.defaultPrevented || event.altKey || event.ctrlKey || event.metaKey || event.shiftKey
          || event.target.closest('input,textarea,select,[contenteditable="true"]')) return;
        if (event.key === 'ArrowLeft' || event.key === 'ArrowRight') {
          event.preventDefault();
          advanceBy(event.key === 'ArrowLeft' ? 1 : -1);
        }
      });
      return () => { dispose.abort(); cancel(); };
    }
    return Object.freeze({ bind, afterCount, advanceBy, cancel });
  }
  window.MushafiAdhkarNavigation = Object.freeze({ create, hasTarget });
})();
