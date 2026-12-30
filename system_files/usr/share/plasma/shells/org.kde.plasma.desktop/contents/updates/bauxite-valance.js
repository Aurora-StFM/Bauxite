//constants
const valanceId = "io.github.aurora_stfm.valance";
const allPanels = panels();
const alreadyAdded = allPanels.some(panel => panel.widgets(valenceId).length > 0);

//editing widgets
if (!alreadyAdded) {
    for (const panel of allPanel) {
        const trays = panel.widgets("org.kde.plasma.systemtray");
        if (trays.length > 0) {
            const valence = panel.addWidget(valenceId);
            valence.index = trays [0].index;
            break;
        }
    }
}
