var lastAnimP1 = '';
var lastAnimP2 = '';

function onIconAnim() {
	if (iconP1 != null) {
		var animP1 = playStateConfig.health < 0.4 ? 'losing' : (playStateConfig.health > 1.6 ? 'winning' : 'normal');
		if (animP1 != lastAnimP1) {
			lastAnimP1 = animP1;
			iconP1.playAnim(animP1);
		}
	}

	if (iconP2 != null) {
		var animP2 = playStateConfig.health > 1.6 ? 'losing' : (playStateConfig.health < 0.4 ? 'winning' : 'normal');
		if (animP2 != lastAnimP2) {
			lastAnimP2 = animP2;
			iconP2.playAnim(animP2);
		}
	}

	return true;
}
