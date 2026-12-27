package com.selmydata.cinemapro;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

final class CameraIdRange {
    private CameraIdRange() {}

    static List<String> ids(int first, int last) {
        if (first < 0 || last < first) throw new IllegalArgumentException("Invalid camera ID range");
        List<String> result = new ArrayList<>(last - first + 1);
        for (int id = first; id <= last; id++) result.add(Integer.toString(id));
        return Collections.unmodifiableList(result);
    }

    /**
     * Probe the conventional primary camera ID and the requested extended
     * range used to discover additional logical and physical lenses.
     * ID 1 remains outside this targeted probe pass.
     */
    static List<String> primaryAndExtendedIds() {
        List<String> result = new ArrayList<>(15);
        result.add("0");
        result.addAll(ids(2, 15));
        return Collections.unmodifiableList(result);
    }
}
