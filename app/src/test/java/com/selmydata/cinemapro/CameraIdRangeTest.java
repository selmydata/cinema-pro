package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertThrows;

import java.util.Arrays;
import org.junit.Test;

public class CameraIdRangeTest {
    @Test
    public void probesIdsTwoThroughFifteen() {
        assertEquals(Arrays.asList("2", "3", "4", "5", "6", "7", "8", "9",
                        "10", "11", "12", "13", "14", "15"),
                CameraIdRange.ids(2, 15));
    }

    @Test
    public void rejectsAnInvertedRange() {
        assertThrows(IllegalArgumentException.class, () -> CameraIdRange.ids(15, 2));
    }
}
