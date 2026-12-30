//constants
const valanceId = "io.github.aurora_stfm.valance";
const valancePanels = panels();
const alreadyAdded = valancePanels.some(panel => panel.widgets(valanceId).length > 0);

//editing widgets
if (!alreadyAdded) {
    for (const panel of valancePanels) {
        const trays = panel.widgets("org.kde.plasma.systemtray");
        if (trays.length > 0) {
            const valance = panel.addWidget(valanceId);
            valance.index = trays[0].index;
            break;
        }
    }
}
