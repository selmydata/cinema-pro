package com.sonymobile.album.cinema.common.view;

import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.view.ActionMode;
import androidx.appcompat.widget.Toolbar;

/* JADX INFO: loaded from: classes.dex */
public class ToolbarActionMode extends ActionMode implements Toolbar.OnMenuItemClickListener, View.OnClickListener {
    private final ActionMode.Callback mCallback;
    private boolean mFinished;
    private final Toolbar mToolbar;

    @Override // androidx.appcompat.view.ActionMode
    public View getCustomView() {
        return null;
    }

    @Override // androidx.appcompat.view.ActionMode
    public MenuInflater getMenuInflater() {
        return null;
    }

    @Override // androidx.appcompat.view.ActionMode
    public void setCustomView(View view) {
    }

    public ToolbarActionMode(Toolbar toolbar, ActionMode.Callback callback) {
        this.mToolbar = toolbar;
        toolbar.setOnMenuItemClickListener(this);
        toolbar.setNavigationOnClickListener(this);
        this.mCallback = callback;
        callback.onCreateActionMode(this, getMenu());
        callback.onPrepareActionMode(this, getMenu());
    }

    @Override // androidx.appcompat.view.ActionMode
    public void setTitle(CharSequence charSequence) {
        this.mToolbar.setTitle(charSequence);
    }

    @Override // androidx.appcompat.view.ActionMode
    public void setSubtitle(CharSequence charSequence) {
        this.mToolbar.setSubtitle(charSequence);
    }

    @Override // androidx.appcompat.view.ActionMode
    public void invalidate() {
        this.mCallback.onPrepareActionMode(this, getMenu());
    }

    @Override // androidx.appcompat.view.ActionMode
    public void finish() {
        if (this.mFinished) {
            return;
        }
        this.mFinished = true;
        setTitle((CharSequence) null);
        setSubtitle((CharSequence) null);
        getMenu().close();
        getMenu().clear();
        this.mCallback.onDestroyActionMode(this);
    }

    @Override // androidx.appcompat.view.ActionMode
    public Menu getMenu() {
        return this.mToolbar.getMenu();
    }

    @Override // androidx.appcompat.view.ActionMode
    public CharSequence getTitle() {
        return this.mToolbar.getTitle();
    }

    @Override // androidx.appcompat.view.ActionMode
    public void setTitle(int i) {
        this.mToolbar.setTitle(i);
    }

    @Override // androidx.appcompat.view.ActionMode
    public CharSequence getSubtitle() {
        return this.mToolbar.getSubtitle();
    }

    @Override // androidx.appcompat.view.ActionMode
    public void setSubtitle(int i) {
        this.mToolbar.setSubtitle(i);
    }

    @Override // androidx.appcompat.widget.Toolbar.OnMenuItemClickListener
    public boolean onMenuItemClick(MenuItem menuItem) {
        return this.mCallback.onActionItemClicked(this, menuItem);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        finish();
    }

    public void inflateMenu(int i) {
        this.mToolbar.inflateMenu(i);
    }
}
