package com.sonymobile.cinemapro.common.util;

import android.os.Environment;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class Constants {
    public static final String CINEMA_DCIM_PATH;
    public static final String CINEMA_DIR = "/XPERIA/CINEMA_PRO";
    public static final String CINEMA_FILENAME_SEPARATOR = "_";
    public static final String CINEMA_PACKAGE_NAME = "com.sonymobile.cinemapro";
    public static final String CINEMA_PROJECT_DCIM_PATH;
    public static final String CINEMA_PRO_DIR_NAME = "CINEMA_PRO";
    public static final String CINEMA_SHORTCUT_ID = "archive_top_screen";
    public static final int CLIP_FILE_NUMBER_END_POSITION = 19;
    public static final int CLIP_FILE_NUMBER_START_POSITION = 16;
    public static final String CLIP_FILE_PREFIX = "MOV_CINEMA_CLIP_";
    public static final int CLIP_NUMBER_INDEX = 3;
    public static final String CREATION_FILE_NAME_PREFIX = "MOV_CINEMA_FINAL_FILMS_";
    public static final String CREATION_FILE_TIME_STAMP_FORMAT = "yyyyMMddHHmmss";
    public static final String DIR_NAME_SCREEN_GRAB = "SCREEN_GRABS";
    public static final String EXTENSION_JPG = ".JPG";
    public static final String EXTENSION_MP4 = ".mp4";
    public static final String FILE_PROJECT_DB = ".content_info.db";
    public static final String FILE_PROJECT_INFO = ".project_info";
    public static final String FINAL_FILM_PROJECT_NAME = "";
    public static final String INTENT_ACTION_PREFIX = "com.sonymobile.album.cinema.intent.action.";
    public static final String INTENT_EXTRA_PREFIX = "com.sonymobile.album.cinema.intent.extra.";
    public static final String INTENT_PREFIX = "com.sonymobile.album.cinema.intent.";
    public static final int INVALID_ID = -1;
    public static final int MAX_INTENT_URIS_SIZE = 500;
    public static final String MIME_TYPE_IMAGES = "image/*";
    public static final String MIME_TYPE_MP4 = "video/mp4";
    public static final String MIME_TYPE_VIDEOS = "video/*";
    public static final long MIN_REQUIRED_PROCESSING_TIME_MILLIS = 1000;
    public static final int PENDING_REQUEST_COMPONENT_CHOSE = 652;
    public static final int PENDING_REQUEST_HANDLE_PIN_SHORTCUT_RESULT = 653;
    public static final int PENDING_REQUEST_VIEW_PROJECT = 651;
    public static final int PROGRESS_CHECK_NUMBER = 10;
    public static final String PROJECTS_DIR_NAME = "PROJECTS";
    public static final Set<String> SOMC_CERT_FINGERPRINTS;
    public static final String XPERIA_DIR_NAME = "XPERIA";

    static {
        String str = Environment.DIRECTORY_DCIM + CINEMA_DIR;
        CINEMA_DCIM_PATH = str;
        CINEMA_PROJECT_DCIM_PATH = str + "/PROJECTS/";
        SOMC_CERT_FINGERPRINTS = new HashSet<String>() { // from class: com.sonymobile.cinemapro.common.util.Constants.1
            {
                add("ba96bd54b5e71823644c826309ab4b2aaf2543021779e40d46f5a151bdce4f62");
                add("ff61eda8f583df412c5dff08d5575a9976f25ce63b9e06ce2bc48fc44968fbcf");
                add("bc01a8cd9e5d87854f6dc4c84aed49edc34ac196c00b89623cea6ccbbdea627b");
                add("6339375ac295cb0cd22811b97accd40104bd4a0185d4dd2289b81860c15d623c");
                add("4db4fd9ac8647ebe1e745656c3607270eaae43de0dc051ddf935682c8d71ce0f");
            }
        };
    }
}
