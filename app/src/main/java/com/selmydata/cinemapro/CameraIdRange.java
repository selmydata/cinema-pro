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
}
