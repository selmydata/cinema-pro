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
public final class MovieFragmentRandomAccessBox {
    private static final int BOX_HEADER_SIZE = 8;
    private static final String MOVIE_FRAGMENT_RANDOM_ACCESS_OFFSET_BOX = "mfro";
    private static final String TRACK_FRAGMENT_RANDOM_ACCESS_BOX = "tfra";
    private final MovieFragmentRandomAccessOffsetBox mMfroBox;
    private final List<TrackFragmentRandomAccessBox> mTfraBox;

    public List<TrackFragmentRandomAccessBox> getTfraBox() {
        return this.mTfraBox;
    }

    public MovieFragmentRandomAccessOffsetBox getMfroBox() {
        return this.mMfroBox;
    }

    private MovieFragmentRandomAccessBox(List<TrackFragmentRandomAccessBox> list, MovieFragmentRandomAccessOffsetBox movieFragmentRandomAccessOffsetBox) {
        this.mTfraBox = list;
        this.mMfroBox = movieFragmentRandomAccessOffsetBox;
    }

    static MovieFragmentRandomAccessBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        ArrayList arrayList = new ArrayList();
        MovieFragmentRandomAccessOffsetBox movieFragmentRandomAccessOffsetBox = null;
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
                if (fourCC.equals(TRACK_FRAGMENT_RANDOM_ACCESS_BOX)) {
                    arrayList.add(TrackFragmentRandomAccessBox.parse(fileChannel, j3));
                } else if (fourCC.equals(MOVIE_FRAGMENT_RANDOM_ACCESS_OFFSET_BOX)) {
                    movieFragmentRandomAccessOffsetBox = MovieFragmentRandomAccessOffsetBox.parse(fileChannel, j3);
                } else {
                    fileChannel.position(fileChannel.position() + j3);
                }
            } catch (EOFException unused) {
            }
        }
        if (movieFragmentRandomAccessOffsetBox == null) {
            throw new ParseException("Mandatory boxes are not found!", (int) j);
        }
        return new MovieFragmentRandomAccessBox(arrayList, movieFragmentRandomAccessOffsetBox);
    }
}
