package com.sonyericsson.album.video.player.subtitle.cff;

import com.sonyericsson.album.video.player.subtitle.cff.util.BufferReader;
import com.sonyericsson.album.video.player.subtitle.cff.util.ValueReader;
import java.io.EOFException;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class MovieBox {
    private static final int BOX_HEADER_SIZE = 8;
    private static final String MOVIE_HEADER_BOX = "mvhd";
    private static final String TRACK_BOX = "trak";
    private final MovieHeaderBox mMvhdBox;
    private final List<TrackBox> mTrakBox;

    public MovieHeaderBox getMvhdBox() {
        return this.mMvhdBox;
    }

    public List<TrackBox> getTrakBox() {
        return this.mTrakBox;
    }

    private MovieBox(MovieHeaderBox movieHeaderBox, List<TrackBox> list) {
        this.mMvhdBox = movieHeaderBox;
        this.mTrakBox = list;
    }

    static MovieBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        ArrayList arrayList = new ArrayList();
        MovieHeaderBox movieHeaderBox = null;
        long j2 = 0;
        while (j2 < j) {
            try {
                ByteBuffer buffer = BufferReader.readBuffer(fileChannel, 8L);
                long uInt32 = ValueReader.readUInt32(buffer);
                if (uInt32 <= 0) {
                    throw new ParseException("Box size is cannot read!", (int) (fileChannel.position() - 8));
                }
                String fourCC = ValueReader.readFourCC(buffer);
                long j3 = uInt32 - 8;
                j2 += uInt32;
                if (fourCC.equals(MOVIE_HEADER_BOX)) {
                    movieHeaderBox = MovieHeaderBox.parse(fileChannel, j3);
                } else if (fourCC.equals(TRACK_BOX)) {
                    arrayList.add(TrackBox.parse(fileChannel, j3));
                } else {
                    fileChannel.position(fileChannel.position() + j3);
                }
            } catch (EOFException unused) {
            }
        }
        if (movieHeaderBox == null || arrayList.size() <= 0) {
            throw new ParseException("Mandatory boxes are not found!", (int) j);
        }
        return new MovieBox(movieHeaderBox, arrayList);
    }
}
